import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/services/comfyui_service.dart';
import 'package:lm_mini/services/image_generation_service.dart';
import 'package:lm_mini/utils/comfyui_init_image.dart';

Map<String, dynamic> _graph(String template) => jsonDecode(template
    .replaceAll('%PROMPT%', 'p')
    .replaceAll('%NEGATIVE%', 'n')
    .replaceAll('%SEED%', '1')
    .replaceAll('%STEPS%', '20')
    .replaceAll('%CFG%', '7')
    .replaceAll('%WIDTH%', '512')
    .replaceAll('%HEIGHT%', '768')
    .replaceAll('%BATCH%', '1')
    .replaceAll('%SAMPLER%', 'euler')
    .replaceAll('%SCHEDULER%', 'normal')
    .replaceAll('%CHECKPOINT%', 'model.safetensors')) as Map<String, dynamic>;

void main() {
  test('built-in SD graph starts from the picture with its own VAE', () {
    final g = _graph(kDefaultComfyUiWorkflow);
    final ok = applyComfyInitImage(g,
        imageName: 'ref.png', strength: 0.5, width: 640, height: 640);
    expect(ok, isTrue);
    final sampler = g['3']['inputs'] as Map;
    expect(sampler['latent_image'], ['lmmini_init_encode', 0]);
    expect(sampler['denoise'], 0.5);
    expect(g['lmmini_init_load']['inputs']['image'], 'ref.png');
    // Scaled to the graph's own latent size, not the fallback.
    expect(g['lmmini_init_scale']['inputs']['width'], 512);
    expect(g['lmmini_init_scale']['inputs']['height'], 768);
    // Encoded with the VAE the graph decodes with (checkpoint output 2).
    expect(g['lmmini_init_encode']['inputs']['vae'], ['4', 2]);
    // The rest of the graph is untouched.
    expect(g['6']['inputs']['text'], 'p');
    expect(g['9']['class_type'], 'SaveImage');
  });

  test('built-in Z-Image graph uses its separate VAE loader', () {
    final g = _graph(kZImageTurboComfyUiWorkflow);
    expect(
        applyComfyInitImage(g,
            imageName: 'ref.png', strength: 0.6, width: 1, height: 1),
        isTrue);
    expect(g['70']['inputs']['latent_image'], ['lmmini_init_encode', 0]);
    expect(g['70']['inputs']['denoise'], 0.6);
    expect(g['lmmini_init_encode']['inputs']['vae'], ['63', 0]);
  });

  test('a graph it cannot rewire is left exactly as it was', () {
    // No empty latent feeding the sampler (already image-to-image).
    final g = _graph(kDefaultComfyUiWorkflow);
    g['5'] = {
      'class_type': 'VAEEncode',
      'inputs': {
        'pixels': ['99', 0],
        'vae': ['4', 2]
      }
    };
    final before = jsonEncode(g);
    expect(
        applyComfyInitImage(g,
            imageName: 'ref.png', strength: 0.5, width: 1, height: 1),
        isFalse);
    expect(jsonEncode(g), before);

    // No VAE decode to borrow a VAE from.
    final noVae = _graph(kDefaultComfyUiWorkflow)..remove('8');
    final beforeNoVae = jsonEncode(noVae);
    expect(
        applyComfyInitImage(noVae,
            imageName: 'ref.png', strength: 0.5, width: 1, height: 1),
        isFalse);
    expect(jsonEncode(noVae), beforeNoVae);
  });

  test('KSamplerAdvanced skips early steps instead of denoise', () {
    final g = _graph(kDefaultComfyUiWorkflow);
    g['3']['class_type'] = 'KSamplerAdvanced';
    (g['3']['inputs'] as Map).remove('denoise');
    expect(
        applyComfyInitImage(g,
            imageName: 'ref.png', strength: 0.5, width: 1, height: 1),
        isTrue);
    expect(g['3']['inputs']['start_at_step'], 10);
    expect((g['3']['inputs'] as Map).containsKey('denoise'), isFalse);
  });

  test('A1111 image-to-image body carries the picture, not hires-fix', () {
    final params = Txt2ImgParams(
      prompt: 'a',
      enableHr: true,
      initImage: Uint8List.fromList([1, 2, 3]),
      initImageStrength: 0.5,
    );
    final body = params.toImg2ImgJson();
    expect(body['init_images'], [base64Encode([1, 2, 3])]);
    expect(body['denoising_strength'], 0.5);
    expect(body.containsKey('enable_hr'), isFalse);
    expect(body['prompt'], 'a');
    // Plain text-to-image is unchanged.
    expect(const Txt2ImgParams(prompt: 'a').toJson().containsKey('init_images'),
        isFalse);
    expect(const Txt2ImgParams(prompt: 'a').toJson()['denoising_strength'], 0.7);
  });

  group('editing models', () {
    // The shape of a Qwen-Image 2.1 graph: custom sampler, one text encoder
    // that also takes reference pictures.
    Map<String, dynamic> qwen() => {
          '3': {
            'class_type': 'CLIPLoader',
            'inputs': {'clip_name': 'c.safetensors', 'type': 'qwen_image'}
          },
          '4': {
            'class_type': 'VAELoader',
            'inputs': {'vae_name': 'v.safetensors'}
          },
          '5': {
            'class_type': 'TextEncodeQwenImage21',
            'inputs': {
              'clip': ['3', 0],
              'prompt': 'p',
              'negative_prompt': '',
              'resolution': 1024
            }
          },
          '6': {
            'class_type': 'EmptyLatentImage',
            'inputs': {'width': 768, 'height': 1152, 'batch_size': 1}
          },
          '7': {
            'class_type': 'CFGGuider',
            'inputs': {
              'model': ['1', 0],
              'positive': ['5', 0],
              'negative': ['5', 1],
              'cfg': 1
            }
          },
          '11': {
            'class_type': 'SamplerCustomAdvanced',
            'inputs': {
              'guider': ['7', 0],
              'latent_image': ['6', 0]
            }
          },
          '12': {
            'class_type': 'VAEDecode',
            'inputs': {
              'samples': ['11', 0],
              'vae': ['4', 0]
            }
          },
        };

    test('the picture goes to the text encoder, with the graph\'s VAE', () {
      final g = qwen();
      final mode = applyComfyReferenceImage(g,
          imageName: 'ref.png', strength: 0.5, width: 1, height: 1);
      expect(mode, ComfyInitImageMode.edit);
      expect(g['5']['inputs']['images.image_1'], ['lmmini_init_load', 0]);
      expect(g['5']['inputs']['vae'], ['4', 0]);
      expect(g['lmmini_init_load']['inputs']['image'], 'ref.png');
      // The sampler still starts from an empty latent: this is an edit, not
      // image-to-image.
      expect(g['11']['inputs']['latent_image'], ['6', 0]);
      expect(g.containsKey('lmmini_init_encode'), isFalse);
    });

    test('a smaller reference size is written only when asked', () {
      final g = qwen();
      applyComfyReferenceImage(g,
          imageName: 'ref.png', strength: 0.5, width: 1, height: 1);
      expect(g['5']['inputs']['resolution'], 1024);
      final small = qwen();
      applyComfyReferenceImage(small,
          imageName: 'ref.png',
          strength: 0.5,
          width: 1,
          height: 1,
          referenceResolution: 768);
      expect(small['5']['inputs']['resolution'], 768);
    });

    test('a picture already wired in the workflow is replaced', () {
      // A graph from the server's last run still loads that run's picture.
      final g = qwen();
      g['99'] = {
        'class_type': 'LoadImage',
        'inputs': {'image': 'someone_else.png'}
      };
      g['5']['inputs']['images.image_1'] = ['99', 0];
      expect(
          applyComfyReferenceImage(g,
              imageName: 'this_persona.png',
              strength: 0.5,
              width: 1,
              height: 1),
          ComfyInitImageMode.edit);
      expect(g['5']['inputs']['images.image_1'], ['lmmini_init_load', 0]);
      expect(g['lmmini_init_load']['inputs']['image'], 'this_persona.png');
    });

    test('plain graphs still get image-to-image', () {
      final g = _graph(kDefaultComfyUiWorkflow);
      expect(
          applyComfyReferenceImage(g,
              imageName: 'ref.png', strength: 0.5, width: 1, height: 1),
          ComfyInitImageMode.imageToImage);
      expect(comfyWorkflowTextHasEditEncoder(kDefaultComfyUiWorkflow), isFalse);
      expect(comfyWorkflowTextHasEditEncoder(jsonEncode(qwen())), isTrue);
    });

    test('an edit request swaps in the instruction prompt only', () {
      const p = Txt2ImgParams(
          prompt: 'pink hair, smile', editPrompt: 'Keep her, change the face',
          steps: 9, width: 640, seed: 7);
      final e = p.asEditRequest();
      expect(e.prompt, 'Keep her, change the face');
      expect([e.steps, e.width, e.seed], [9, 640, 7]);
      expect(const Txt2ImgParams(prompt: 'a').asEditRequest().prompt, 'a');
    });
  });
}
