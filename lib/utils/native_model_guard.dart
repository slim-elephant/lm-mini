/// Checks made in Dart before a model file is handed to native code.
///
/// sherpa-onnx and llama.cpp end the whole app (abort) when a model file is
/// cut short or is not what they expect, and Dart cannot catch that. A
/// download or an unpacking that was interrupted leaves exactly such a file
/// behind, so every file is looked at here first and the user is told to
/// download it again instead.
library;

import 'dart:async';
import 'dart:ffi' show Abi;
import 'dart:io';
import 'dart:typed_data';

/// True on 32-bit Android (armeabi-v7a). Speech and chat models are not run
/// there: the address space is too small for them and the native libraries
/// crash while loading.
bool get is32BitAndroid {
  final abi = Abi.current();
  return abi == Abi.androidArm || abi == Abi.androidIA32;
}

/// Shown when on-device speech is asked for on a 32-bit phone.
const String k32BitSpeechMessage =
    'This phone is 32-bit, so on-device voice models can\'t run on it. '
    'Mini uses the phone\'s built-in voice and speech recognition instead.';

/// Why the ONNX model at [path] can't be loaded, or null when it is whole.
///
/// An ONNX file is one protobuf message. Its top-level fields are walked by
/// their headers only (a few small reads, whatever the size of the file):
/// each says how long it is, and in a whole file they end exactly at the
/// end of the file. A file that was cut short has a field running past it.
String? onnxFileProblem(String path, {int minBytes = 1024}) {
  final file = File(path);
  RandomAccessFile? raf;
  try {
    if (!file.existsSync()) return 'missing';
    final length = file.lengthSync();
    if (length < minBytes) return length == 0 ? 'empty' : 'too small';
    raf = file.openSync();
    var pos = 0;
    var sawGraph = false;
    var fields = 0;
    while (pos < length) {
      // A model has a handful of top-level fields. Thousands means this is
      // not a protobuf message at all.
      if (++fields > 100000) return 'not an ONNX model';
      raf.setPositionSync(pos);
      final head = raf.readSync(20);
      final tag = _readVarint(head, 0);
      if (tag == null) return 'cut short';
      final field = tag.value >> 3;
      final wire = tag.value & 7;
      // ModelProto fields are numbered 1 to 25.
      if (field < 1 || field > 1000) return 'not an ONNX model';
      pos += tag.length;
      switch (wire) {
        case 0: // varint
          final value = _readVarint(head, tag.length);
          if (value == null) return 'cut short';
          pos += value.length;
        case 1: // 64-bit
          pos += 8;
        case 2: // length-delimited
          final size = _readVarint(head, tag.length);
          if (size == null) return 'cut short';
          pos += size.length + size.value;
          if (field == 7) sawGraph = true;
        case 5: // 32-bit
          pos += 4;
        default:
          return 'not an ONNX model';
      }
      if (pos > length) return 'cut short';
    }
    return sawGraph ? null : 'not an ONNX model';
  } catch (e) {
    return 'unreadable';
  } finally {
    try {
      raf?.closeSync();
    } catch (_) {}
  }
}

({int value, int length})? _readVarint(Uint8List bytes, int offset) {
  var value = 0;
  var shift = 0;
  for (var i = offset; i < bytes.length && i < offset + 10; i++) {
    final b = bytes[i];
    value |= (b & 0x7F) << shift;
    if (b & 0x80 == 0) return (value: value, length: i - offset + 1);
    shift += 7;
    if (shift > 62) return null;
  }
  return null;
}

/// Why the GGUF model at [path] can't be loaded, or null when it looks
/// right: it exists, is big enough to be a model and starts with `GGUF`.
String? ggufFileProblem(String path, {int minBytes = 1024 * 1024}) {
  final file = File(path);
  RandomAccessFile? raf;
  try {
    if (!file.existsSync()) return 'missing';
    final length = file.lengthSync();
    if (length < minBytes) return length == 0 ? 'empty' : 'too small';
    raf = file.openSync();
    final head = raf.readSync(8);
    if (head.length < 8 ||
        head[0] != 0x47 || // G
        head[1] != 0x47 || // G
        head[2] != 0x55 || // U
        head[3] != 0x46) {
      // F
      return 'not a GGUF model';
    }
    final version =
        head[4] | (head[5] << 8) | (head[6] << 16) | (head[7] << 24);
    if (version < 1 || version > 100) return 'not a GGUF model';
    return null;
  } catch (e) {
    return 'unreadable';
  } finally {
    try {
      raf?.closeSync();
    } catch (_) {}
  }
}

