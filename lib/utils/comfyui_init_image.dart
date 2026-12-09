/// Image-to-image for ComfyUI text-to-image graphs.
///
/// A text-to-image graph starts its sampler from an empty latent. To start
/// from a reference picture instead, the picture is loaded, scaled to the
/// graph's size, encoded with the graph's own VAE, and fed to the sampler
/// with a denoise below 1.
library;

import 'dart:convert';

/// Placeholder a custom workflow can put in a `LoadImage` node to receive
/// the reference picture itself (for image-editing models, which need their
/// own graph). When present, the workflow is left as written.
const String kComfyInitImagePlaceholder = '%INIT_IMAGE%';

/// Placeholder for the strength (0–1) in a custom workflow.
const String kComfyInitStrengthPlaceholder = '%INIT_STRENGTH%';

const _kLoadId = 'lmmini_init_load';
const _kScaleId = 'lmmini_init_scale';
const _kEncodeId = 'lmmini_init_encode';

bool _isLink(Object? v) => v is List && v.length == 2 && v.first != null;

/// How a reference picture was put into a workflow.
enum ComfyInitImageMode {
  /// The workflow can't take one; it runs from the prompt alone.
  none,

  /// The sampler starts from the picture instead of noise.
  imageToImage,

  /// An image-editing model reads the picture alongside the prompt, which
  /// should then be an instruction ("keep the character, change the
  /// expression") rather than a description.
  edit,
}

/// Text encoders of image-editing models, and the input each takes its
/// first reference picture on.
const Map<String, String> kComfyEditEncoderImageInputs = {
  'TextEncodeQwenImage21': 'images.image_1',
  'TextEncodeQwenImageEditPlus': 'image1',
  'TextEncodeQwenImageEdit': 'image',
};

/// Whether the model file [name] can go into a loader node of [classType].
/// A GGUF loader lists only `.gguf` files and the plain loaders only the
/// others; a server with both kinds offers both names, and the wrong one in
/// a workflow's loader makes the server refuse the whole request. When it
/// doesn't fit, the workflow keeps the model it was saved with.
bool comfyModelFitsLoader(String classType, String name) =>
    classType.toLowerCase().contains('gguf') ==
    name.toLowerCase().endsWith('.gguf');

/// The Qwen-Image 2.1 text encoder. Its model can return transparency.
const String kComfyQwen21Encoder = 'TextEncodeQwenImage21';

/// Where the same encoders take a second reference picture. Encoders that
/// read only one are not listed.
const Map<String, String> kComfyEditEncoderSecondImageInputs = {
  'TextEncodeQwenImage21': 'images.image_2',
  'TextEncodeQwenImageEditPlus': 'image2',
};

/// Id of the node that loads the second reference picture.
const String kComfySecondLoadId = 'lmmini_init_load2';

/// Whether a workflow (template text or API graph as JSON) contains an
/// image-editing text encoder.
bool comfyWorkflowTextHasEditEncoder(String workflowText) =>
    kComfyEditEncoderImageInputs.keys.any(workflowText.contains);

/// Gives [workflow] (API format) the uploaded picture [imageName] in the
/// best way it supports: as an editing model's reference when it has an
/// editing text encoder, otherwise as the sampler's starting image.
ComfyInitImageMode applyComfyReferenceImage(
  Map<String, dynamic> workflow, {
  required String imageName,
  required double strength,
  required int width,
  required int height,
  int? referenceResolution,
  String? secondImageName,
}) {
  if (_applyComfyEditReference(
    workflow,
    imageName: imageName,
    referenceResolution: referenceResolution,
    secondImageName: secondImageName,
  )) {
    return ComfyInitImageMode.edit;
  }
  return applyComfyInitImage(
    workflow,
    imageName: imageName,
    strength: strength,
    width: width,
    height: height,
  )
      ? ComfyInitImageMode.imageToImage
      : ComfyInitImageMode.none;
}

