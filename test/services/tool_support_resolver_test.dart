import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/models/app_settings.dart';
import 'package:lm_mini/models/lm_studio_model.dart';
import 'package:lm_mini/services/tool_support_resolver.dart';

LMStudioModel _model(String id, {bool? tools}) {
  return LMStudioModel(
    id: id,
    object: 'model',
    type: 'llm',
    publisher: 'Ollama',
    arch: '',
    compatibilityType: 'gguf',
    quantization: '',
    state: 'loaded',
    maxContextLength: 4096,
    toolUseCapability: tools,
    capabilities: [
      if (tools == true) 'tool_use',
    ],
  );
}

void main() {
  final resolver = ToolSupportResolver.instance;

  test('Ollama deepseek-coder does not advertise tools', () {
    final settings = AppSettings(
      activeProviderKind: 'ollama',
      selectedModel: 'deepseek-coder:6.7b',
      enableToolUse: true,
    );
    expect(resolver.currentModelSupportsTools(settings), isFalse);
  });

  test('Ollama catalog toolUseCapability overrides the name heuristic', () {
    final settings = AppSettings(
      activeProviderKind: 'ollama',
      selectedModel: 'deepseek-coder:6.7b',
      enableToolUse: true,
    );
    expect(
      resolver.currentModelSupportsTools(
        settings,
        availableModels: [_model('deepseek-coder:6.7b', tools: true)],
      ),
      isTrue,
    );
    expect(
      resolver.currentModelSupportsTools(
        settings,
        availableModels: [_model('deepseek-coder:6.7b', tools: false)],
      ),
      isFalse,
    );
  });

  test('Ollama qwen2.5 is treated as tools-capable without a catalog hit', () {
    final settings = AppSettings(
      activeProviderKind: 'ollama',
      selectedModel: 'qwen2.5:7b',
      enableToolUse: true,
    );
    expect(resolver.currentModelSupportsTools(settings), isTrue);
  });
  test('on-device model keeps its tools when the last server model had none',
      () {
    // Switching from a server to an on-device model leaves the server's
    // model list and selected model behind.
    final settings = AppSettings(
      activeProviderKind: 'onDeviceGguf',
      selectedLocalModelId: 'qwen/qwen3.5-2b/Q4_K_M',
      selectedModel: 'deepseek-coder:6.7b',
      enableToolUse: true,
    );
    final stale = [_model('deepseek-coder:6.7b', tools: false)];
    expect(
      resolver.currentModelSupportsTools(settings, availableModels: stale),
      isTrue,
    );
    expect(
      resolver.canShowProSearch(settings,
          isPremium: true, availableModels: stale),
      isTrue,
    );
  });

  group('shouldNoteToolsUnsupported', () {
    test('a model without tools gets the note', () {
      final settings = AppSettings(
        activeProviderKind: 'ollama',
        selectedModel: 'deepseek-coder:6.7b',
        enableToolUse: true,
      );
      expect(resolver.shouldNoteToolsUnsupported(settings), isTrue);
    });

    test('no note when the model takes tools', () {
      final settings = AppSettings(
        activeProviderKind: 'ollama',
        selectedModel: 'deepseek-coder:6.7b',
        enableToolUse: true,
      );
      expect(
        resolver.shouldNoteToolsUnsupported(
          settings,
          availableModels: [_model('deepseek-coder:6.7b', tools: true)],
        ),
        isFalse,
      );
    });

    test('no note when tools are off or no model is chosen', () {
      expect(
        resolver.shouldNoteToolsUnsupported(AppSettings(
          activeProviderKind: 'ollama',
          selectedModel: 'deepseek-coder:6.7b',
          enableToolUse: false,
        )),
        isFalse,
      );
      expect(
        resolver.shouldNoteToolsUnsupported(AppSettings(
          activeProviderKind: 'onDeviceGguf',
          enableToolUse: true,
        )),
        isFalse,
      );
    });
  });
}
