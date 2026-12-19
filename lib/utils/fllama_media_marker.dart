/// The placeholder llama.cpp looks for where a picture goes in a prompt.
///
/// fllama (at the version this app pins) swaps every `<img src="data:…">`
/// for the fixed `<__media__>`. The llama.cpp inside it has since moved to a
/// placeholder chosen at random when the process first loads a vision
/// model, so the two never matched: every picture sent to an on-device GGUF
/// model failed with "Failed to format input: Failed to tokenize prompt"
/// (number of bitmaps 1, number of markers 0). Google Play rejected a
/// release over exactly that.
///
/// llama.cpp reads the environment variable `LLAMA_MEDIA_MARKER` before it
/// picks the random one, so setting it to the fixed placeholder makes both
/// sides agree. It must be set before the first vision model is loaded in
/// the process; [pinFllamaMediaMarker] is called ahead of every fllama call.
library;

import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

/// What fllama writes in place of a picture.
const String kFllamaMediaMarker = '<__media__>';

/// The environment variable llama.cpp reads the placeholder from.
const String kFllamaMediaMarkerEnv = 'LLAMA_MEDIA_MARKER';

bool? _pinned;

/// Makes llama.cpp use [kFllamaMediaMarker]. Returns false when the
/// variable could not be set (pictures will then fail, text still works).
/// Cheap to call again: the work is done once per process.
bool pinFllamaMediaMarker() {
  final done = _pinned;
  if (done != null) return done;
  return _pinned = _setEnv(kFllamaMediaMarkerEnv, kFllamaMediaMarker);
}

bool _setEnv(String name, String value) {
  // fllama runs on Android, iOS and macOS only; all three have setenv.
  if (!(Platform.isAndroid ||
      Platform.isIOS ||
      Platform.isMacOS ||
      Platform.isLinux)) {
    return false;
  }
  final n = name.toNativeUtf8();
  final v = value.toNativeUtf8();
  try {
    final setenv = DynamicLibrary.process().lookupFunction<
        Int32 Function(Pointer<Utf8>, Pointer<Utf8>, Int32),
        int Function(Pointer<Utf8>, Pointer<Utf8>, int)>('setenv');
    final ok = setenv(n, v, 1) == 0;
    if (!ok) debugPrint('fllama: setenv($name) failed');
    return ok;
  } catch (e) {
    debugPrint('fllama: could not set $name: $e');
    return false;
  } finally {
    malloc.free(n);
    malloc.free(v);
  }
}

/// [text] with every literal placeholder made harmless. With the
/// placeholder fixed, a message that happens to contain it would count as a
/// picture that isn't there and fail the whole request.
String neutralizeMediaMarkers(String text) {
  if (!text.contains(kFllamaMediaMarker)) return text;
  return text.replaceAll(kFllamaMediaMarker, '<__media__ >');
}

/// What went wrong, in words for the user, when the engine answers with an
/// error instead of a reply. [raw] is the engine's own text.
String describeFllamaError(String raw, {required bool hadImages}) {
  final r = raw.trim();
  final lower = r.toLowerCase();
  if (lower.contains('failed to load image')) {
    return 'The picture could not be opened. Try a different photo '
        '(JPEG or PNG).';
  }
  if (lower.contains('failed to tokenize') ||
      lower.contains('failed to format input')) {
    return hadImages
        ? 'This model could not read the picture. Delete the model and '
            'download it again in On-Device Models, or pick another vision '
            'model.'
        : 'The model could not read this message. Start a new chat and try '
            'again.';
  }
  if (lower.contains('failed to create inference context')) {
    return 'The model could not be loaded. It may need more free memory '
        'than this device has right now: close other apps, or pick a '
        'smaller model in On-Device Models.';
  }
  if (lower.contains('exceeds the available context size') ||
      lower.contains('context size')) {
    return 'This chat no longer fits in the model\'s memory. Start a new '
        'chat, or send a smaller picture or shorter message.';
  }
  final detail = r.startsWith('Error: ') ? r.substring(7) : r;
  // Keep engine text short and on one line; it can be a JSON dump.
  final oneLine = const LineSplitter().convert(detail).join(' ').trim();
  final short =
      oneLine.length > 200 ? '${oneLine.substring(0, 200)}…' : oneLine;
  return 'The on-device model stopped with an error: $short';
}

/// An error the on-device engine reported in place of a reply. [message]
/// is already written for the user.
class OnDeviceEngineError implements Exception {
  final String message;

  /// The engine's own text, for logs.
  final String raw;

  const OnDeviceEngineError(this.message, this.raw);

  @override
  String toString() => message;
}