/// Wires the picture into every editing text encoder, replacing a picture
/// the workflow already had there, and gives the encoder the graph's VAE
/// when it has none (it needs one to read the picture). Returns false when
/// the graph has no such encoder.
///
/// Replacing matters: a workflow taken from the server's last run, or saved
/// from an editing session, still points at whatever picture was used then,
/// and every character would otherwise come out as that picture.
bool _applyComfyEditReference(
  Map<String, dynamic> workflow, {
  required String imageName,
  int? referenceResolution,
  String? secondImageName,
}) {
  Object? vaeLink;
  for (final n in workflow.values) {
    if (n is Map<String, dynamic> && n['class_type'] == 'VAEDecode') {
      final inputs = n['inputs'];
      final link = inputs is Map ? inputs['vae'] : null;
      if (_isLink(link)) {
        vaeLink = link;
        break;
      }
    }
  }
  var applied = false;
  var secondApplied = false;
  for (final n in workflow.values.toList()) {
    if (n is! Map<String, dynamic>) continue;
    final input = kComfyEditEncoderImageInputs[n['class_type']];
    final inputs = n['inputs'];
    if (input == null || inputs is! Map<String, dynamic>) continue;
    inputs[input] = [_kLoadId, 0];
    final secondInput = kComfyEditEncoderSecondImageInputs[n['class_type']];
    if (secondImageName != null && secondInput != null) {
      inputs[secondInput] = [kComfySecondLoadId, 0];
      secondApplied = true;
    }
    if (!_isLink(inputs['vae']) && vaeLink != null) inputs['vae'] = vaeLink;
    // Only encoders that expose the size as a plain number.
    if (referenceResolution != null && inputs['resolution'] is num) {
      inputs['resolution'] = referenceResolution;
    }
    applied = true;
  }
  if (applied) {
    workflow[_kLoadId] = <String, dynamic>{
      'class_type': 'LoadImage',
      'inputs': <String, dynamic>{'image': imageName},
    };
  }
  if (secondApplied) {
    workflow[kComfySecondLoadId] = <String, dynamic>{
      'class_type': 'LoadImage',
      'inputs': <String, dynamic>{'image': secondImageName},
    };
  }
  return applied;
}

/// Rewires [workflow] (API format) in place so its sampler starts from the
/// uploaded picture [imageName]. Returns false, changing nothing, when the
/// graph has no sampler fed by an empty latent or no VAE to encode with.
///
/// [strength] is how far the result may move from the picture (0–1).
/// [width] and [height] are used when the graph's latent size isn't a plain
/// number.
bool applyComfyInitImage(
  Map<String, dynamic> workflow, {
  required String imageName,
  required double strength,
  required int width,
  required int height,
}) {
  Map<String, dynamic>? node(Object? id) {
    final n = workflow[id?.toString()];
    return n is Map<String, dynamic> ? n : null;
  }

  Map<String, dynamic>? inputsOf(Map<String, dynamic>? n) {
    final i = n?['inputs'];
    return i is Map<String, dynamic> ? i : null;
  }

  // The VAE the graph decodes with is the one to encode with.
  Object? vaeLink;
  for (final n in workflow.values) {
    if (n is Map<String, dynamic> && n['class_type'] == 'VAEDecode') {
      final link = inputsOf(n)?['vae'];
      if (_isLink(link)) {
        vaeLink = link;
        break;
      }
    }
  }
  if (vaeLink == null) return false;

  final samplers = <Map<String, dynamic>>[];
  Map<String, dynamic>? latentInputs;
  for (final n in workflow.values) {
    if (n is! Map<String, dynamic>) continue;
    final type = n['class_type'];
    if (type != 'KSampler' && type != 'KSamplerAdvanced') continue;
    final link = inputsOf(n)?['latent_image'];
    if (!_isLink(link)) continue;
    final source = node((link as List).first);
    final sourceType = source?['class_type']?.toString() ?? '';
    if (!sourceType.startsWith('Empty') || !sourceType.contains('Latent')) {
      continue;
    }
    samplers.add(n);
    latentInputs ??= inputsOf(source);
  }
  if (samplers.isEmpty) return false;

  final w = latentInputs?['width'];
  final h = latentInputs?['height'];
  final amount = strength.clamp(0.05, 1.0);

  workflow[_kLoadId] = <String, dynamic>{
    'class_type': 'LoadImage',
    'inputs': <String, dynamic>{'image': imageName},
  };
  workflow[_kScaleId] = <String, dynamic>{
    'class_type': 'ImageScale',
    'inputs': <String, dynamic>{
      'image': [_kLoadId, 0],
      'upscale_method': 'lanczos',
      'width': w is int ? w : width,
      'height': h is int ? h : height,
      'crop': 'center',
    },
  };
  workflow[_kEncodeId] = <String, dynamic>{
    'class_type': 'VAEEncode',
    'inputs': <String, dynamic>{
      'pixels': [_kScaleId, 0],
      'vae': vaeLink,
    },
  };

  for (final sampler in samplers) {
    final inputs = inputsOf(sampler)!;
    inputs['latent_image'] = [_kEncodeId, 0];
    if (sampler['class_type'] == 'KSampler') {
      inputs['denoise'] = amount;
    } else {
      // KSamplerAdvanced has no denoise; skipping the first steps does the
      // same job.
      final steps = inputs['steps'];
      if (steps is int && steps > 0) {
        inputs['start_at_step'] =
            (steps * (1 - amount)).round().clamp(0, steps - 1);
        inputs['add_noise'] = 'enable';
      }
    }
  }
  return true;
}

