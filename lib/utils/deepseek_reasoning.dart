import 'package:lm_mini_premium/lm_mini_premium.dart';

/// Whether requests go to DeepSeek: the DeepSeek provider type, or any
/// OpenAI-compatible provider whose URL is a deepseek.com host.
bool isDeepSeekTarget(CloudApiType? providerType, String? baseUrl) {
  if (providerType == CloudApiType.deepSeek) return true;
  final host = Uri.tryParse((baseUrl ?? '').trim())?.host.toLowerCase() ?? '';
  return host == 'deepseek.com' || host.endsWith('.deepseek.com');
}

/// Extra fields for the assistant message that carries `tool_calls` in a
/// tool loop.
///
/// DeepSeek's thinking mode answers "The `reasoning_content` in the thinking
/// mode must be passed back to the API" unless the thinking that led to the
/// tool call is sent back with it. Other providers get nothing extra, and
/// earlier finished turns never carry the field.
///
/// [shownReasoning] is what the chat displays; it is empty when thinking is
/// hidden, so [streamedReasoning] (everything the step streamed) fills in.
Map<String, dynamic> deepSeekReasoningPassBack({
  required CloudApiType? providerType,
  required String? baseUrl,
  required String shownReasoning,
  required String streamedReasoning,
}) {
  if (!isDeepSeekTarget(providerType, baseUrl)) return const {};
  return {
    'reasoning_content':
        shownReasoning.isNotEmpty ? shownReasoning : streamedReasoning,
  };
}
