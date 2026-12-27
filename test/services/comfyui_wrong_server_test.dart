import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/services/comfyui_service.dart';

/// Ticket: 'ComfyUI did not return a prompt_id:
/// {"error":"Unexpected endpoint or method. (POST /prompt)"}'. That reply
/// is LM Studio's: the image address pointed at the chat server.
void main() {
  test('recognises LM Studio answering a ComfyUI request', () {
    expect(
      comfyReplyIsFromLmStudio(
          '{"error":"Unexpected endpoint or method. (POST /prompt)"}'),
      isTrue,
    );
    expect(comfyReplyIsFromLmStudio('{"prompt_id":"abc","number":1}'), isFalse);
    expect(comfyReplyIsFromLmStudio('{"error":{"type":"invalid_prompt"}}'),
        isFalse);
  });
}
