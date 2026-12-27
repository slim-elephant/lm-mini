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

import 'context_fit.dart';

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

/// Shown when the engine stopped and its own reason can't be read.
const String kOnDeviceStoppedUnexpectedly =
    'The on-device model stopped unexpectedly. Try again; if it keeps '
    'happening, start a new chat or pick a smaller model.';

/// Whether [raw] reads as an error message and not as stray bytes.
///
/// fllama hands its error text to Dart through an asynchronous callback
/// (`NativeCallable.listener`), and the C++ side frees that text as soon as
/// the call returns. By the time Dart reads the pointer the memory may hold
/// anything: users saw "…stopped with an error: O" and "…: DXa". Every real
/// llama.cpp / fllama message is an English sentence or a JSON dump, so
/// text with fewer than two words, or with control characters, is not one.
bool isReadableEngineError(String raw) {
  final r = raw.trim();
  if (r.length < 12) return false;
  for (final cu in r.codeUnits) {
    final isLayout = cu == 0x09 || cu == 0x0A || cu == 0x0D;
    if ((cu < 0x20 && !isLayout) || cu == 0x7F || cu == 0xFFFD) return false;
  }
  return RegExp(r'[A-Za-z]{3,}').allMatches(r).length >= 2;
}

/// [raw] as hex bytes, for the error log (at most the first 64).
String engineErrorBytesForLog(String raw) {
  final bytes = utf8.encode(raw);
  final shown = bytes.take(64).map((b) => b.toRadixString(16).padLeft(2, '0'));
  return '${bytes.length} bytes: ${shown.join(' ')}'
      '${bytes.length > 64 ? ' …' : ''}';
}

/// True when the engine said "done" with no reply, no final JSON and no
/// error text, and the user did not press Stop. That is a failure too: the
/// engine gave up before its final result, or its error text was already
/// gone from memory when it was read.
bool fllamaFinishedWithoutReply({
  required String response,
  required String responseJson,
  required bool streamedAny,
  required bool cancelled,
}) =>
    !cancelled &&
    !streamedAny &&
    response.trim().isEmpty &&
    responseJson.trim().isEmpty;

final RegExp _inlinePicture = RegExp(r'<img src="data:[^"]*">');

/// Whether the prompt is about as large as the [contextSize] window, going
/// by the app's own token estimate. Used to name the likely cause when the
/// engine's error text can't be read.
bool fllamaPromptNearContextLimit(
  Iterable<({String role, String content})> messages,
  int contextSize,
) {
  if (contextSize <= 0) return false;
  var tokens = 0;
  for (final m in messages) {
    // A picture is inline base64 here; its length says nothing about tokens.
    final text = m.content.replaceAll(_inlinePicture, '');
    tokens += ContextFit.estimateTokens(text) + 4;
  }
  return tokens >= contextSize * 0.85;
}

/// What went wrong, in words for the user, when the engine answers with an
/// error instead of a reply. [raw] is the engine's own text.
String describeFllamaError(
  String raw, {
  required bool hadImages,
  bool promptNearContextLimit = false,
}) {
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
  if (!isReadableEngineError(detail)) {
    // Not a message at all (see [isReadableEngineError]). The real reason
    // is lost; a prompt about as large as the window is the usual one.
    if (promptNearContextLimit) {
      return 'This chat no longer fits in the model\'s memory. Start a new '
          'chat, or send a smaller picture or shorter message.';
    }
    return kOnDeviceStoppedUnexpectedly;
  }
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
