import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lm_mini/models/app_settings.dart';
import 'package:lm_mini/services/ollama_service.dart';

const _model = 'dolphinlabs/llama3.2-3b-uncensored:latest';

void main() {
  setUp(OllamaService.resetThinkingSupportForTest);

  /// Ollama that refuses `think` like a model without thinking does.
  http.Client fakeOllama(List<Map<String, dynamic>> bodies) {
    return MockClient.streaming((request, bodyStream) async {
      final body = jsonDecode(await bodyStream.bytesToString())
          as Map<String, dynamic>;
      bodies.add(body);
      if (body['think'] == true) {
        return http.StreamedResponse(
          Stream.value(utf8.encode(jsonEncode(
              {'error': '"$_model" does not support thinking'}))),
          400,
        );
      }
      final lines = [
        jsonEncode({
          'message': {'role': 'assistant', 'content': 'Hello'},
          'done': false,
        }),
        jsonEncode({'message': {'content': ''}, 'done': true}),
      ].join('\n');
      return http.StreamedResponse(Stream.value(utf8.encode('$lines\n')), 200);
    });
  }

  Future<List<Map<String, dynamic>>> send(
    List<Map<String, dynamic>> bodies, {
    List<Map<String, dynamic>>? tools,
  }) {
    return OllamaService.instance
        .streamChat(
          baseUrl: 'http://127.0.0.1:11434',
          messages: [
            {'role': 'user', 'content': 'hi'},
          ],
          settings: AppSettings(selectedModel: _model, reasoning: 'on'),
          tools: tools,
          clientFactory: () => fakeOllama(bodies),
        )
        .toList();
  }

  test('retries once without think instead of failing the message', () async {
    final bodies = <Map<String, dynamic>>[];
    final events = await send(bodies);

    expect(events.where((e) => e.containsKey('error')), isEmpty);
    expect(events.map((e) => e['content']).whereType<String>().join(), 'Hello');
    expect(bodies, hasLength(2));
    expect(bodies[0]['think'], true);
    expect(bodies[1].containsKey('think'), isFalse);
  });

  test('the retry keeps the tools (tool-loop path)', () async {
    final bodies = <Map<String, dynamic>>[];
    final tools = [
      {
        'type': 'function',
        'function': {'name': 'web_search', 'parameters': {}},
      },
    ];
    final events = await send(bodies, tools: tools);

    expect(events.where((e) => e.containsKey('error')), isEmpty);
    expect(bodies[1]['tools'], tools);
    expect(bodies[1].containsKey('think'), isFalse);
  });

  test('later requests to that model do not send think at all', () async {
    final bodies = <Map<String, dynamic>>[];
    await send(bodies);
    bodies.clear();
    final events = await send(bodies);

    expect(events.where((e) => e.containsKey('error')), isEmpty);
    expect(bodies, hasLength(1));
    expect(bodies.single.containsKey('think'), isFalse);
  });
}
