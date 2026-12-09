import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:lm_mini_premium/lm_mini_premium.dart';

import 'image_generation_service.dart';

/// Image generation and editing through a cloud provider the user has
/// already set up for chat: OpenAI, Google Gemini or OpenRouter.
///
/// Each takes a prompt and, for editing, the reference picture. Written
/// from the providers' documentation (November 2026) and not yet run
/// against a live account; see the notes on each request.
class CloudImageService {
  CloudImageService._();
  static final CloudImageService instance = CloudImageService._();

  http.Client _client = http.Client();

  @visibleForTesting
  set debugClient(http.Client client) => _client = client;

  /// The cloud providers that can make pictures.
  static bool supports(CloudApiType type) =>
      type == CloudApiType.openai ||
      type == CloudApiType.gemini ||
      type == CloudApiType.openRouter;

  /// A sensible model to start with for [type].
  static String defaultModel(CloudApiType type) => switch (type) {
        CloudApiType.openai => 'gpt-image-2.6-sunburst',
        CloudApiType.gemini => 'gemini-3.1-flash-lite-image',
        CloudApiType.openRouter => 'google/gemini-3.1-flash-lite-image',
        _ => '',
      };

  /// Models offered without asking the provider (OpenAI and Gemini have no
  /// list of image models to query; the user can type any other id).
  static List<String> knownModels(CloudApiType type) => switch (type) {
        CloudApiType.openai => const [
            'gpt-image-2.6-sunburst',
            'gpt-image-2.6-flare',
            'gpt-image-2.5-sunburst',
            'gpt-image-2.5-flare',
            'gpt-image-2',
            'gpt-image-1.5',
            'gpt-image-1-mini',
          ],
        CloudApiType.gemini => const [
            'gemini-3.1-flash-lite-image',
            'gemini-nano-banana-2.1',
            'gemini-3.1-flash-image',
            'gemini-3-pro-image',
          ],
        _ => const [],
      };

  // ── Requests (pure, so they can be checked without a network) ─────────

  /// The closest size OpenAI's image models take everywhere.
  @visibleForTesting
  static String openAiSize(int width, int height) {
    if (width == height) return '1024x1024';
    return height > width ? '1024x1536' : '1536x1024';
  }

  /// The closest aspect ratio Gemini and OpenRouter name.
  @visibleForTesting
  static String aspectRatio(int width, int height) {
    const ratios = {
      '1:1': 1.0,
      '2:3': 2 / 3,
      '3:2': 3 / 2,
      '3:4': 3 / 4,
      '4:3': 4 / 3,
      '4:5': 4 / 5,
      '5:4': 5 / 4,
      '9:16': 9 / 16,
      '16:9': 16 / 9,
    };
    final want = width / height;
    var best = '1:1';
    var bestGap = double.infinity;
    for (final e in ratios.entries) {
      final gap = (e.value - want).abs();
      if (gap < bestGap) {
        bestGap = gap;
        best = e.key;
      }
    }
    return best;
  }

  static String _dataUrl(Uint8List bytes) =>
      'data:${_mime(bytes)};base64,${base64Encode(bytes)}';

  static String _mime(Uint8List b) {
    if (b.length > 3 && b[0] == 0xFF && b[1] == 0xD8) return 'image/jpeg';
    if (b.length > 12 && b[8] == 0x57 && b[9] == 0x45) return 'image/webp';
    return 'image/png';
  }

  /// OpenAI: `POST /v1/images/edits` with a reference, else
  /// `/v1/images/generations`. JSON, as the API reference describes; the
  /// guide shows a file upload instead, which [generate] falls back to.
  @visibleForTesting
  static ({String path, Map<String, dynamic> body}) openAiRequest(
    String model,
    Txt2ImgParams params,
  ) {
    final body = <String, dynamic>{
      'model': model,
      'prompt': params.editPrompt ?? params.prompt,
      'size': openAiSize(params.width, params.height),
      'n': 1,
      'output_format': 'png',
    };
    final init = params.initImage;
    if (init == null) {
      body['prompt'] = params.prompt;
      return (path: '/v1/images/generations', body: body);
    }
    final second = params.secondImage;
    body['images'] = [
      {'image_url': _dataUrl(init)},
      if (second != null) {'image_url': _dataUrl(second)},
    ];
    return (path: '/v1/images/edits', body: body);
  }

