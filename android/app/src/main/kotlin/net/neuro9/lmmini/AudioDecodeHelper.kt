package net.neuro9.lmmini

import android.media.AudioFormat
import android.media.MediaCodec
import android.media.MediaExtractor
import android.media.MediaFormat
import android.os.Build
import java.io.BufferedOutputStream
import java.io.File
import java.io.FileOutputStream
import java.io.IOException
import java.io.RandomAccessFile
import java.nio.ByteBuffer
import java.nio.ByteOrder

object AudioDecodeHelper {
    /** Longest recording that is converted: 8 hours of output. */
    private const val MAX_OUTPUT_SECONDS = 8L * 60L * 60L

    /** How long the decoder may give nothing back before it counts as stuck. */
    private const val MAX_IDLE_POLLS = 1500 // × 10 ms

    /**
     * Decodes any supported audio file to 16-bit PCM mono WAV at [targetSampleRate].
     *
     * The audio is mixed to mono, resampled and written as it is decoded, so
     * memory use stays the same however long the recording is. (It used to
     * collect every sample in a list first, which ran out of memory on long
     * files.)
     */
    @Throws(IOException::class)
    fun convertToWav(sourcePath: String, outputPath: String, targetSampleRate: Int): String {
        if (targetSampleRate <= 0) throw IOException("Bad sample rate $targetSampleRate")
        val extractor = MediaExtractor()
        var codec: MediaCodec? = null
        val outFile = File(outputPath)
        outFile.parentFile?.mkdirs()
        var written = 0L
        try {
            extractor.setDataSource(sourcePath)

            var audioTrack = -1
            for (i in 0 until extractor.trackCount) {
                val mime = extractor.getTrackFormat(i).getString(MediaFormat.KEY_MIME) ?: continue
                if (mime.startsWith("audio/")) {
                    audioTrack = i
                    break
                }
            }
            if (audioTrack < 0) throw IOException("No audio track in $sourcePath")

            extractor.selectTrack(audioTrack)
            val inputFormat = extractor.getTrackFormat(audioTrack)
            val mime = inputFormat.getString(MediaFormat.KEY_MIME)
                ?: throw IOException("Missing MIME type")

            val decoder = MediaCodec.createDecoderByType(mime)
            codec = decoder
            decoder.configure(inputFormat, null, null, 0)
            decoder.start()

            // What the decoder really gives out is only known once it says
            // so; until then go by the file's own description.
            var sourceRate = inputFormat.intOr(MediaFormat.KEY_SAMPLE_RATE, targetSampleRate)
            var channels = inputFormat.intOr(MediaFormat.KEY_CHANNEL_COUNT, 1).coerceAtLeast(1)
            var floatPcm = false

            val maxOutputBytes = MAX_OUTPUT_SECONDS * targetSampleRate * 2
            val bufferInfo = MediaCodec.BufferInfo()
            var inputDone = false
            var idlePolls = 0

            BufferedOutputStream(FileOutputStream(outFile), 64 * 1024).use { out ->
                out.write(ByteArray(44)) // the header is filled in at the end
                val writer = MonoResampleWriter(out, targetSampleRate)

                while (true) {
                    if (!inputDone) {
                        val inputIndex = decoder.dequeueInputBuffer(10_000)
                        if (inputIndex >= 0) {
                            val inputBuffer = decoder.getInputBuffer(inputIndex)
                            val sampleSize =
                                if (inputBuffer == null) -1 else extractor.readSampleData(inputBuffer, 0)
                            if (sampleSize < 0) {
                                decoder.queueInputBuffer(
                                    inputIndex, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM,
                                )
                                inputDone = true
                            } else {
                                decoder.queueInputBuffer(
                                    inputIndex, 0, sampleSize, extractor.sampleTime, 0,
                                )
                                extractor.advance()
                            }
                        }
                    }

                    val outputIndex = decoder.dequeueOutputBuffer(bufferInfo, 10_000)
                    when {
                        outputIndex == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED -> {
                            val format = decoder.outputFormat
                            sourceRate = format.intOr(MediaFormat.KEY_SAMPLE_RATE, sourceRate)
                            channels =
                                format.intOr(MediaFormat.KEY_CHANNEL_COUNT, channels).coerceAtLeast(1)
                            floatPcm = Build.VERSION.SDK_INT >= Build.VERSION_CODES.N &&
                                format.intOr(
                                    MediaFormat.KEY_PCM_ENCODING,
                                    AudioFormat.ENCODING_PCM_16BIT,
                                ) == AudioFormat.ENCODING_PCM_FLOAT
                            idlePolls = 0
                        }
                        outputIndex >= 0 -> {
                            idlePolls = 0
                            val outputBuffer = decoder.getOutputBuffer(outputIndex)
                            if (outputBuffer != null && bufferInfo.size > 0) {
                                writer.write(outputBuffer, bufferInfo, sourceRate, channels, floatPcm)
                            }
                            decoder.releaseOutputBuffer(outputIndex, false)
                            if (writer.bytesWritten > maxOutputBytes) {
                                throw IOException("Audio is longer than 8 hours")
                            }
                            if (bufferInfo.flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM != 0) {
                                break
                            }
                        }
                        else -> {
                            // Nothing ready. A decoder that never finishes
                            // must not keep this thread spinning for ever.
                            if (++idlePolls > MAX_IDLE_POLLS) {
                                if (inputDone) break
                                throw IOException("Decoder stopped responding")
                            }
                        }
                    }
                }
                written = writer.bytesWritten
            }

            if (written == 0L) throw IOException("Decoder produced no audio")
            writeWavHeader(outFile, written, targetSampleRate)
            return outputPath
        } catch (e: IOException) {
            outFile.delete()
            throw e
        } catch (e: Exception) {
            outFile.delete()
            throw IOException("Could not decode audio: ${e.message}", e)
        } catch (e: OutOfMemoryError) {
            outFile.delete()
            throw IOException("Not enough memory to decode this audio")
        } finally {
            try {
                codec?.stop()
            } catch (_: Exception) {
            }
            try {
                codec?.release()
            } catch (_: Exception) {
            }
            try {
                extractor.release()
            } catch (_: Exception) {
            }
        }
    }

