import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/comfyui_init_image.dart';

/// A small editing graph: loader → encoder (prompt + picture) → sampler →
/// decode → save.
Map<String, dynamic> _graph({required String prompt, required String image}) =>
    jsonDecode(jsonEncode({
      '1': {
        'class_type': 'UnetLoaderGGUF',
        'inputs': {'unet_name': 'qwen.gguf'}
      },
      '2': {
        'class_type': 'VAELoader',
        'inputs': {'vae_name': 'vae.safetensors'}
      },
      '3': {
        'class_type': 'TextEncodeQwenImage21',
        'inputs': {
          'prompt': prompt,
          'vae': ['2', 0],
          'images.image_1': ['load', 0],
        }
      },
      '4': {
        'class_type': 'Sampler',
        'inputs': {
          'model': ['1', 0],
          'positive': ['3', 0],
          'seed': 7,
        }
      },
      '5': {
        'class_type': 'VAEDecode',
        'inputs': {
          'samples': ['4', 0],
          'vae': ['2', 0],
        }
      },
      '6': {
        'class_type': 'SaveImage',
        'inputs': {
          'images': ['5', 0],
          'filename_prefix': 'x',
        }
      },
      'load': {
        'class_type': 'LoadImage',
        'inputs': {'image': image}
      },
    })) as Map<String, dynamic>;

/// True when following the links of [g] ever comes back to a node.
bool _hasLoop(Map<String, dynamic> g) {
  final state = <String, int>{};
  bool visit(String id) {
    if (state[id] == 1) return true;
    if (state[id] == 2 || g[id] is! Map) return false;
    state[id] = 1;
    final inputs = (g[id] as Map)['inputs'];
    if (inputs is Map) {
      for (final v in inputs.values) {
        if (v is List && v.length == 2 && visit(v.first.toString())) {
          return true;
        }
      }
    }
    state[id] = 2;
    return false;
  }

  return g.keys.any(visit);
}

/// What the app builds from a template for one expression: the template
/// with the reference picture wired into every editing encoder.
Map<String, dynamic> _built(Map<String, dynamic> template, String image,
    {bool strip = true}) {
  final g = jsonDecode(jsonEncode(template)) as Map<String, dynamic>;
  if (strip) stripComfyChainNodes(g);
  applyComfyReferenceImage(g,
      imageName: image, strength: 0.6, width: 512, height: 512);
  return g;
}