  /// Gemini: `POST /v1beta/models/{model}:generateContent`, asking for an
  /// image back. The reference picture rides along as inline data.
  @visibleForTesting
  static ({String path, Map<String, dynamic> body}) geminiRequest(
    String model,
    Txt2ImgParams params,
  ) {
    final init = params.initImage;
    return (
      path: '/v1beta/models/$model:generateContent',
      body: {
        'contents': [
          {
            'parts': [
              {
                'text':
                    init == null ? params.prompt : params.editPrompt ?? params.prompt
              },
              if (init != null)
                {
                  'inline_data': {
                    'mime_type': _mime(init),
                    'data': base64Encode(init),
                  },
                },
              if (init != null && params.secondImage != null)
                {
                  'inline_data': {
                    'mime_type': _mime(params.secondImage!),
                    'data': base64Encode(params.secondImage!),
                  },
                },
            ],
          },
        ],
        'generationConfig': {
          'responseModalities': ['IMAGE'],
          'imageConfig': {
            'aspectRatio': aspectRatio(params.width, params.height),
          },
        },
      },
    );
  }

  /// OpenRouter: `POST /v1/images`, with the reference picture in
  /// `input_references`.
  @visibleForTesting
  static ({String path, Map<String, dynamic> body}) openRouterRequest(
    String model,
    Txt2ImgParams params,
  ) {
    final init = params.initImage;
    return (
      path: '/v1/images',
      body: {
        'model': model,
        'prompt': init == null ? params.prompt : params.editPrompt ?? params.prompt,
        'n': 1,
        'aspect_ratio': aspectRatio(params.width, params.height),
        'output_format': 'png',
        if (params.seed >= 0) 'seed': params.seed,
        if (init != null)
          'input_references': [
            {
              'type': 'image_url',
              'image_url': {'url': _dataUrl(init)},
            },
            if (params.secondImage != null)
              {
                'type': 'image_url',
                'image_url': {'url': _dataUrl(params.secondImage!)},
              },
          ],
      },
    );
  }

  /// The picture in an OpenAI or OpenRouter answer: `data[0].b64_json`.
  @visibleForTesting
  static Uint8List? imageFromDataList(Object? json) {
    if (json is! Map) return null;
    final data = json['data'];
    if (data is! List || data.isEmpty || data.first is! Map) return null;
    final b64 = (data.first as Map)['b64_json'];
    return b64 is String && b64.isNotEmpty ? base64Decode(b64) : null;
  }

  /// The picture in a Gemini answer: the first part that carries inline
  /// data and isn't the model's thinking.
  @visibleForTesting
  static Uint8List? imageFromGemini(Object? json) {
    if (json is! Map) return null;
    final candidates = json['candidates'];
    if (candidates is! List) return null;
    for (final c in candidates) {
      final parts = c is Map && c['content'] is Map
          ? (c['content'] as Map)['parts']
          : null;
      if (parts is! List) continue;
      for (final p in parts) {
        if (p is! Map || p['thought'] == true) continue;
        final inline = p['inlineData'] ?? p['inline_data'];
        final data = inline is Map ? inline['data'] : null;
        if (data is String && data.isNotEmpty) return base64Decode(data);
      }
    }
    return null;
  }

