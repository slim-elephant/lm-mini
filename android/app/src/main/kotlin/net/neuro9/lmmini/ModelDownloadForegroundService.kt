package net.neuro9.lmmini

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.net.wifi.WifiManager
import android.os.Build
import android.os.IBinder
import android.os.PowerManager
import android.util.Log
import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import java.io.File
import java.io.FileOutputStream
import java.io.InputStream
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.atomic.AtomicBoolean
import kotlin.concurrent.thread

/// Foreground service that downloads model files with resume support and keeps
/// transfers alive when the user leaves the app.
class ModelDownloadForegroundService : Service() {

    companion object {
        const val CHANNEL_ID = "lmmini_download"
        const val NOTIFICATION_ID = 9002

        const val ACTION_START = "net.neuro9.lmmini.download.START"
        const val ACTION_CANCEL = "net.neuro9.lmmini.download.CANCEL"

        const val EXTRA_JOB_ID = "jobId"
        const val EXTRA_DISPLAY_NAME = "displayName"
        const val EXTRA_URL = "url"
        const val EXTRA_PARTIAL_PATH = "partialPath"

        @Volatile
        private var activeJobId: String? = null

        private val cancelFlags = java.util.concurrent.ConcurrentHashMap<String, AtomicBoolean>()

        /// Jobs with a download thread in this process. The service outlives
        /// the Flutter UI: reopening the app re-sends startDownload for a job
        /// that is still running, which must re-attach instead of starting a
        /// second writer on the same file.
        private val runningJobs: MutableSet<String> =
            java.util.Collections.synchronizedSet(mutableSetOf())

        /// Written next to the partial file once every byte is on disk, so the
        /// app can finish the job on its next launch when the Flutter UI was
        /// gone (onComplete lost) — even offline. Holds the file size.
        fun completeMarkerPath(partialPath: String) = "$partialPath.complete"

        fun start(
            context: Context,
            jobId: String,
            displayName: String,
            url: String,
            partialPath: String,
        ) {
            // Keep a running job's flag: replacing it would make cancel miss
            // the thread that is still writing.
            if (!runningJobs.contains(jobId)) {
                cancelFlags[jobId] = AtomicBoolean(false)
            }
            activeJobId = jobId
            val intent = Intent(context, ModelDownloadForegroundService::class.java).apply {
                action = ACTION_START
                putExtra(EXTRA_JOB_ID, jobId)
                putExtra(EXTRA_DISPLAY_NAME, displayName)
                putExtra(EXTRA_URL, url)
                putExtra(EXTRA_PARTIAL_PATH, partialPath)
            }
            // The compat call: Context.startForegroundService does not exist
            // before Android 8 (it crashed on Android 7). It throws when the
            // app is in the background; the caller reports that.
            ContextCompat.startForegroundService(context, intent)
        }

        fun hasRunningJobs(): Boolean = runningJobs.isNotEmpty()

        fun cancel(context: Context, jobId: String) {
            cancelFlags[jobId]?.set(true)
            val intent = Intent(context, ModelDownloadForegroundService::class.java).apply {
                action = ACTION_CANCEL
                putExtra(EXTRA_JOB_ID, jobId)
            }
            // The flag above already stops the download thread; the intent
            // only matters to a running service.
            if (runningJobs.isEmpty()) return
            try {
                context.startService(intent)
            } catch (e: Exception) {
                Log.w("LMMiniDownload", "cancel intent refused", e)
            }
        }

        fun ensureChannel(context: Context) {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
            val manager =
                context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            if (manager.getNotificationChannel(CHANNEL_ID) != null) return
            val channel = NotificationChannel(
                CHANNEL_ID,
                "Model downloads",
                NotificationManager.IMPORTANCE_LOW,
            ).apply {
                description = "Shows progress while models download in the background"
                setShowBadge(false)
            }
            manager.createNotificationChannel(channel)
        }
    }