void main() {
  group('a chained graph used as the next template', () {
    // The server's last run was a chained expression; "last run" hands
    // that graph back as the template for the next set.
    Map<String, dynamic> lastRun() => chainComfyWorkflows(
          anchor: _graph(prompt: 'neutral', image: 'avatar.png'),
          main: _graph(prompt: 'joy', image: kComfyAnchorImageName),
        )!;

    test('without the clean-up the next chain loops (the server refused it)',
        () {
      final template = lastRun();
      final again = chainComfyWorkflows(
        anchor: _built(template, 'avatar.png', strip: false),
        main: _built(template, kComfyAnchorImageName, strip: false),
      );
      expect(again == null || _hasLoop(again), isTrue);
    });

    test('with the clean-up it chains as from a fresh template', () {
      final template = lastRun();
      final main = _built(template, kComfyAnchorImageName);
      expect(main.keys.where((k) => k.startsWith(kComfyChainPrefix)), isEmpty);
      final again = chainComfyWorkflows(
        anchor: _built(template, 'avatar.png'),
        main: main,
      )!;
      expect(_hasLoop(again), isFalse);
      // One anchor part, and the expression reads its picture.
      final encoders = again.entries
          .where((e) => (e.value as Map)['class_type'] ==
              'TextEncodeQwenImage21')
          .toList();
      expect(encoders, hasLength(2));
      final mainEncoder = again['3'] as Map;
      final link = (mainEncoder['inputs'] as Map)['images.image_1'] as List;
      expect(link.first.toString(), startsWith(kComfyChainPrefix));
      expect(
          again.values.where((n) =>
              (n as Map)['class_type'] == 'LoadImage' &&
              (n['inputs'] as Map)['image'] == kComfyAnchorImageName),
          isEmpty);
    });

    test('a graph with nothing chained is left alone', () {
      final g = _graph(prompt: 'p', image: 'a.png');
      final before = jsonEncode(g);
      stripComfyChainNodes(g);
      expect(jsonEncode(g), before);
    });
  });

  test('the anchor\'s picture feeds the main graph, loaders are shared', () {
    final anchor = _graph(prompt: 'neutral', image: 'avatar.png');
    final main = _graph(prompt: 'joy', image: kComfyAnchorImageName);
    final merged = chainComfyWorkflows(anchor: anchor, main: main)!;

    // Loaders are the same in both, so there is one of each.
    expect(merged.keys.where((k) => merged[k]['class_type'] == 'UnetLoaderGGUF'),
        ['1']);
    expect(merged.containsKey('anchor_1'), isFalse);
    expect(merged.containsKey('anchor_2'), isFalse);
    // The anchor's own chain is added under new ids, wired to itself and
    // to the shared loaders, with its own picture.
    expect(merged['anchor_3']['inputs']['prompt'], 'neutral');
    expect(merged['anchor_3']['inputs']['images.image_1'], ['anchor_load', 0]);
    expect(merged['anchor_3']['inputs']['vae'], ['2', 0]);
    expect(merged['anchor_load']['inputs']['image'], 'avatar.png');
    expect(merged['anchor_4']['inputs']['positive'], ['anchor_3', 0]);
    expect(merged['anchor_4']['inputs']['model'], ['1', 0]);
    expect(merged['anchor_5']['inputs']['samples'], ['anchor_4', 0]);
    // It is not saved a second time.
    expect(merged.containsKey('anchor_6'), isFalse);
    expect(
        merged.values.where((n) => n['class_type'] == 'SaveImage').length, 1);
    // The main graph reads the anchor's decoded picture, not a file.
    expect(merged['3']['inputs']['prompt'], 'joy');
    expect(merged['3']['inputs']['images.image_1'], ['anchor_5', 0]);
    expect(merged.containsKey('load'), isFalse);
    expect(jsonEncode(merged).contains(kComfyAnchorImageName), isFalse);
    // Every link points at a node that exists.
    for (final n in merged.values) {
      for (final v in (n['inputs'] as Map).values) {
        if (v is List && v.length == 2 && v.first is String) {
          expect(merged.containsKey(v.first), isTrue, reason: '$v');
        }
      }
    }
    // The inputs are left as they were.
    expect(main['load']['inputs']['image'], kComfyAnchorImageName);
    expect(anchor.containsKey('anchor_3'), isFalse);
  });

  test('the anchor part is identical whatever is chained to it', () {
    final anchor = _graph(prompt: 'neutral', image: 'avatar.png');
    Map<String, dynamic> part(String prompt) {
      final merged = chainComfyWorkflows(
          anchor: anchor,
          main: _graph(prompt: prompt, image: kComfyAnchorImageName))!;
      return {
        for (final e in merged.entries)
          if (e.key.startsWith('anchor_')) e.key: e.value,
      };
    }

    // So the server makes it once and reuses it.
    expect(jsonEncode(part('joy')), jsonEncode(part('anger')));
  });

  test('a text-to-image anchor chains too', () {
    final anchor = _graph(prompt: 'neutral', image: 'unused.png')
      ..remove('load');
    (anchor['3']['inputs'] as Map).remove('images.image_1');
    final merged = chainComfyWorkflows(
        anchor: anchor,
        main: _graph(prompt: 'joy', image: kComfyAnchorImageName))!;
    expect(merged['3']['inputs']['images.image_1'], ['anchor_5', 0]);
    expect(merged['anchor_3']['inputs'].containsKey('images.image_1'), isFalse);
  });

  test('nothing to chain: no placeholder, or no picture output', () {
    final anchor = _graph(prompt: 'neutral', image: 'avatar.png');
    expect(
        chainComfyWorkflows(
            anchor: anchor, main: _graph(prompt: 'joy', image: 'file.png')),
        isNull);
    expect(
        chainComfyWorkflows(
            anchor: {...anchor}..remove('6'),
            main: _graph(prompt: 'joy', image: kComfyAnchorImageName)),
        isNull);
    expect(comfyOutputImageLink(anchor), ['5', 0]);
  });

  group('a second reference picture (clothing)', () {
    test('goes to the encoder\'s second input, beside the first', () {
      final g = _graph(prompt: 'p', image: 'old.png');
      final mode = applyComfyReferenceImage(g,
          imageName: 'char.png',
          strength: 0.5,
          width: 384,
          height: 512,
          secondImageName: 'cloth.png');
      expect(mode, ComfyInitImageMode.edit);
      final inputs = (g['3'] as Map)['inputs'] as Map;
      expect((inputs['images.image_1'] as List).first, 'lmmini_init_load');
      expect((inputs['images.image_2'] as List).first, kComfySecondLoadId);
      expect(((g[kComfySecondLoadId] as Map)['inputs'] as Map)['image'],
          'cloth.png');
    });

    test('an encoder that reads one picture gets no second one', () {
      final g = _graph(prompt: 'p', image: 'old.png');
      (g['3'] as Map)['class_type'] = 'TextEncodeQwenImageEdit';
      ((g['3'] as Map)['inputs'] as Map)
        ..remove('images.image_1')
        ..['image'] = ['load', 0];
      applyComfyReferenceImage(g,
          imageName: 'char.png',
          strength: 0.5,
          width: 384,
          height: 512,
          secondImageName: 'cloth.png');
      // The service turns this into SecondImageUnsupported.
      expect(g.containsKey(kComfySecondLoadId), isFalse);
    });

    test('is not carried into the next request by a last-run template', () {
      final g = _graph(prompt: 'p', image: 'old.png');
      applyComfyReferenceImage(g,
          imageName: 'char.png',
          strength: 0.5,
          width: 384,
          height: 512,
          secondImageName: 'cloth.png');
      // That graph comes back as the template for a plain request.
      stripComfyChainNodes(g);
      expect(g.containsKey(kComfySecondLoadId), isFalse);
      expect(((g['3'] as Map)['inputs'] as Map).containsKey('images.image_2'),
          isFalse);
      // The first picture goes as well; a request that has one wires its
      // own in again.
      expect(((g['3'] as Map)['inputs'] as Map).containsKey('images.image_1'),
          isFalse);
    });
  });

  group('a request without a picture, from a last-run template', () {
    test('does not inherit the picture of the request before', () {
      // Last run: an expression made from some persona's picture.
      final g = _graph(prompt: 'p', image: 'x.png');
      applyComfyReferenceImage(g,
          imageName: 'someone_else.png', strength: 0.5, width: 384, height: 512);
      expect(g.containsKey('lmmini_init_load'), isTrue);
      // Used as the template of a request that has no picture.
      stripComfyChainNodes(g);
      expect(g.containsKey('lmmini_init_load'), isFalse);
      expect(((g['3'] as Map)['inputs'] as Map).containsKey('images.image_1'),
          isFalse);
      // The workflow's own nodes are untouched.
      expect(g.keys, containsAll(['1', '2', '3', '4', '5', '6', 'load']));
    });

    test('a picture the user\'s own workflow loads is kept', () {
      final g = _graph(prompt: 'p', image: 'mine.png');
      final before = jsonEncode(g);
      stripComfyChainNodes(g);
      expect(jsonEncode(g), before);
    });

    test('a picture wired into a sampler is kept (the graph needs it)', () {
      final g = _graph(prompt: 'p', image: 'x.png');
      g['lmmini_init_load'] = {
        'class_type': 'LoadImage',
        'inputs': {'image': 'start.png'}
      };
      g['enc'] = {
        'class_type': 'VAEEncode',
        'inputs': {
          'pixels': ['lmmini_init_load', 0],
          'vae': ['2', 0],
        }
      };
      stripComfyChainNodes(g);
      expect(g.containsKey('lmmini_init_load'), isTrue);
    });
  });

  test('a model file only goes into a loader that can read it', () {
    expect(comfyModelFitsLoader('UnetLoaderGGUF', 'Qwen-Turbo-Q6_K.gguf'), isTrue);
    expect(comfyModelFitsLoader('UNETLoader', 'qwen_int8.safetensors'), isTrue);
    // The mix a server with both kinds of file offers: refused by ComfyUI.
    expect(comfyModelFitsLoader('UnetLoaderGGUF', 'qwen_int8.safetensors'),
        isFalse);
    expect(comfyModelFitsLoader('UNETLoader', 'Qwen-Turbo-Q6_K.GGUF'), isFalse);
  });
}
