import 'dart:async';
import 'dart:ffi' as ffi;
import 'dart:io';
import 'dart:isolate';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:fllama/fllama.dart' as fllama;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/local_model_spec.dart';
import '../utils/chat_template_thinking.dart';
import '../utils/fllama_cpu_support.dart';
import '../utils/fllama_media_marker.dart';
import '../utils/native_model_guard.dart';
import '../utils/on_device_attachments.dart';
import 'llm_endpoint.dart';
import 'local_model_download_service.dart';
import 'device_capability_service.dart';

/// Adapter that runs inference locally via the fllama (llama.cpp) plugin.
///
/// Wraps fllama's callback-based streaming API into a Dart [Stream] of
/// content deltas that `ChatProvider` can append to the temp assistant
/// message just like it does for LM Studio events.
class OnDeviceFllamaEndpoint implements LLMEndpoint {
  /// Chat template per model file (read once from the GGUF).
  static final Map<String, String> _templates = {};

  final LocalModelSpec spec;
  final LocalModelDownloadService _downloads =
      LocalModelDownloadService.instance;

  /// Outstanding fllama request id, so we can call
  /// [fllama.fllamaCancelInference] when the user taps Stop.
  int? _activeRequestId;

  /// Set by [cancel]: an empty finish after it is a stop, not a failure.
  bool _cancelRequested = false;

  /// Every request still generating, on any endpoint.
  static final Set<int> _running = <int>{};

  static const _deviceChannel =
      MethodChannel('net.neuro9.lmmini/device_capability');
  static bool _toldAndroid = false;

  /// Tells the Android side that llama.cpp runs in this process, so the
  /// process is not kept once the app's screen is gone (see
  /// `MainActivity.exitIfUnused` for why it must not be reused).
  static Future<void> _markInferenceUsed() async {
    if (_toldAndroid || !Platform.isAndroid) return;
    _toldAndroid = true;
    try {
      await _deviceChannel.invokeMethod<void>('markOnDeviceInferenceUsed');
    } catch (e) {
      debugPrint('OnDeviceFllama: could not mark inference used: $e');
    }
  }

  /// Stops every running generation at once, in native code, without
  /// waiting. Called when the Flutter engine is going away.
  ///
  /// This only saves battery: fllama notices a cancel when the model has
  /// been silent for a second, so a fast generation runs on to its end.
  /// What keeps a leftover generation from crashing the next start is the
  /// Android side ending the process (`MainActivity.exitIfUnused`).
  ///
  /// The normal cancel posts a message to fllama's helper isolate, which no
  /// longer runs by then, so the native function is called directly.
  static void cancelAllNow() {
    if (_running.isEmpty) return;
    final ids = _running.toList();
    _running.clear();
    if (!Platform.isAndroid || !FllamaCpuSupport.isSupported) return;
    try {
      final cancel = ffi.DynamicLibrary.open('libfllama.so')
          .lookupFunction<ffi.Void Function(ffi.Int), void Function(int)>(
              'fllama_inference_cancel');
      for (final id in ids) {
        cancel(id);
      }
      debugPrint('OnDeviceFllama: stopped ${ids.length} generation(s) at exit');
    } catch (e) {
      debugPrint('OnDeviceFllama: could not stop generations at exit: $e');
    }
  }

  OnDeviceFllamaEndpoint(this.spec);

  @override
  String get id => 'fllama:${spec.id}';

  @override
  EndpointKind get kind => EndpointKind.onDeviceGguf;

  @override
  String get displayName => '${spec.displayName} (on-device)';

  @override
  EndpointTier get tier =>
      spec.tier == LocalModelTier.free ? EndpointTier.free : EndpointTier.pro;

  @override
  EndpointCapabilities get capabilities => EndpointCapabilities(
        supportsToolCalls: spec.supportsToolCalls,
        supportsVision: spec.supportsVision,
        supportsStreaming: true,
        isMetered: false,
      );