/// One Kokoro voice in `voices.bin`: 511 × 256 32-bit floats in the packs
/// sherpa-onnx publishes (measured), 510 × 256 in Kokoro's own files.
const int kKokoroVoiceBytes = 511 * 256 * 4;
const int _kKokoroVoiceBytesAlt = 510 * 256 * 4;

/// Why a Kokoro `voices.bin` can't be loaded, or null when it holds whole
/// voices only.
String? kokoroVoicesProblem(String path) {
  try {
    final file = File(path);
    if (!file.existsSync()) return 'missing';
    final length = file.lengthSync();
    if (length == 0) return 'empty';
    if (length < _kKokoroVoiceBytesAlt) return 'cut short';
    if (length % kKokoroVoiceBytes != 0 &&
        length % _kKokoroVoiceBytesAlt != 0) {
      return 'cut short';
    }
    return null;
  } catch (e) {
    return 'unreadable';
  }
}

/// Why a `tokens.txt` can't be loaded, or null: it has to hold lines.
String? tokensFileProblem(String path) {
  try {
    final file = File(path);
    if (!file.existsSync()) return 'missing';
    final length = file.lengthSync();
    if (length < 16) return length == 0 ? 'empty' : 'too small';
    return null;
  } catch (e) {
    return 'unreadable';
  }
}

/// The files espeak-ng cannot start without.
const List<String> kEspeakCoreFiles = [
  'phontab',
  'phonindex',
  'phondata',
  'intonations',
];

/// The file missing from an `espeak-ng-data` folder, or null when the
/// folder can be used.
String? espeakDataProblem(String dir) {
  try {
    if (!Directory(dir).existsSync()) return 'espeak-ng-data';
    for (final name in kEspeakCoreFiles) {
      final file = File('$dir${Platform.pathSeparator}$name');
      if (!file.existsSync() || file.lengthSync() == 0) {
        return 'espeak-ng-data/$name';
      }
    }
    return null;
  } catch (e) {
    return 'espeak-ng-data';
  }
}

/// Lets one speech engine be created at a time.
///
/// Loading a voice or a recogniser takes hundreds of megabytes for a few
/// seconds. Two loads at once (the same voice asked for twice in a row, or
/// the voice and the recogniser together when voice mode opens) ran phones
/// out of memory inside native code, which ends the app. Loads wait their
/// turn here instead.
class SpeechEngineGate {
  SpeechEngineGate._();

  static Future<void> _tail = Future<void>.value();

  /// Runs [load] after every load asked for before it has finished.
  static Future<T> run<T>(Future<T> Function() load) {
    final previous = _tail;
    final done = Completer<void>();
    _tail = done.future;
    return () async {
      try {
        await previous;
      } catch (_) {}
      try {
        return await load();
      } finally {
        done.complete();
      }
    }();
  }
}

/// Whether a GGUF model and its vision file can be loaded on a phone.
enum OnDeviceMemoryFit {
  /// Load everything asked for.
  fits,

  /// The model fits, the vision file on top of it does not, and this
  /// message has no picture: load the model alone.
  textOnly,

  /// As [textOnly], but this message has a picture.
  noRoomForPictures,

  /// The model alone is too big.
  tooBig,
}

/// A model that doesn't fit makes llama.cpp's failed-load cleanup end the
/// app, so files past 45% of the phone's RAM are refused before loading.
/// [ramGb] of 0 means the RAM is unknown: nothing is refused.
OnDeviceMemoryFit onDeviceMemoryFit({
  required double ramGb,
  required int modelBytes,
  required int visionBytes,
  required bool hasImages,
}) {
  if (ramGb <= 0) return OnDeviceMemoryFit.fits;
  final budget = ramGb * 1e9 * 0.45;
  if (modelBytes > budget) return OnDeviceMemoryFit.tooBig;
  if (visionBytes > 0 && modelBytes + visionBytes > budget) {
    return hasImages
        ? OnDeviceMemoryFit.noRoomForPictures
        : OnDeviceMemoryFit.textOnly;
  }
  return OnDeviceMemoryFit.fits;
}