/// File name that stands for "the picture another graph makes" until
/// [chainComfyWorkflows] replaces it with a link to that graph.
const String kComfyAnchorImageName = '__lmmini_anchor__';

/// The link to the picture [workflow] saves: what feeds its first save or
/// preview node. Null when it has none.
List<dynamic>? comfyOutputImageLink(Map<String, dynamic> workflow) {
  const savers = {'SaveImage', 'PreviewImage', 'SaveImageWebsocket'};
  for (final n in workflow.values) {
    if (n is! Map || !savers.contains(n['class_type'])) continue;
    final inputs = n['inputs'];
    final link = inputs is Map ? inputs['images'] : null;
    if (_isLink(link)) return List<dynamic>.from(link as List);
  }
  return null;
}

/// Ids of the nodes [chainComfyWorkflows] adds start with this.
const String kComfyChainPrefix = 'anchor_';

/// Takes out of [workflow] what the app itself put into an earlier
/// request: a chained graph's extra nodes and its reference pictures.
///
/// A graph read back from the server (its last run, or the one saved with
/// a picture) may be a chained one. Used as a template, its extra nodes
/// would collide with the ones the next chain adds and tie the graph in a
/// loop, which the server refuses. Inputs that read from a removed node
/// are dropped; a reference picture is wired in again afterwards.
void stripComfyChainNodes(Map<String, dynamic> workflow) {
  // A second reference picture from an earlier request goes too: left
  // in, the next character would be dressed from it.
  final gone = workflow.keys
      .where((k) => k.startsWith(kComfyChainPrefix) || k == kComfySecondLoadId)
      .toSet();
  // So does the reference picture an earlier request gave an editing
  // encoder. A request without a picture would otherwise redraw whoever
  // was on the server's last run instead of following its prompt. (A
  // picture wired into a sampler is left alone: its graph needs one.)
  if (workflow[_kLoadId] is Map) {
    var onlyEncoders = true;
    for (final n in workflow.values) {
      if (n is! Map) continue;
      final inputs = n['inputs'];
      if (inputs is! Map) continue;
      final own = kComfyEditEncoderImageInputs[n['class_type']];
      for (final e in inputs.entries) {
        if (_isLink(e.value) &&
            (e.value as List).first.toString() == _kLoadId &&
            e.key != own) {
          onlyEncoders = false;
        }
      }
    }
    if (onlyEncoders) gone.add(_kLoadId);
  }
  if (gone.isEmpty) return;
  workflow.removeWhere((k, _) => gone.contains(k));
  for (final n in workflow.values) {
    final inputs = n is Map ? n['inputs'] : null;
    if (inputs is! Map) continue;
    inputs.removeWhere(
        (_, v) => _isLink(v) && gone.contains((v as List).first.toString()));
  }
}