    private var displayName: String = "Downloading model"
    private var jobId: String = ""
    private var wakeLock: PowerManager.WakeLock? = null
    private var wifiLock: WifiManager.WifiLock? = null

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_START -> {
                displayName = intent.getStringExtra(EXTRA_DISPLAY_NAME) ?: displayName
                // Android ends the app if this is not done within seconds of
                // startForegroundService, so it comes before anything else,
                // even before finding out the request is unusable.
                val isForeground = try {
                    ensureChannel(this)
                    promoteToForeground(buildNotification("Starting…", 0))
                    true
                } catch (e: Exception) {
                    Log.e("LMMiniDownload", "startForeground failed", e)
                    false
                }
                val newJobId = intent.getStringExtra(EXTRA_JOB_ID)
                val url = intent.getStringExtra(EXTRA_URL)
                val partialPath = intent.getStringExtra(EXTRA_PARTIAL_PATH)
                if (!isForeground || newJobId == null || url == null || partialPath == null) {
                    if (newJobId != null) {
                        ModelDownloadNotifier.notifyError(
                            newJobId,
                            "The download could not start in the background. Open the app and try again.",
                        )
                    }
                    if (runningJobs.isEmpty()) {
                        try {
                            stopForeground(STOP_FOREGROUND_REMOVE)
                        } catch (_: Exception) {
                        }
                        stopSelf()
                    }
                    return START_NOT_STICKY
                }
                jobId = newJobId
                acquireLocks()

                // Already downloading (app reopened mid-download): keep the
                // running thread; its events reach the new Flutter UI.
                if (!runningJobs.add(jobId)) {
                    return START_NOT_STICKY
                }
                thread(name = "ModelDownload-$jobId") {
                    runDownload(jobId, displayName, url, partialPath)
                }
            }

