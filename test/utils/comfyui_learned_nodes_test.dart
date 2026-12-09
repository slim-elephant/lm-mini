import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/comfyui_catalog.dart';

void main() {
  setUp(debugClearLearnedComfyWidgetOrders);
  tearDown(debugClearLearnedComfyWidgetOrders);

  // What a server's /object_info says about three nodes of a custom-sampler
  // graph that the built-in table doesn't list.
  const randomNoise = {
    'input': {
      'required': {
        'noise_seed': [
          'INT',
          {'default': 0, 'control_after_generate': true}
        ]
      }
    }
  };
  const qwenEncode = {
    'input': {
      'required': {
        'clip': ['CLIP', {}],
        'prompt': [
          'STRING',
          {'multiline': true}
        ],
        'negative_prompt': [
          'STRING',
          {'multiline': true}
        ],
        'resolution': [
          'INT',
          {'default': 1024}
        ],
        'images': ['COMFY_AUTOGROW_V3', {}],
      },
      'optional': {
        'vae': ['VAE', {}]
      }
    }
  };
  const ggufLoader = {
    'input': {
      'required': {
        // Older nodes declare a choice as a plain list.
        'unet_name': [
          ['a.gguf', 'b.gguf']
        ]
      }
    }
  };

  test('widget order comes from the inputs the canvas shows as widgets', () {
    expect(comfyWidgetOrderFromObjectInfo(randomNoise),
        ['noise_seed', 'control_after_generate']);
    // Wires (CLIP, VAE) and grow-on-demand picture slots are not widgets.
    expect(comfyWidgetOrderFromObjectInfo(qwenEncode),
        ['prompt', 'negative_prompt', 'resolution']);
    expect(comfyWidgetOrderFromObjectInfo(ggufLoader), ['unet_name']);
    expect(comfyWidgetOrderFromObjectInfo(const {}), isEmpty);
    // An input forced to be a wire is skipped.
    expect(
        comfyWidgetOrderFromObjectInfo(const {
          'input': {
            'required': {
              'steps': [
                'INT',
                {'forceInput': true}
              ],
              'cfg': ['FLOAT', {}]
            }
          }
        }),
        ['cfg']);
  });

  final canvas = {
    'nodes': [
      {
        'id': 1,
        'type': 'UnetLoaderGGUF',
        'inputs': [],
        'widgets_values': ['b.gguf']
      },
      {
        'id': 5,
        'type': 'TextEncodeQwenImage21',
        'inputs': [
          {'name': 'clip', 'link': 3},
        ],
        'widgets_values': ['a cat', '', 1024]
      },
      {
        'id': 8,
        'type': 'RandomNoise',
        'inputs': [],
        'widgets_values': [42, 'randomize']
      },
      {
        'id': 3,
        'type': 'CLIPLoader',
        'inputs': [],
        'widgets_values': ['c.safetensors', 'qwen_image', 'default']
      },
    ],
    'links': [
      [3, 3, 0, 5, 0, 'CLIP'],
    ],
  };

  test('unknown node types are reported, then convert once learned', () {
    expect(comfyUnknownCanvasNodeTypes(canvas),
        {'UnetLoaderGGUF', 'TextEncodeQwenImage21', 'RandomNoise'});
    // Before learning, their settings are lost in conversion.
    expect(convertComfyUiWorkflowToApi(canvas)!['8']['inputs'], isEmpty);

    registerComfyWidgetOrder(
        'RandomNoise', comfyWidgetOrderFromObjectInfo(randomNoise));
    registerComfyWidgetOrder(
        'TextEncodeQwenImage21', comfyWidgetOrderFromObjectInfo(qwenEncode));
    registerComfyWidgetOrder(
        'UnetLoaderGGUF', comfyWidgetOrderFromObjectInfo(ggufLoader));
    expect(comfyUnknownCanvasNodeTypes(canvas), isEmpty);

    final api = convertComfyUiWorkflowToApi(canvas)!;
    expect(api['1']['inputs'], {'unet_name': 'b.gguf'});
    // The seed's "randomize" slot is skipped, not read as the next input.
    expect(api['8']['inputs'], {'noise_seed': 42});
    expect(api['5']['inputs'], {
      'clip': ['3', 0],
      'prompt': 'a cat',
      'negative_prompt': '',
      'resolution': 1024,
    });
    // Built-in nodes are unaffected.
    expect(api['3']['inputs']['type'], 'qwen_image');
  });

  test('generation controls leave a wired sampler alone', () {
    final graph = <String, dynamic>{
      '9': {
        'class_type': 'KSamplerSelect',
        'inputs': <String, dynamic>{'sampler_name': 'euler'}
      },
      '11': {
        'class_type': 'SamplerCustomAdvanced',
        'inputs': <String, dynamic>{
          'sampler': ['9', 0],
          'sigmas': ['10', 0]
        }
      },
    };
    applyComfyGenerationControls(graph, samplerName: 'dpmpp_2m', steps: 8);
    expect(graph['11']['inputs']['sampler'], ['9', 0]);
    expect(graph['9']['inputs']['sampler_name'], 'dpmpp_2m');
  });
}
