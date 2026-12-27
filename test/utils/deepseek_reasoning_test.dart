import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/deepseek_reasoning.dart';
import 'package:lm_mini_premium/lm_mini_premium.dart';

void main() {
  test('DeepSeek tool-call message carries the step thinking', () {
    expect(
      deepSeekReasoningPassBack(
        providerType: CloudApiType.deepSeek,
        baseUrl: 'https://api.deepseek.com',
        shownReasoning: 'I should search.',
        streamedReasoning: 'I should search.',
      ),
      {'reasoning_content': 'I should search.'},
    );
  });

  test('hidden thinking is still sent back', () {
    // Thinking off in the app hides it, but DeepSeek may think anyway.
    expect(
      deepSeekReasoningPassBack(
        providerType: CloudApiType.deepSeek,
        baseUrl: 'https://api.deepseek.com',
        shownReasoning: '',
        streamedReasoning: 'Need the page.',
      ),
      {'reasoning_content': 'Need the page.'},
    );
  });

  test('DeepSeek added as an OpenAI-compatible server counts too', () {
    expect(
      deepSeekReasoningPassBack(
        providerType: CloudApiType.openaiCompatible,
        baseUrl: 'https://api.deepseek.com/v1',
        shownReasoning: 'x',
        streamedReasoning: 'x',
      ),
      {'reasoning_content': 'x'},
    );
  });

  test('other providers get no extra field', () {
    for (final type in [
      CloudApiType.openai,
      CloudApiType.openRouter,
      CloudApiType.openaiCompatible,
      null,
    ]) {
      expect(
        deepSeekReasoningPassBack(
          providerType: type,
          baseUrl: 'https://api.openai.com',
          shownReasoning: 'x',
          streamedReasoning: 'x',
        ),
        isEmpty,
      );
    }
    expect(isDeepSeekTarget(null, 'https://notdeepseek.com'), isFalse);
  });
}