  @override
  Future<bool> isAvailable() async {
    if (!Platform.isIOS && !Platform.isAndroid && !Platform.isMacOS) {
      return false;
    }
    if (!FllamaCpuSupport.isSupported) return false;
    await _downloads.init();
    final entry = _downloads.entryById(spec.id);
    if (entry == null || entry.status != LocalModelStatus.ready) return false;
    final path = entry.localPath;
    if (path == null) return false;
    return File(path).exists();
  }

  @override
  Future<List<EndpointModelInfo>> listModels() async => [
        EndpointModelInfo(
          id: spec.id,
          displayName: spec.displayName,
          supportsTools: spec.supportsToolCalls,
          supportsVision: spec.supportsVision,
        ),
      ];

  /// Streams content deltas (just the newly-generated text since the last
  /// callback) for a multi-turn chat.
  ///
  /// `messages` should already include the system prompt as the first entry
  /// when one is desired; this method does not auto-inject anything.
  Stream<String> streamChat({
    required List<({String role, String content})> messages,
    int maxTokens = 1024,
    double temperature = 0.7,
    double topP = 0.95,
    int contextSize = 4096,
    int numGpuLayers = 99, // honored on platforms that support GPU offload
    double frequencyPenalty = 0.0,
    // llama.cpp's default penalty_repeat is 1.1; fllama maps `presencePenalty`
    // onto that knob, so 1.1 keeps parity with chat-template-trained models.
    double presencePenalty = 1.1,

    /// Multimodal projector path for vision GGUFs (optional).
    String? mmprojPath,

    /// The user's Think setting. Off: templates that support it are told not
    /// to think. On: a template-added `<think>` is put back into the reply so
    /// the reasoning shows in the collapsed thoughts section.
    bool thinking = true,

    /// Told once when the model is in memory and the prompt (and any
    /// picture) is being read, so the caller can stop saying "Loading".
    void Function()? onModelReady,
  }) {
    final controller = StreamController<String>();
    () async {
      // Must run before any package:fllama call: opening libfllama.so on
      // an ARMv8.0 Android phone crashes the whole app (SIGILL).
      if (!FllamaCpuSupport.isSupported) {
        controller.addError(StateError(FllamaCpuSupport.unsupportedMessage));
        await controller.close();
        return;
      }
      if (Platform.isIOS && await _isIosSimulator()) {
        controller.addError(StateError(
          'GGUF (fllama) inference is not available in the iOS Simulator — '
          'the native fllama library is not bundled for simulator builds. '
          'Run on a physical iPhone/iPad to test on-device chat.',
        ));
        await controller.close();
        return;
      }
      // llama.cpp must look for the same picture placeholder fllama writes,
      // and it decides when it first loads a vision model: set it first.
      final markerPinned = pinFllamaMediaMarker();
      final hasImages =
          messages.any((m) => m.content.contains('<img src="data:image/'));
      if (hasImages && !markerPinned) {
        controller.addError(const OnDeviceEngineError(
          'Pictures can\'t be read by on-device models on this device. '
              'Remove the picture, or use a server for vision.',
          'media marker not pinned',
        ));
        await controller.close();
        return;
      }
      final entry = _downloads.entryById(spec.id);
      if (entry == null || entry.localPath == null) {
        controller.addError(StateError(
          'On-device model "${spec.displayName}" is not downloaded.',
        ));
        await controller.close();
        return;
      }
      final path = entry.localPath!;
      if (!await File(path).exists()) {
        controller.addError(StateError('Model file missing on disk: $path'));
        await controller.close();
        return;
      }
      // Not a model at all (an error page saved as the file, or a download
      // that never got going): say so instead of handing it to llama.cpp.
      final fileProblem = ggufFileProblem(path);
      if (fileProblem != null) {
        controller.addError(StateError(
          '"${spec.displayName}" can\'t be loaded: its file is $fileProblem. '
          'Delete it and download it again in On-Device Models.',
        ));
        await controller.close();
        return;
      }
      // The vision file gets the same look: a damaged one fails the whole
      // model load, pictures or not.
      if (mmprojPath != null) {
        final visionProblem = ggufFileProblem(mmprojPath);
        if (visionProblem != null) {
          controller.addError(StateError(
            'The vision file of "${spec.displayName}" is $visionProblem. '
            'Delete the model and download it again in On-Device Models.',
          ));
          await controller.close();
          return;
        }
      }
      // A model that doesn't fit makes llama.cpp's failed-load cleanup crash
      // the app natively, so refuse it in Dart first.
      var visionPath = mmprojPath;
      if (Platform.isAndroid) {
        final cap = await DeviceCapabilityService.instance.get();
        final modelBytes = await File(path).length();
        final visionBytes =
            visionPath != null && await File(visionPath).exists()
                ? await File(visionPath).length()
                : 0;
        switch (onDeviceMemoryFit(
          ramGb: cap.ramGb,
          modelBytes: modelBytes,
          visionBytes: visionBytes,
          hasImages: hasImages,
        )) {
          case OnDeviceMemoryFit.fits:
            break;
          case OnDeviceMemoryFit.textOnly:
            // Text chat doesn't need the vision file; leaving it out is the
            // difference between an answer and a refusal on a 6 GB phone.
            visionPath = null;
          case OnDeviceMemoryFit.noRoomForPictures:
            controller.addError(StateError(
              'This phone (${cap.ramGb.toStringAsFixed(0)} GB RAM) doesn\'t '
              'have the memory for "${spec.displayName}" to read pictures. '
              'Text chat with it still works. For pictures, pick a smaller '
              'vision model in On-Device Models (for example LFM 2.5 VL).',
            ));
            await controller.close();
            return;
          case OnDeviceMemoryFit.tooBig:
            controller.addError(StateError(
              '"${spec.displayName}" needs more memory than this phone has '
              '(${cap.ramGb.toStringAsFixed(0)} GB RAM). Pick a smaller '
              'model.',
            ));
            await controller.close();
            return;
        }
      }

      // Map our role strings → fllama's Role enum.
      fllama.Role roleFor(String r) {
        switch (r) {
          case 'system':
            return fllama.Role.system;
          case 'assistant':
            return fllama.Role.assistant;
          case 'tool':
            // fllama lacks a dedicated tool role; fold into user so the
            // model still sees the content.
            return fllama.Role.user;
          case 'user':
          default:
            return fllama.Role.user;
        }
      }

      final fllamaMessages = messages
          .map((m) => fllama.Message(
                roleFor(m.role),
                // Never empty: see [OnDeviceAttachments.neverEmpty].
                OnDeviceAttachments.neverEmpty(
                  neutralizeMediaMarkers(m.content),
                ),
              ))
          .toList();

      // fllama copies the whole request, logger included, to its helper
      // isolate. A logger that closed over anything here would take the
      // stream controller and the caller's state along; that copy fails and
      // the request is silently never sent. So the logger holds one port.
      ReceivePort? readyPort;
      if (onModelReady != null) {
        var told = false;
        readyPort = ReceivePort()
          ..listen((_) {
            if (told || controller.isClosed) return;
            told = true;
            onModelReady();
          });
        final port = readyPort;
        unawaited(controller.done.whenComplete(port.close));
      }
      String? jinjaTemplate;
      var prefixThink = false;
      try {
        final template =
            _templates[path] ??= await fllama.fllamaChatTemplateGet(path);
        if (!thinking && ChatTemplateThinking.canDisableThinking(template)) {
          jinjaTemplate = ChatTemplateThinking.withThinkingOff(template);
        } else if (ChatTemplateThinking.prefillsThink(template)) {
          prefixThink = true;
        }
      } catch (e) {
        debugPrint('OnDeviceFllama: chat template check failed: $e');
      }

      final request = fllama.OpenAiRequest(
        modelPath: path,
        jinjaTemplate: jinjaTemplate,
        mmprojPath: visionPath,
        messages: fllamaMessages,
        temperature: temperature,
        topP: topP,
        maxTokens: maxTokens,
        contextSize: contextSize,
        numGpuLayers: numGpuLayers,
        frequencyPenalty: frequencyPenalty,
        presencePenalty: presencePenalty,
        // The engine's own log says when loading ends; nothing else does.
        logger: readyPort == null
            ? null
            : fllamaModelReadyLogger(readyPort.sendPort),
      );

      // fllama's callback delivers the *full* response so far on every tick;
      // we diff against the previous snapshot to emit incremental deltas.
      String previous = '';
      // Template put `<think>` in the prompt: restore it in front of the
      // reply once we know the model didn't write its own.
      var thinkDecided = !prefixThink;
      try {
        await _markInferenceUsed();
        final reqId =
            await fllama.fllamaChat(request, (response, responseJson, done) {
          if (controller.isClosed) return;
          // The engine reports a failure as the whole reply, with no JSON
          // beside it and nothing streamed before. Shown as a reply it read
          // as the model's answer ("Failed to format input: …").
          if (done &&
              previous.isEmpty &&
              responseJson.trim().isEmpty &&
              response.trim().isNotEmpty) {
            // The text can be stray bytes (see [isReadableEngineError]):
            // keep them for the error log.
            debugPrint('OnDeviceFllama: engine error: $response '
                '(${engineErrorBytesForLog(response)}; '
                'msgs=${messages.length} ctx=$contextSize)');
            final finished = _activeRequestId;
            if (finished != null) _running.remove(finished);
            _activeRequestId = null;
            controller.addError(OnDeviceEngineError(
              describeFllamaError(
                response,
                hadImages: hasImages,
                promptNearContextLimit:
                    fllamaPromptNearContextLimit(messages, contextSize),
              ),
              response,
            ));
            controller.close();
            return;
          }
          if (done &&
              fllamaFinishedWithoutReply(
                response: response,
                responseJson: responseJson,
                streamedAny: previous.isNotEmpty,
                cancelled: _cancelRequested,
              )) {
            debugPrint('OnDeviceFllama: finished with no reply and no '
                'error text (msgs=${messages.length} ctx=$contextSize)');
            final finished = _activeRequestId;
            if (finished != null) _running.remove(finished);
            _activeRequestId = null;
            controller.addError(OnDeviceEngineError(
              describeFllamaError(
                '',
                hadImages: hasImages,
                promptNearContextLimit:
                    fllamaPromptNearContextLimit(messages, contextSize),
              ),
              '',
            ));
            controller.close();
            return;
          }
          if (!thinkDecided) {
            final head = response.trimLeft();
            if (head.length < 7 && '<think>'.startsWith(head) && !done) {
              return; // too early to tell
            }
            thinkDecided = true;
            if (!head.startsWith('<think>')) controller.add('<think>\n');
          }
          if (response.length > previous.length) {
            controller.add(response.substring(previous.length));
            previous = response;
          }
          if (done) {
            final finished = _activeRequestId;
            if (finished != null) _running.remove(finished);
            _activeRequestId = null;
            controller.close();
          }
        });
        if (!controller.isClosed) {
          _activeRequestId = reqId;
          _running.add(reqId);
        }
      } catch (e, st) {
        if (!controller.isClosed) {
          controller.addError(e, st);
          await controller.close();
        }
      }
    }();
    return controller.stream;
  }

  /// Cancel any in-flight inference on this endpoint. Safe to call when no
  /// request is active.
  void cancel() {
    _cancelRequested = true;
    final id = _activeRequestId;
    if (id != null) {
      try {
        fllama.fllamaCancelInference(id);
      } catch (_) {/* native may not expose cancel on every platform */}
      _running.remove(id);
      _activeRequestId = null;
    }
  }

  static Future<bool> _isIosSimulator() async {
    try {
      final info = await DeviceInfoPlugin().iosInfo;
      return !info.isPhysicalDevice;
    } catch (_) {
      return false;
    }
  }
}

/// A fllama logger that only reports "the model is in memory". Made here,
/// outside any method, so the closure holds [port] and nothing else (see
/// the note where it is used).
@visibleForTesting
void Function(String) fllamaModelReadyLogger(SendPort port) => (String line) {
      if (line.contains('[fllama] Model ready')) port.send(null);
    };
