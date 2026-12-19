import 'dart:convert';

import 'package:fllama/fllama.dart' as fllama;
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/on_device_attachments.dart';

List<Map<String, dynamic>> _sent(List<fllama.Message> messages) {
  final request = fllama.OpenAiRequest(
    modelPath: '/nowhere/model.gguf',
    messages: messages,
    maxTokens: 16,
    contextSize: 2048,
    numGpuLayers: 0,
  );
  final body = jsonDecode(request.toJsonString()) as Map<String, dynamic>;
  return (body['messages'] as List).cast<Map<String, dynamic>>();
}

void main() {
  test('text is kept; an empty turn gets a stand-in', () {
    expect(OnDeviceAttachments.neverEmpty('hello'), 'hello');
    expect(OnDeviceAttachments.neverEmpty('', hadImages: true), '[picture]');
    expect(OnDeviceAttachments.neverEmpty('  \n', hadImages: true),
        '[picture]');
    expect(OnDeviceAttachments.neverEmpty(''), '[no text]');
  });

  test('why it matters: fllama drops the content of an empty message', () {
    // A photo sent without a caption is stored with empty text. As an
    // earlier turn it reaches fllama like this, and loses its `content`
    // key, which llama.cpp refuses ("Expected 'content' or 'tool_calls'").
    final broken = _sent([
      fllama.Message(fllama.Role.user, ''),
      fllama.Message(fllama.Role.assistant, 'A poster.'),
      fllama.Message(fllama.Role.user, 'And this one?'),
    ]);
    expect(broken.first.containsKey('content'), isFalse);

    final fixed = _sent([
      fllama.Message(
        fllama.Role.user,
        OnDeviceAttachments.neverEmpty('', hadImages: true),
      ),
      fllama.Message(fllama.Role.assistant, 'A poster.'),
      fllama.Message(fllama.Role.user, 'And this one?'),
    ]);
    expect(fixed.every((m) => (m['content'] as String).trim().isNotEmpty),
        isTrue);
    expect(fixed.first['content'], '[picture]');
  });
}
