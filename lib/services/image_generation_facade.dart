import 'package:flutter/foundation.dart';
import 'package:lm_mini_premium/lm_mini_premium.dart';

import '../models/app_settings.dart';
import '../utils/comfyui_catalog.dart';
import '../utils/image_gen_unreachable_error.dart';
import '../utils/reference_image.dart';
import 'cloud_image_service.dart';
import 'comfyui_service.dart';
import 'image_generation_service.dart';
import 'local_sd_asset_download_service.dart';
import 'on_device_sd_endpoint.dart';

// ═══════════════════════════════════════════════════════════════════════════
//  Image Generation Facade
// ═══════════════════════════════════════════════════════════════════════════
//
// Thin routing layer over AUTOMATIC1111, ComfyUI, and on-device Core ML so
// call sites can generate an image with a single call regardless of which
// backend the user has selected under Settings → Image Generation.
// ═══════════════════════════════════════════════════════════════════════════

String imageGenBackendLabel(AppSettings settings) {
  switch (settings.imageGenProvider) {
    case 'comfyui':
      return 'ComfyUI';
    case 'onDevice':
      return 'On-device';
    case 'cloud':
      return cloudImageProviderFor(settings)?.name ?? 'Cloud';
    default:
      return 'AUTOMATIC1111';
  }
}

/// The cloud provider chosen to make pictures, when it still exists and can.
CloudApiProvider? cloudImageProviderFor(AppSettings settings) {
  final id = settings.imageGenCloudProviderId;
  if (id.isEmpty) return null;
  for (final p in CloudApiService().providers) {
    if (p.id == id && CloudImageService.supports(p.type)) return p;
  }
  return null;
}

/// The image model to ask the chosen cloud provider for.
String cloudImageModelFor(AppSettings settings, CloudApiProvider provider) {
  final chosen = settings.imageGenCloudModel.trim();
  return chosen.isNotEmpty
      ? chosen
      : CloudImageService.defaultModel(provider.type);
}

const Duration _kCloudImageTimeout = Duration(minutes: 5);

const String _kNoCloudImageProvider =
    'No cloud provider is chosen for images. Pick one under Settings → '
    'Image Generation.';

/// Fail fast when ComfyUI / A1111 is down instead of waiting on a 10-minute
/// txt2img / prompt timeout.
Future<void> ensureImageBackendReachable(AppSettings settings) async {
  if (settings.imageGenProvider == 'onDevice') return;
  // A cloud request answers quickly when the key or model is wrong, so
  // there is no separate check that would only add a round trip.
  if (settings.imageGenProvider == 'cloud') return;
  final label = imageGenBackendLabel(settings);
  final url = settings.effectiveImageGenUrl.trim();
  if (url.isEmpty) {
    throw ImageGenUnreachableError(providerLabel: label, url: '');
  }
  String? err;
  try {
    err = await testBackendConnection(settings).timeout(
      const Duration(seconds: 8),
      onTimeout: () => 'Timed out after 8 seconds',
    );
  } catch (e) {
    err = e.toString();
  }
  if (err != null && err.trim().isNotEmpty) {
    final parsed = ImageGenUnreachableError.parse(err);
    throw ImageGenUnreachableError(
      providerLabel: parsed?.providerLabel ?? label,
      url: url,
      detail: err,
      kind: parsed?.kind ?? ImageGenUnreachableKind.down,
    );
  }
}