/// One graph that makes [anchor]'s picture and hands it straight to [main]
/// as its reference, so both can be queued before the first has run.
///
/// [main] must have been built with [kComfyAnchorImageName] as its
/// reference picture. The anchor's nodes that are identical in both graphs
/// (model loaders, mostly) are shared; the rest are added under new ids.
/// The anchor's picture is not saved by this graph. Because the anchor's
/// part is identical in every graph chained to it, the server makes it
/// once and reuses it for the next ones.
///
/// Returns null when [main] doesn't read the placeholder or [anchor] has no
/// picture output.
Map<String, dynamic>? chainComfyWorkflows({
  required Map<String, dynamic> anchor,
  required Map<String, dynamic> main,
}) {
  final placeholders = <String>{
    for (final e in main.entries)
      if (e.value is Map &&
          (e.value as Map)['class_type'] == 'LoadImage' &&
          (e.value as Map)['inputs'] is Map &&
          ((e.value as Map)['inputs'] as Map)['image'] ==
              kComfyAnchorImageName)
        e.key,
  };
  final out = comfyOutputImageLink(anchor);
  if (placeholders.isEmpty || out == null) return null;

  // Everything the anchor's picture depends on.
  final needed = <String>{};
  void visit(String id) {
    final node = anchor[id];
    if (node is! Map || !needed.add(id)) return;
    final inputs = node['inputs'];
    if (inputs is! Map) return;
    for (final v in inputs.values) {
      if (_isLink(v)) visit((v as List).first.toString());
    }
  }

  visit(out.first.toString());
  if (needed.isEmpty) return null;

  // A node both graphs have, with the same settings and the same sources.
  final sameMemo = <String, bool>{};
  bool same(String id) {
    final known = sameMemo[id];
    if (known != null) return known;
    sameMemo[id] = false; // guards against a malformed, cyclic graph
    final a = anchor[id];
    final m = main[id];
    var result = false;
    if (a is Map && m is Map && a['class_type'] == m['class_type']) {
      final ai = a['inputs'];
      final mi = m['inputs'];
      if (ai is Map && mi is Map && ai.length == mi.length) {
        result = true;
        for (final e in ai.entries) {
          final other = mi[e.key];
          if (_isLink(e.value)) {
            final link = e.value as List;
            if (!_isLink(other) ||
                (other as List).first.toString() != link.first.toString() ||
                other[1] != link[1] ||
                !same(link.first.toString())) {
              result = false;
              break;
            }
          } else if (!mi.containsKey(e.key) ||
              jsonEncode(other) != jsonEncode(e.value)) {
            result = false;
            break;
          }
        }
      }
    }
    return sameMemo[id] = result;
  }

  String idIn(String id) => same(id) ? id : '$kComfyChainPrefix$id';

  final merged = <String, dynamic>{};
  for (final id in needed) {
    if (same(id)) continue;
    final node =
        jsonDecode(jsonEncode(anchor[id])) as Map<String, dynamic>;
    final inputs = node['inputs'] as Map<String, dynamic>;
    for (final key in inputs.keys.toList()) {
      final v = inputs[key];
      if (_isLink(v)) {
        inputs[key] = [idIn((v as List).first.toString()), v[1]];
      }
    }
    merged[idIn(id)] = node;
  }
  final anchorPicture = [idIn(out.first.toString()), out[1]];
  for (final e in main.entries) {
    if (placeholders.contains(e.key)) continue;
    if (e.value is! Map) {
      merged[e.key] = e.value;
      continue;
    }
    final node = jsonDecode(jsonEncode(e.value)) as Map<String, dynamic>;
    final inputs = node['inputs'];
    if (inputs is Map<String, dynamic>) {
      for (final key in inputs.keys.toList()) {
        final v = inputs[key];
        if (_isLink(v) && placeholders.contains((v as List).first.toString())) {
          inputs[key] = List<dynamic>.from(anchorPicture);
        }
      }
    }
    merged[e.key] = node;
  }
  return merged;
}