  /// Why a provider answered without a picture, in its own words when it
  /// gave any: a safety block, a refusal the model wrote out, or an error
  /// sent with a success status.
  @visibleForTesting
  static String? noImageReason(Object? json) {
    if (json is! Map) return null;
    final error = json['error'];
    final errorMessage = error is Map ? error['message'] : error;
    if (errorMessage is String && errorMessage.trim().isNotEmpty) {
      return errorMessage.trim();
    }
    final reasons = <String>[];
    void add(Object? v) {
      if (v is String && v.trim().isNotEmpty && !reasons.contains(v.trim())) {
        reasons.add(v.trim());
      }
    }

    // Gemini: the prompt was blocked before anything was made.
    final feedback = json['promptFeedback'];
    if (feedback is Map) {
      add(feedback['blockReasonMessage']);
      final block = feedback['blockReason'];
      if (block is String) add('Blocked: ${_readable(block)}');
    }
    final candidates = json['candidates'];
    if (candidates is List) {
      for (final c in candidates) {
        if (c is! Map) continue;
        add(c['finishMessage']);
        final finish = c['finishReason'];
        if (finish is String && finish != 'STOP') {
          add('Stopped: ${_readable(finish)}');
        }
        final parts = c['content'] is Map ? (c['content'] as Map)['parts'] : null;
        if (parts is List) {
          for (final p in parts) {
            if (p is Map && p['thought'] != true) add(p['text']);
          }
        }
      }
    }
    // OpenAI / OpenRouter: a refusal or note beside an empty data list.
    final data = json['data'];
    if (data is List) {
      for (final d in data) {
        if (d is Map) {
          add(d['refusal']);
          add(d['error'] is Map ? (d['error'] as Map)['message'] : d['error']);
        }
      }
    }
    if (reasons.isEmpty) return null;
    final text = reasons.join(' ');
    return text.length > 300 ? '${text.substring(0, 300)}…' : text;
  }

  /// `IMAGE_SAFETY` → `image safety`.
  static String _readable(String code) =>
      code.replaceAll('_', ' ').toLowerCase();

  /// A readable reason from a provider's error answer.
  @visibleForTesting
  static String errorText(int status, String body) {
    try {
      final json = jsonDecode(body);
      final error = json is Map ? json['error'] : null;
      final message = error is Map ? error['message'] : error;
      if (message is String && message.trim().isNotEmpty) {
        return 'HTTP $status: ${message.trim()}';
      }
    } catch (_) {}
    final short = body.length > 200 ? '${body.substring(0, 200)}…' : body;
    return 'HTTP $status${short.trim().isEmpty ? '' : ': ${short.trim()}'}';
  }

  Map<String, String> _headers(CloudApiProvider provider) => {
        'Content-Type': 'application/json',
        if (provider.type == CloudApiType.gemini)
          'x-goog-api-key': provider.apiKey
        else
          'Authorization': 'Bearer ${provider.apiKey}',
        if (provider.customHeadersEnabled) ...?provider.customHeaders,
      };

  // ── Calls ─────────────────────────────────────────────────────────────