/// Dispatch a text-to-image generation request to whichever backend is
/// currently selected in [AppSettings.imageGenProvider].
Future<GeneratedImage> generateImageForSettings({
  required AppSettings settings,
  required Txt2ImgParams params,
  void Function(GenerationProgress)? onProgress,
  void Function(String promptId)? onQueued,
  bool Function()? isCancelled,
  Duration? timeout,
  Txt2ImgParams? anchor,
  String? resumePromptId,
}) async {
  // A job queued on ComfyUI earlier only needs collecting.
  if (resumePromptId != null && settings.imageGenProvider == 'comfyui') {
    return ComfyUIService().collectImage(
      settings.effectiveImageGenUrl,
      resumePromptId,
      headers: settings.imageGenRelayHeaders,
      isCancelled: isCancelled,
      timeout: timeout ?? const Duration(minutes: 10),
    );
  }
  if (anchor != null && settings.imageGenProvider != 'comfyui') {
    throw const ComfyChainUnsupported();
  }
  final anchorReference = anchor?.initImage;
  if (anchor != null && anchorReference != null) {
    final small = await compute(downscaleReferenceSync, anchorReference);
    if (small.length != anchorReference.length) {
      anchor = anchor.withInitImage(small);
    }
  }
  // A reference picture goes out no larger than a backend needs, whichever
  // backend it is.
  final reference = params.initImage;
  if (reference != null) {
    final small = await compute(downscaleReferenceSync, reference);
    if (small.length != reference.length) {
      params = params.withInitImage(small);
    }
  }
  final second = params.secondImage;
  if (second != null) {
    if (settings.imageGenProvider != 'comfyui' &&
        settings.imageGenProvider != 'cloud') {
      throw const SecondImageUnsupported();
    }
    final small = await compute(downscaleReferenceSync, second);
    if (small.length != second.length) {
      params = params.withSecondImage(small);
    }
  }
  if (settings.imageGenProvider == 'onDevice') {
    return _generateOnDevice(settings, params, onProgress);
  }
  if (settings.imageGenProvider == 'cloud') {
    final provider = cloudImageProviderFor(settings);
    if (provider == null) throw StateError(_kNoCloudImageProvider);
    return CloudImageService.instance.generate(
      provider: provider,
      model: cloudImageModelFor(settings, provider),
      params: params,
      // One request, one picture: a batch's long allowance (meant for a
      // server working through a queue) would leave a stuck request hanging.
      timeout: timeout != null && timeout < _kCloudImageTimeout
          ? timeout
          : _kCloudImageTimeout,
    );
  }

  await ensureImageBackendReachable(settings);

  final url = settings.effectiveImageGenUrl;
  final headers = settings.imageGenRelayHeaders;

  if (settings.imageGenProvider == 'comfyui') {
    return ComfyUIService().generateImage(
      url,
      params,
      workflowJson: settings.comfyUiWorkflowJson,
      workflowPath: settings.comfyUiWorkflowPath,
      checkpoint: _checkpointFrom(settings),
      configuredClientId: settings.comfyUiClientId,
      onProgress: onProgress,
      headers: headers,
      followFormSampler: settings.comfyUiControlsLoadedFrom != null &&
          settings.comfyUiControlsLoadedFrom ==
              comfyWorkflowSettingsKey(
                settings.comfyUiWorkflowPath,
                settings.comfyUiWorkflowJson,
              ),
      workflowFields: settings.comfyUiWorkflowFields,
      saveWorkflowName: settings.comfyUiWorkflowSaveName,
      onQueued: onQueued,
      isCancelled: isCancelled,
      timeout: timeout ?? const Duration(minutes: 10),
      anchor: anchor,
    );
  }

  return ImageGenerationService().generateImage(
    url,
    params,
    onProgress: onProgress,
    headers: headers,
  );
}

Future<GeneratedImage> _generateOnDevice(
  AppSettings settings,
  Txt2ImgParams params,
  void Function(GenerationProgress)? onProgress,
) async {
  final checkpointId = settings.selectedLocalSdCheckpointId;
  if (checkpointId == null || checkpointId.isEmpty) {
    throw StateError(
        'No on-device SD checkpoint selected. Open Settings → Image Generation '
        '→ Browse on-device SD models and tap Use on a downloaded checkpoint.');
  }

  final result = await OnDeviceSdEndpoint.instance.txt2img(
    OnDeviceSdRequest(
      prompt: params.prompt,
      negativePrompt: params.negativePrompt,
      steps: params.steps,
      cfgScale: params.cfgScale,
      width: params.width,
      height: params.height,
      seed: params.seed < 0 ? null : params.seed,
      checkpointAssetId: checkpointId,
    ),
    onProgress: onProgress == null
        ? null
        : (p) => onProgress(GenerationProgress(progress: p, etaSeconds: 0)),
  );

  return GeneratedImage(
    bytes: result.pngBytes,
    info: '{"seed":${result.seed},"on_device":true}',
    seed: result.seed,
  );
}

