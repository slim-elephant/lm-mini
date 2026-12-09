import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image/image.dart' as img;
import 'package:lm_mini/models/app_settings.dart';
import 'package:lm_mini/services/cloud_image_service.dart';
import 'package:lm_mini/services/image_generation_facade.dart';
import 'package:lm_mini/services/image_generation_service.dart';
import 'package:lm_mini_premium/lm_mini_premium.dart';
import 'package:shared_preferences/shared_preferences.dart';

// The first bytes of a PNG and of a JPEG, enough to tell them apart.
final _png = Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 1, 2, 3, 4]);
final _jpeg = Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0, 1, 2, 3, 4]);
final _answer = Uint8List.fromList([9, 8, 7, 6, 5]);

Txt2ImgParams _params({Uint8List? init, int w = 768, int h = 1024}) =>
    Txt2ImgParams(
      prompt: 'a knight, plain white background',
      width: w,
      height: h,
      seed: 42,
      initImage: init,
      editPrompt: init == null ? null : 'Change the expression to joy.',
    );

CloudApiProvider _provider(CloudApiType type, {String key = 'sk-test'}) =>
    CloudApiProvider(id: 'p-${type.name}', name: type.name, type: type, apiKey: key);

void main() {
  tearDown(() => CloudImageService.instance.debugClient = http.Client());

  test('only OpenAI, Gemini and OpenRouter make pictures', () {
    for (final t in CloudApiType.values) {
      final can = t == CloudApiType.openai ||
          t == CloudApiType.gemini ||
          t == CloudApiType.openRouter;
      expect(CloudImageService.supports(t), can, reason: t.name);
      expect(CloudImageService.defaultModel(t).isNotEmpty, can, reason: t.name);
    }
  });

  test('sizes map to what each provider accepts', () {
    expect(CloudImageService.openAiSize(512, 512), '1024x1024');
    expect(CloudImageService.openAiSize(768, 1024), '1024x1536');
    expect(CloudImageService.openAiSize(1024, 768), '1536x1024');
    expect(CloudImageService.aspectRatio(512, 512), '1:1');
    expect(CloudImageService.aspectRatio(768, 1024), '3:4');
    expect(CloudImageService.aspectRatio(512, 688), '3:4');
    expect(CloudImageService.aspectRatio(768, 1152), '2:3');
    expect(CloudImageService.aspectRatio(1920, 1080), '16:9');
  });

  test('OpenAI: a reference makes an edit, none makes a generation', () {
    final plain = CloudImageService.openAiRequest('gpt-image-2', _params());
    expect(plain.path, '/v1/images/generations');
    expect(plain.body['prompt'], 'a knight, plain white background');
    expect(plain.body.containsKey('images'), isFalse);

    final edit =
        CloudImageService.openAiRequest('gpt-image-2', _params(init: _png));
    expect(edit.path, '/v1/images/edits');
    expect(edit.body['model'], 'gpt-image-2');
    expect(edit.body['prompt'], 'Change the expression to joy.');
    expect(edit.body['size'], '1024x1536');
    final url = (edit.body['images'] as List).single['image_url'] as String;
    expect(url, 'data:image/png;base64,${base64Encode(_png)}');
  });

  test('Gemini: the picture rides inline and an image is asked back', () {
    final r = CloudImageService.geminiRequest(
        'gemini-3.1-flash-lite-image', _params(init: _jpeg));
    expect(r.path, '/v1beta/models/gemini-3.1-flash-lite-image:generateContent');
    final parts = (r.body['contents'] as List).single['parts'] as List;
    expect(parts.first['text'], 'Change the expression to joy.');
    expect(parts.last['inline_data'],
        {'mime_type': 'image/jpeg', 'data': base64Encode(_jpeg)});
    final config = r.body['generationConfig'] as Map;
    expect(config['responseModalities'], ['IMAGE']);
    expect(config['imageConfig'], {'aspectRatio': '3:4'});

    final plain = CloudImageService.geminiRequest('m', _params());
    expect(((plain.body['contents'] as List).single['parts'] as List).length, 1);
  });

  test('OpenRouter: the picture goes in input_references', () {
    final r = CloudImageService.openRouterRequest('x/y', _params(init: _png));
    expect(r.path, '/v1/images');
    expect(r.body['aspect_ratio'], '3:4');
    expect(r.body['seed'], 42);
    final ref = (r.body['input_references'] as List).single as Map;
    expect(ref['type'], 'image_url');
    expect((ref['image_url'] as Map)['url'], startsWith('data:image/png;base64,'));
    expect(
        CloudImageService.openRouterRequest('x/y', _params())
            .body
            .containsKey('input_references'),
        isFalse);
  });

  test('answers are read, thinking parts and junk are skipped', () {
    expect(
        CloudImageService.imageFromDataList({
          'data': [
            {'b64_json': base64Encode(_answer)}
          ]
        }),
        _answer);
    expect(CloudImageService.imageFromDataList({'data': []}), isNull);
    expect(CloudImageService.imageFromDataList('nope'), isNull);
    expect(
        CloudImageService.imageFromGemini({
          'candidates': [
            {
              'content': {
                'parts': [
                  {'text': 'Here you go'},
                  {
                    'thought': true,
                    'inlineData': {'data': base64Encode(_png)}
                  },
                  {
                    'inlineData': {
                      'mimeType': 'image/png',
                      'data': base64Encode(_answer)
                    }
                  },
                ]
              }
            }
          ]
        }),
        _answer);
    expect(
        CloudImageService.imageFromGemini({
          'candidates': [
            {'finishReason': 'SAFETY'}
          ]
        }),
        isNull);
  });

  test('a missing picture is explained in the provider\'s words', () {
    expect(
        CloudImageService.noImageReason({
          'promptFeedback': {'blockReason': 'PROHIBITED_CONTENT'}
        }),
        'Blocked: prohibited content');
    expect(
        CloudImageService.noImageReason({
          'candidates': [
            {
              'finishReason': 'IMAGE_SAFETY',
              'content': {
                'parts': [
                  {'thought': true, 'text': 'hidden reasoning'},
                  {'text': 'I can\'t edit photos of real people.'}
                ]
              }
            }
          ]
        }),
        'Stopped: image safety I can\'t edit photos of real people.');
    expect(
        CloudImageService.noImageReason({
          'error': {'message': 'Provider returned no content'}
        }),
        'Provider returned no content');
    expect(
        CloudImageService.noImageReason({
          'candidates': [
            {'finishReason': 'STOP'}
          ]
        }),
        isNull);
    expect(CloudImageService.noImageReason({'data': []}), isNull);
  });

  test('a blocked request reports why', () async {
    CloudImageService.instance.debugClient = MockClient((_) async =>
        http.Response(
            '{"candidates":[{"finishReason":"SAFETY","finishMessage":"The image violated the policy."}]}',
            200));
    await expectLater(
      CloudImageService.instance.generate(
          provider: _provider(CloudApiType.gemini),
          model: 'm',
          params: _params()),
      throwsA(predicate((e) =>
          e.toString().contains('did not make the image') &&
          e.toString().contains('The image violated the policy.') &&
          e.toString().contains('Stopped: safety'))),
    );
  });

  test('errors keep the provider\'s own reason', () {
    expect(
        CloudImageService.errorText(
            401, '{"error":{"message":"Incorrect API key provided"}}'),
        'HTTP 401: Incorrect API key provided');
    expect(CloudImageService.errorText(500, '<html>oops</html>'),
        'HTTP 500: <html>oops</html>');
    expect(CloudImageService.errorText(502, ''), 'HTTP 502');
  });

  test('OpenRouter models: the ones that take a picture come first', () {
    expect(
        CloudImageService.openRouterModelIds({
          'data': [
            {
              'id': 'a/text-only',
              'architecture': {
                'input_modalities': ['text']
              }
            },
            {
              'id': 'b/editor',
              'architecture': {
                'input_modalities': ['text', 'image']
              }
            },
            {'name': 'no id'},
          ]
        }),
        ['b/editor', 'a/text-only']);
  });

  group('generate', () {
    test('Gemini sends its key header and returns the picture', () async {
      late http.Request seen;
      CloudImageService.instance.debugClient = MockClient((req) async {
        seen = req;
        return http.Response(
            jsonEncode({
              'candidates': [
                {
                  'content': {
                    'parts': [
                      {
                        'inlineData': {'data': base64Encode(_answer)}
                      }
                    ]
                  }
                }
              ]
            }),
            200);
      });
      final out = await CloudImageService.instance.generate(
        provider: _provider(CloudApiType.gemini),
        model: 'gemini-3.1-flash-lite-image',
        params: _params(init: _png),
      );
      expect(out.bytes, _answer);
      expect(out.usedInitImage, isTrue);
      expect(seen.url.toString(),
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-3.1-flash-lite-image:generateContent');
      expect(seen.headers['x-goog-api-key'], 'sk-test');
      expect(seen.headers.containsKey('Authorization'), isFalse);
    });

    test('OpenAI falls back to a file upload when JSON is refused', () async {
      final seen = <http.BaseRequest>[];
      CloudImageService.instance.debugClient = MockClient.streaming((req, body) async {
        seen.add(req);
        await body.drain<void>();
        final json = seen.length == 1;
        return http.StreamedResponse(
          Stream.value(utf8.encode(json
              ? '{"error":{"message":"Unsupported content type"}}'
              : jsonEncode({
                  'data': [
                    {'b64_json': base64Encode(_answer)}
                  ]
                }))),
          json ? 415 : 200,
        );
      });
      final out = await CloudImageService.instance.generate(
        provider: _provider(CloudApiType.openai),
        model: 'gpt-image-2',
        params: _params(init: _png),
      );
      expect(out.bytes, _answer);
      expect(seen.length, 2);
      expect(seen.first.headers['Content-Type'], startsWith('application/json'));
      expect(seen.last.headers['content-type'] ?? seen.last.headers['Content-Type'],
          startsWith('multipart/form-data'));
      expect(seen.last.url.path, '/v1/images/edits');
      expect(seen.last.headers['Authorization'], 'Bearer sk-test');
    });

    test('a refusal surfaces the provider\'s message', () async {
      CloudImageService.instance.debugClient = MockClient((_) async =>
          http.Response('{"error":{"message":"Billing hard limit reached"}}', 400));
      await expectLater(
        CloudImageService.instance.generate(
          provider: _provider(CloudApiType.openRouter),
          model: 'x/y',
          params: _params(),
        ),
        throwsA(predicate(
            (e) => e.toString().contains('Billing hard limit reached'))),
      );
    });

    test('an answer with no picture and a missing key are errors', () async {
      CloudImageService.instance.debugClient =
          MockClient((_) async => http.Response('{"data":[]}', 200));
      await expectLater(
        CloudImageService.instance.generate(
            provider: _provider(CloudApiType.openai),
            model: 'm',
            params: _params()),
        throwsA(predicate((e) => e.toString().contains('without an image'))),
      );
      await expectLater(
        CloudImageService.instance.generate(
            provider: _provider(CloudApiType.openai, key: ' '),
            model: 'm',
            params: _params()),
        throwsA(predicate((e) => e.toString().contains('no API key'))),
      );
    });
  });

  group('settings', () {
    test('cloud is ready once a provider is chosen, and survives a save', () {
      final off = AppSettings(imageGenEnabled: true, imageGenProvider: 'cloud');
      expect(off.isImageGenReady, isFalse);
      final on = off.copyWith(
          imageGenCloudProviderId: 'p-openai', imageGenCloudModel: 'gpt-image-2');
      expect(on.isImageGenReady, isTrue);
      final back = AppSettings.fromJson(on.toJson());
      expect(back.imageGenCloudProviderId, 'p-openai');
      expect(back.imageGenCloudModel, 'gpt-image-2');
      // Settings saved before this existed.
      final old = AppSettings.fromJson(
          on.toJson()..remove('imageGenCloudProviderId')..remove('imageGenCloudModel'));
      expect(old.imageGenCloudProviderId, '');
      expect(old.imageGenCloudModel, '');
    });

    test('the facade routes to the chosen provider and model', () async {
      SharedPreferences.setMockInitialValues({});
      await CloudApiService().load(force: true);
      await CloudApiService().saveProvider(_provider(CloudApiType.openRouter));
      await CloudApiService().saveProvider(_provider(CloudApiType.mistral));
      addTearDown(() async {
        await CloudApiService().removeProvider('p-openRouter');
        await CloudApiService().removeProvider('p-mistral');
      });

      final base = AppSettings(imageGenEnabled: true, imageGenProvider: 'cloud');
      // A provider that can't make pictures, or one that is gone, is not used.
      expect(
          cloudImageProviderFor(base.copyWith(imageGenCloudProviderId: 'p-mistral')),
          isNull);
      expect(cloudImageProviderFor(base.copyWith(imageGenCloudProviderId: 'gone')),
          isNull);
      expect(await testBackendConnection(base), contains('No cloud provider'));

      final s = base.copyWith(imageGenCloudProviderId: 'p-openRouter');
      expect(imageGenBackendLabel(s), 'openRouter');
      late http.Request seen;
      CloudImageService.instance.debugClient = MockClient((req) async {
        seen = req;
        return http.Response(
            jsonEncode({
              'data': [
                {'b64_json': base64Encode(_answer)}
              ]
            }),
            200);
      });
      final out = await generateImageForSettings(settings: s, params: _params());
      expect(out.bytes, _answer);
      expect(seen.url.toString(), 'https://openrouter.ai/api/v1/images');
      expect(jsonDecode(seen.body)['model'],
          CloudImageService.defaultModel(CloudApiType.openRouter));

      // A large reference is scaled down before it leaves the app.
      final big = Uint8List.fromList(
          img.encodeJpg(img.Image(width: 3000, height: 4000)));
      await generateImageForSettings(settings: s, params: _params(init: big));
      final sent = ((jsonDecode(seen.body)['input_references'] as List).single
          as Map)['image_url']['url'] as String;
      final decoded = img.decodeImage(base64Decode(sent.split(',').last))!;
      expect(decoded.height, 1536);

      await generateImageForSettings(
          settings: s.copyWith(imageGenCloudModel: 'black-forest/flux'),
          params: _params());
      expect(jsonDecode(seen.body)['model'], 'black-forest/flux');
    });
  });
}
