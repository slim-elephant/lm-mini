import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../utils/native_model_guard.dart';
import 'device_capability_service.dart';

/// Why the Whisper model at [paths] must not be loaded, as a sentence for
/// the user, or null when it can be.
///
/// sherpa-onnx ends the app (it cannot be caught) on a model file that was
/// cut short, and on a model too big for the phone's memory. Both are found
/// out here instead.
Future<String?> whisperLoadProblem(
  ({String encoder, String decoder, String tokens}) paths,
) async {
  if (kIsWeb) return null;
  if (Platform.isAndroid && is32BitAndroid) return k32BitSpeechMessage;

  for (final model in [paths.encoder, paths.decoder]) {
    if (onnxFileProblem(model, minBytes: 64 * 1024) != null) {
      return 'The speech model is incomplete (${p.basename(model)} is '
          'missing or damaged). Delete it and download it again in Voice '
          'settings.';
    }
  }
  if (tokensFileProblem(paths.tokens) != null) {
    return 'The speech model is incomplete (${p.basename(paths.tokens)} is '
        'missing or damaged). Delete it and download it again in Voice '
        'settings.';
  }

  if (Platform.isAndroid) {
    try {
      final cap = await DeviceCapabilityService.instance.get();
      final bytes =
          File(paths.encoder).lengthSync() + File(paths.decoder).lengthSync();
      // Loaded, a model takes more than its files; a third of the phone's
      // memory is as far as Android lets one app go on small phones.
      if (cap.ramGb > 0 && bytes > cap.ramGb * 1e9 * 0.35) {
        return 'This speech model needs more memory than this phone has '
            '(${cap.ramGb.toStringAsFixed(0)} GB RAM). Pick a smaller one in '
            'Voice settings.';
      }
    } catch (e) {
      debugPrint('whisperLoadProblem: memory check failed: $e');
    }
  }
  return null;
}

/// Why the voice-detector model at [path] must not be loaded, or null.
String? vadLoadProblem(String path) =>
    onnxFileProblem(path, minBytes: 64 * 1024);

/// Starts a speech worker isolate and waits for it to say it is ready.
///
/// [entry] gets `[readyPort, ...args]` and must send a list whose first
/// item is its own [SendPort]. Returns null, with the isolate gone, when the
/// worker failed, ended or took longer than [timeout]: waiting for ever on a
/// worker that had died left voice input stuck on "starting".
///
/// One worker is started at a time, across all speech engines.
Future<({Isolate isolate, SendPort port})?> spawnSpeechWorker(
  void Function(List<dynamic>) entry,
  List<dynamic> args, {
  Duration timeout = const Duration(seconds: 90),
  String debugName = 'speech worker',
}) {
  return SpeechEngineGate.run(() async {
    final ready = ReceivePort();
    Isolate? isolate;
    try {
      isolate = await Isolate.spawn(
        entry,
        [ready.sendPort, ...args],
        // Both reach the same port: an error is a list of strings, an exit
        // is null. Neither starts with a SendPort.
        onError: ready.sendPort,
        onExit: ready.sendPort,
        debugName: debugName,
      );
      final message = await ready.first.timeout(timeout);
      if (message is List && message.isNotEmpty && message.first is SendPort) {
        return (isolate: isolate, port: message.first as SendPort);
      }
      debugPrint('$debugName did not start: $message');
    } on TimeoutException {
      debugPrint('$debugName timed out while loading');
    } catch (e) {
      debugPrint('$debugName failed to start: $e');
    } finally {
      ready.close();
    }
    isolate?.kill(priority: Isolate.immediate);
    return null;
  });
}