            ACTION_CANCEL -> {
                val id = intent.getStringExtra(EXTRA_JOB_ID) ?: jobId
                cancelFlags[id]?.set(true)
            }
        }
        return START_NOT_STICKY
    }

    /// Android 15 gives a dataSync service six hours a day, then calls this
    /// and ends the app unless the service stops at once. The download
    /// threads are told to stop; the partial file resumes next time.
    override fun onTimeout(startId: Int, fgsType: Int) {
        Log.w("LMMiniDownload", "foreground time is up")
        cancelFlags.values.forEach { it.set(true) }
        releaseLocks()
        try {
            stopForeground(STOP_FOREGROUND_REMOVE)
        } catch (_: Exception) {
        }
        stopSelf()
    }

    override fun onDestroy() {
        releaseLocks()
        super.onDestroy()
    }

    private fun runDownload(
        jobId: String,
        displayName: String,
        urlString: String,
        partialPath: String,
    ) {
        val cancelFlag = cancelFlags.getOrPut(jobId) { AtomicBoolean(false) }
        var lastSpeedSampleAt = 0L
        var lastSpeedBytes = 0L
        var lastProgressNotifyAt = 0L
        var bytesPerSecond = 0

        try {
            val partialFile = File(partialPath)
            partialFile.parentFile?.mkdirs()
            val completeMarker = File(completeMarkerPath(partialPath))
            completeMarker.delete()

            var resolvedUrl = urlString
            var finished = false

            for (hop in 0 until 8) {
                if (cancelFlag.get()) throw CancelledException()
                // Re-read on every hop: the Range must survive the redirect
                // (Hugging Face → CDN). Resetting it here used to restart every
                // resume from zero, over the bytes already downloaded.
                var existingBytes = if (partialFile.exists()) partialFile.length() else 0L
                val url = URL(resolvedUrl)
                val connection = (url.openConnection() as HttpURLConnection).apply {
                    connectTimeout = 30_000
                    readTimeout = 60_000
                    instanceFollowRedirects = false
                    if (existingBytes > 0) {
                        setRequestProperty("Range", "bytes=$existingBytes-")
                    }
                }

                val code = connection.responseCode
                when {
                    code in 300..399 -> {
                        val location = connection.getHeaderField("Location")
                            ?: throw IllegalStateException("Redirect without location")
                        resolvedUrl = URL(url, location).toString()
                        connection.disconnect()
                        continue
                    }

                    code == 416 && existingBytes > 0 -> {
                        // Range starts at or past the end: the partial file may
                        // already be complete (finished while the app was away).
                        connection.disconnect()
                        val total = probeTotalBytes(resolvedUrl)
                        if (total != null && total == existingBytes) {
                            finished = true
                            break
                        }
                        // Bigger than the file, or size unknown: start over.
                        partialFile.delete()
                        continue
                    }

                    code == HttpURLConnection.HTTP_PARTIAL -> {
                        // Resume OK
                    }

                    code == HttpURLConnection.HTTP_OK -> {
                        if (existingBytes > 0) {
                            // Server ignored Range — restart file.
                            partialFile.delete()
                            existingBytes = 0
                        }
                    }

                    else -> throw IllegalStateException("HTTP $code")
                }

                val totalHeader = connection.contentLengthLong
                val bytesTotal = when {
                    totalHeader > 0 && code == HttpURLConnection.HTTP_PARTIAL ->
                        existingBytes + totalHeader
                    connection.getHeaderField("Content-Range")?.substringAfter('/')?.toLongOrNull() != null ->
                        connection.getHeaderField("Content-Range")!!.substringAfter('/').toLong()
                    totalHeader > 0 -> totalHeader
                    else -> -1L
                }

                val input: InputStream = connection.inputStream
                FileOutputStream(partialFile, existingBytes > 0).use { output ->
                    val buffer = ByteArray(64 * 1024)
                    var downloaded = existingBytes
                    var read: Int
                    while (input.read(buffer).also { read = it } != -1) {
                        if (cancelFlag.get()) throw CancelledException()
                        output.write(buffer, 0, read)
                        downloaded += read

                        val now = System.currentTimeMillis()
                        if (now - lastSpeedSampleAt >= 500) {
                            if (lastSpeedSampleAt > 0) {
                                val delta = downloaded - lastSpeedBytes
                                val elapsed = now - lastSpeedSampleAt
                                if (elapsed > 0) {
                                    bytesPerSecond = (delta * 1000 / elapsed).toInt()
                                }
                            }
                            lastSpeedSampleAt = now
                            lastSpeedBytes = downloaded
                        }

                        // Throttle Flutter/UI progress to ~4 Hz. Notifying on every
                        // 64 KiB chunk floods the main isolate and used to freeze the
                        // download FAB label (speed clock reset the paint throttle).
                        val shouldNotify = now - lastProgressNotifyAt >= 250
                        if (shouldNotify) {
                            lastProgressNotifyAt = now
                            val progressPct = if (bytesTotal > 0) {
                                ((downloaded * 100) / bytesTotal).toInt().coerceIn(0, 100)
                            } else 0

                            updateNotification(
                                if (bytesTotal > 0) "$progressPct%" else "Downloading…",
                                progressPct,
                            )
                            ModelDownloadNotifier.notifyProgress(
                                jobId,
                                downloaded,
                                if (bytesTotal > 0) bytesTotal else null,
                                bytesPerSecond,
                            )
                        }
                    }
                }
                connection.disconnect()
                // A dropped connection also ends the read loop: only a file of
                // the announced size is finished. The partial stays for resume.
                if (bytesTotal > 0 && partialFile.length() != bytesTotal) {
                    throw IllegalStateException(
                        "Download incomplete (${partialFile.length()} of $bytesTotal bytes)",
                    )
                }
                finished = true
                break
            }

            if (!finished) throw IllegalStateException("Too many redirects")

            val size = partialFile.length()
            completeMarker.writeText(size.toString())
            // Final progress tick so UI reaches 100% before complete.
            ModelDownloadNotifier.notifyProgress(jobId, size, size, bytesPerSecond)
            ModelDownloadNotifier.notifyComplete(jobId)
        } catch (e: CancelledException) {
            ModelDownloadNotifier.notifyCancelled(jobId)
        } catch (e: Exception) {
            ModelDownloadNotifier.notifyError(jobId, e.message ?: e.toString())
        } finally {
            cancelFlags.remove(jobId)
            runningJobs.remove(jobId)
            if (activeJobId == jobId) activeJobId = null
            // Another job may still be writing: only the last one stops us.
            if (runningJobs.isEmpty()) {
                releaseLocks()
                try {
                    stopForeground(STOP_FOREGROUND_REMOVE)
                } catch (_: Exception) {
                }
                stopSelf()
                // The app's screen may have gone while this ran.
                android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(
                    { MainActivity.exitIfUnused() },
                    1500,
                )
            }
        }
    }

    /// Total size of [urlString] from a one-byte ranged request, or null.
    private fun probeTotalBytes(urlString: String): Long? {
        var connection: HttpURLConnection? = null
        return try {
            connection = (URL(urlString).openConnection() as HttpURLConnection).apply {
                connectTimeout = 30_000
                readTimeout = 30_000
                instanceFollowRedirects = true
                setRequestProperty("Range", "bytes=0-0")
            }
            when (connection.responseCode) {
                HttpURLConnection.HTTP_PARTIAL ->
                    connection.getHeaderField("Content-Range")
                        ?.substringAfter('/')?.trim()?.toLongOrNull()
                HttpURLConnection.HTTP_OK ->
                    connection.contentLengthLong.takeIf { it > 0 }
                else -> null
            }
        } catch (_: Exception) {
            null
        } finally {
            connection?.disconnect()
        }
    }

    private class CancelledException : Exception()

    private fun updateNotification(statusText: String, progressPct: Int) {
        try {
            val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            manager.notify(
                NOTIFICATION_ID,
                buildNotification(statusText, progressPct),
            )
        } catch (e: Exception) {
            Log.w("LMMiniDownload", "notify failed", e)
        }
    }

    private fun buildNotification(statusText: String, progressPct: Int): Notification {
        val pendingIntent = packageManager.getLaunchIntentForPackage(packageName)?.let {
            PendingIntent.getActivity(
                this,
                0,
                it,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
        }

        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle(displayName)
            .setContentText(statusText)
            .setSmallIcon(R.drawable.ic_stat_lmmini)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setContentIntent(pendingIntent)
            .setCategory(NotificationCompat.CATEGORY_PROGRESS)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setProgress(100, progressPct.coerceIn(0, 100), progressPct <= 0)
            .build()
    }

    private fun promoteToForeground(notification: Notification) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(
                NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC,
            )
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
    }

    private fun acquireLocks() {
        try {
            if (wakeLock == null) {
                val pm = getSystemService(POWER_SERVICE) as PowerManager
                wakeLock = pm.newWakeLock(
                    PowerManager.PARTIAL_WAKE_LOCK,
                    "lmmini:download",
                ).apply { setReferenceCounted(false) }
            }
            wakeLock?.let { if (!it.isHeld) it.acquire(6 * 60 * 60 * 1000L) }
        } catch (_: Exception) {
        }
        try {
            if (wifiLock == null) {
                val wm = applicationContext.getSystemService(WIFI_SERVICE) as WifiManager
                val mode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                    WifiManager.WIFI_MODE_FULL_LOW_LATENCY
                } else {
                    @Suppress("DEPRECATION")
                    WifiManager.WIFI_MODE_FULL_HIGH_PERF
                }
                wifiLock = wm.createWifiLock(mode, "lmmini:download").apply {
                    setReferenceCounted(false)
                }
            }
            wifiLock?.let { if (!it.isHeld) it.acquire() }
        } catch (_: Exception) {
        }
    }

    private fun releaseLocks() {
        try {
            wakeLock?.let { if (it.isHeld) it.release() }
        } catch (_: Exception) {
        }
        try {
            wifiLock?.let { if (it.isHeld) it.release() }
        } catch (_: Exception) {
        }
    }
}