    private fun MediaFormat.intOr(key: String, fallback: Int): Int = try {
        if (containsKey(key)) getInteger(key) else fallback
    } catch (_: Exception) {
        fallback
    }

    /**
     * Takes decoded PCM a buffer at a time, mixes it to mono, resamples it
     * with linear interpolation and writes 16-bit little-endian samples.
     * Holds one small buffer, whatever the length of the audio.
     */
    private class MonoResampleWriter(
        private val out: BufferedOutputStream,
        private val targetRate: Int,
    ) {
        var bytesWritten = 0L
            private set

        private val chunk = ByteArray(16 * 1024)
        private var chunkFill = 0

        /** Index, in source frames, of the frame being read. */
        private var frameIndex = 0L

        /** Where the next output sample falls, in source frames. */
        private var nextOut = 0.0
        private var previous = 0.0
        private var rate = 0

        fun write(
            buffer: ByteBuffer,
            info: MediaCodec.BufferInfo,
            sourceRate: Int,
            channels: Int,
            floatPcm: Boolean,
        ) {
            if (sourceRate <= 0) return
            if (rate != sourceRate) {
                // New rate (first buffer, or the stream changed): restart the
                // interpolation from this frame.
                rate = sourceRate
                frameIndex = 0
                nextOut = 0.0
            }
            val step = sourceRate.toDouble() / targetRate.toDouble()
            val view = buffer.duplicate().order(ByteOrder.LITTLE_ENDIAN)
            view.position(info.offset)
            view.limit(info.offset + info.size)
            val bytesPerSample = if (floatPcm) 4 else 2
            val frameBytes = bytesPerSample * channels

            while (view.remaining() >= frameBytes) {
                var sum = 0.0
                for (c in 0 until channels) {
                    sum += if (floatPcm) view.float * 32767.0 else view.short.toDouble()
                }
                val sample = sum / channels
                if (frameIndex == 0L) previous = sample
                // Every output sample that falls between the previous frame
                // and this one.
                while (nextOut <= frameIndex.toDouble()) {
                    val fraction = (nextOut - (frameIndex - 1)).coerceIn(0.0, 1.0)
                    put(previous + (sample - previous) * fraction)
                    nextOut += step
                }
                previous = sample
                frameIndex++
            }
            flush()
        }

        private fun put(value: Double) {
            val s = value.coerceIn(-32768.0, 32767.0).toInt()
            if (chunkFill + 2 > chunk.size) flush()
            chunk[chunkFill++] = (s and 0xFF).toByte()
            chunk[chunkFill++] = ((s shr 8) and 0xFF).toByte()
        }

        private fun flush() {
            if (chunkFill == 0) return
            out.write(chunk, 0, chunkFill)
            bytesWritten += chunkFill
            chunkFill = 0
        }
    }

    private fun writeWavHeader(file: File, dataSize: Long, sampleRate: Int) {
        val header = ByteBuffer.allocate(44).order(ByteOrder.LITTLE_ENDIAN)
        header.put("RIFF".toByteArray())
        header.putInt((36 + dataSize).toInt())
        header.put("WAVE".toByteArray())
        header.put("fmt ".toByteArray())
        header.putInt(16)
        header.putShort(1) // PCM
        header.putShort(1) // mono
        header.putInt(sampleRate)
        header.putInt(sampleRate * 2)
        header.putShort(2)
        header.putShort(16)
        header.put("data".toByteArray())
        header.putInt(dataSize.toInt())
        RandomAccessFile(file, "rw").use { raf ->
            raf.seek(0)
            raf.write(header.array())
        }
    }
}