/// Refresh model/sampler/scheduler lists for whichever provider is active.
Future<void> refreshBackendForSettings(AppSettings settings) async {
  if (settings.imageGenProvider == 'onDevice') return;
  if (settings.imageGenProvider == 'cloud') return;

  final url = settings.effectiveImageGenUrl;
  final headers = settings.imageGenRelayHeaders;
  if (url.isEmpty) return;

  if (settings.imageGenProvider == 'comfyui') {
    await ComfyUIService().refreshAll(url, headers: headers);
  } else {
    await ImageGenerationService().refreshAll(url, headers: headers);
  }
}

/// Test connectivity to the active image-gen backend.
/// Returns null on success, or an error message string.
Future<String?> testBackendConnection(AppSettings settings) async {
  if (settings.imageGenProvider == 'onDevice') {
    if (!OnDeviceSdEndpoint.instance.isPlatformSupported) {
      return 'On-device SD is only available on iOS / iPadOS.';
    }
    final id = settings.selectedLocalSdCheckpointId;
    if (id == null || id.isEmpty) {
      return 'Select a downloaded on-device checkpoint first.';
    }
    final entry = LocalSdAssetDownloadService.instance.entryById(id);
    if (entry == null ||
        entry.status != LocalSdAssetStatus.ready ||
        entry.localPath == null) {
      return 'Checkpoint is not downloaded yet.';
    }
    try {
      final ok = await OnDeviceSdEndpoint.instance.isNativeAvailable();
      if (!ok) {
        return 'Native Core ML bridge is not available. Rebuild with '
            'ios/scripts/add_stable_diffusion_to_runner.rb.';
      }
      await OnDeviceSdEndpoint.instance.load(id);
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  if (settings.imageGenProvider == 'cloud') {
    final provider = cloudImageProviderFor(settings);
    if (provider == null) return _kNoCloudImageProvider;
    return CloudImageService.instance.testConnection(provider);
  }

  final url = settings.effectiveImageGenUrl;
  final headers = settings.imageGenRelayHeaders;
  if (settings.imageGenProvider == 'comfyui') {
    return ComfyUIService().testConnection(url, headers: headers);
  }
  return ImageGenerationService().testConnection(url, headers: headers);
}

/// Interrupt the active job on whichever backend is selected.
Future<void> interruptBackend(AppSettings settings) async {
  if (settings.imageGenProvider == 'onDevice') {
    await OnDeviceSdEndpoint.instance.cancel();
    return;
  }
  // A cloud request can't be stopped once sent; the caller drops its answer.
  if (settings.imageGenProvider == 'cloud') return;
  final url = settings.effectiveImageGenUrl;
  final headers = settings.imageGenRelayHeaders;
  if (url.isEmpty) return;
  if (settings.imageGenProvider == 'comfyui') {
    await ComfyUIService().interrupt(url, headers: headers);
  } else {
    await ImageGenerationService().interrupt(url, headers: headers);
  }
}

String? _checkpointFrom(AppSettings settings) {
  // Prefer the checkpoint saved in Settings → Image Generation, then the
  // in-memory ComfyUIService pick, then the first model from refreshAll.
  final selected = settings.imageGenSelectedModel?.trim();
  if (selected != null && selected.isNotEmpty) return selected;
  final cur = ComfyUIService().currentModel?.trim();
  if (cur != null && cur.isNotEmpty) return cur;
  final models = ComfyUIService().models;
  if (models.isNotEmpty) return models.first.title;
  return null;
}