  /// Makes one picture with [provider] and [model]. With
  /// [Txt2ImgParams.initImage] the picture is an edit of that reference.
  Future<GeneratedImage> generate({
    required CloudApiProvider provider,
    required String model,
    required Txt2ImgParams params,
    Duration timeout = const Duration(minutes: 5),
  }) async {
    if (!supports(provider.type)) {
      throw Exception('${provider.type.displayName} cannot generate images');
    }
    if (provider.apiKey.trim().isEmpty) {
      throw Exception('${provider.name} has no API key');
    }
    final request = switch (provider.type) {
      CloudApiType.gemini => geminiRequest(model, params),
      CloudApiType.openRouter => openRouterRequest(model, params),
      _ => openAiRequest(model, params),
    };
    final base = provider.effectiveBaseUrl;
    var res = await _client
        .post(Uri.parse('$base${request.path}'),
            headers: _headers(provider), body: jsonEncode(request.body))
        .timeout(timeout);

    // OpenAI's reference documents JSON for edits; its guide shows a file
    // upload. If JSON is refused for its shape, send the upload form.
    if (provider.type == CloudApiType.openai &&
        params.initImage != null &&
        (res.statusCode == 400 || res.statusCode == 415)) {
      final form = http.MultipartRequest('POST', Uri.parse('$base${request.path}'))
        ..headers.addAll({
          'Authorization': 'Bearer ${provider.apiKey}',
          if (provider.customHeadersEnabled) ...?provider.customHeaders,
        })
        ..fields['model'] = model
        ..fields['prompt'] = params.editPrompt ?? params.prompt
        ..fields['size'] = openAiSize(params.width, params.height)
        ..fields['output_format'] = 'png'
        ..files.add(http.MultipartFile.fromBytes('image[]', params.initImage!,
            filename: 'reference.png'));
      if (params.secondImage != null) {
        form.files.add(http.MultipartFile.fromBytes(
            'image[]', params.secondImage!,
            filename: 'reference2.png'));
      }
      final retried = await http.Response.fromStream(
          await _client.send(form).timeout(timeout));
      // Keep the first error when the second attempt fails too: it is the
      // documented form's answer.
      if (retried.statusCode == 200) res = retried;
    }

    if (res.statusCode != 200) {
      throw Exception(errorText(res.statusCode, res.body));
    }
    final json = jsonDecode(utf8.decode(res.bodyBytes));
    final bytes = provider.type == CloudApiType.gemini
        ? imageFromGemini(json)
        : imageFromDataList(json);
    if (bytes == null) {
      final why = noImageReason(json);
      throw Exception(why == null
          ? '${provider.name} answered without an image'
          : '${provider.name} did not make the image: $why');
    }
    return GeneratedImage(
      bytes: bytes,
      info: jsonEncode({
        'provider': 'cloud',
        'cloud_type': provider.type.name,
        'model': model,
        'prompt': params.editPrompt ?? params.prompt,
      }),
      seed: params.seed,
      usedInitImage: params.initImage != null,
    );
  }

  /// Image models a provider offers. OpenRouter is asked; the others
  /// return the list this app knows.
  Future<List<String>> listModels(CloudApiProvider provider) async {
    if (provider.type != CloudApiType.openRouter) {
      return knownModels(provider.type);
    }
    try {
      final res = await _client
          .get(Uri.parse('${provider.effectiveBaseUrl}/v1/images/models'),
              headers: _headers(provider))
          .timeout(const Duration(seconds: 20));
      if (res.statusCode != 200) return const [];
      return openRouterModelIds(jsonDecode(utf8.decode(res.bodyBytes)));
    } catch (e) {
      debugPrint('⚠️ OpenRouter image models: $e');
      return const [];
    }
  }

  /// Model ids from OpenRouter's list, those that accept a picture first
  /// (they can edit), then the rest.
  @visibleForTesting
  static List<String> openRouterModelIds(Object? json) {
    final data = json is Map ? json['data'] : json;
    if (data is! List) return const [];
    final editors = <String>[];
    final others = <String>[];
    for (final m in data) {
      if (m is! Map || m['id'] is! String) continue;
      final arch = m['architecture'];
      final inputs = arch is Map ? arch['input_modalities'] : null;
      (inputs is List && inputs.contains('image') ? editors : others)
          .add(m['id'] as String);
    }
    return [...editors, ...others];
  }

  /// Checks the key works. Returns null when it does, else why not.
  Future<String?> testConnection(CloudApiProvider provider) async {
    if (!supports(provider.type)) {
      return '${provider.type.displayName} cannot generate images';
    }
    if (provider.apiKey.trim().isEmpty) return '${provider.name} has no API key';
    try {
      final path = provider.type == CloudApiType.gemini
          ? '/v1beta/models'
          : '/v1/models';
      final res = await _client
          .get(Uri.parse('${provider.effectiveBaseUrl}$path'),
              headers: _headers(provider))
          .timeout(const Duration(seconds: 15));
      return res.statusCode == 200 ? null : errorText(res.statusCode, res.body);
    } catch (e) {
      return e.toString();
    }
  }
}
