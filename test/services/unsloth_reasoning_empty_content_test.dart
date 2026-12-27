import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/models/app_settings.dart';
import 'package:lm_mini/models/chat_message.dart';
import 'package:lm_mini/services/lm_studio_service.dart';
import 'package:lm_mini/utils/streaming_phase.dart';
import 'package:lm_mini_premium/lm_mini_premium.dart';

/// An Unsloth-style server: every reasoning delta also carries an empty
/// `content` string. The chat status must show one "Thinking" line and one
/// "Writing response" line, not a new pair per token.
void main() {
  late HttpServer server;

  Map<String, dynamic> delta(Map<String, dynamic> d) => {
        'choices': [
          {'index': 0, 'delta': d, 'finish_reason': null}
        ]
      };

  setUp(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) async {
      await utf8.decodeStream(req);
      final res = req.response;
      res.headers.contentType = ContentType('text', 'event-stream');
      final frames = <Map<String, dynamic>>[
        delta({'role': 'assistant', 'content': ''}),
        for (final t in ['The', ' user', ' wants', ' a', ' poem', '.'])
          delta({'reasoning_content': t, 'content': ''}),
        // A bare empty content delta between two reasoning deltas.
        delta({'content': ''}),
        delta({'reasoning_content': ' Done.', 'content': ''}),
        for (final t in ['Roses', ' are', ' red'])
          delta({'content': t, 'reasoning_content': ''}),
      ];
      for (final f in frames) {
        res.write('data: ${jsonEncode(f)}\n\n');
      }
      res.write('data: [DONE]\n\n');
      await res.close();
    });
  });

  tearDown(() => server.close(force: true));

  test('empty content beside reasoning does not stack status lines', () async {
    final events = await LMStudioService()
        .streamChatCompletion(
          baseUrl: 'http://127.0.0.1:${server.port}',
          messages: [
            ChatMessage(
              id: 'u',
              content: 'write a poem',
              role: 'user',
              timestamp: DateTime(2026),
            ),
          ],
          settings: AppSettings(
            selectedModel: 'unsloth/Qwen3-GGUF',
            reasoning: 'medium',
          ),
          cloudProviderType: CloudApiType.unsloth,
        )
        .toList();
    expect(events.any((e) => e.containsKey('error')), isFalse,
        reason: '$events');

    // Replay the events the way ChatProvider's stream loop sets its status.
    final log = <String>[];
    var reasoning = '';
    var content = '';
    for (final e in events) {
      if (e['reasoning'] case final String r) {
        reasoning += r;
        StreamingPhase.record(log, StreamingPhase.thinking);
        continue;
      }
      if (e['content'] case final String c) {
        if (StreamingPhase.isEmptyDeltaWhileThinking(
          c,
          reasoning: reasoning,
          content: content,
        )) {
          continue;
        }
        content += c;
        StreamingPhase.record(log, StreamingPhase.writing);
      }
    }

    expect(reasoning, 'The user wants a poem. Done.');
    expect(content, 'Roses are red');
    // The opening role delta (`content: ""` before any reasoning) still
    // counts as a content delta, as it does for every other provider. Its
    // "Writing response" line is reused when the answer starts, not added
    // a second time.
    expect(log, [
      StreamingPhase.thinking,
      StreamingPhase.writing,
    ]);
    expect(log.where((p) => p == StreamingPhase.thinking).length, 1);
  });

  test('an empty delta is only ignored before the answer starts', () {
    expect(
      StreamingPhase.isEmptyDeltaWhileThinking('',
          reasoning: 'hmm', content: ''),
      isTrue,
    );
    expect(
      StreamingPhase.isEmptyDeltaWhileThinking('',
          reasoning: '', content: ''),
      isFalse,
    );
    expect(
      StreamingPhase.isEmptyDeltaWhileThinking('',
          reasoning: 'hmm', content: 'Hi'),
      isFalse,
    );
    expect(
      StreamingPhase.isEmptyDeltaWhileThinking('\n',
          reasoning: 'hmm', content: ''),
      isFalse,
    );
  });
}
