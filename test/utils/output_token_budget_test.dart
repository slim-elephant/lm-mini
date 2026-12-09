import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/output_token_budget.dart';

void main() {
  group('OutputTokenBudget', () {
    test('loaded context wins over the setting', () {
      // The case from the report: 104K setting, LM Studio loaded at 8K.
      final ctx = OutputTokenBudget.effectiveContext(
        contextSetting: 106496,
        loadedContext: 8192,
        modelMax: 262144,
      );
      expect(ctx, 8192);
      expect(OutputTokenBudget.exceeds(15028, ctx), isTrue);
    });

    test('uses the setting when nothing is loaded, capped by the model max', () {
      expect(
        OutputTokenBudget.effectiveContext(contextSetting: 106496),
        106496,
      );
      expect(
        OutputTokenBudget.effectiveContext(
            contextSetting: 200000, modelMax: 131072),
        131072,
      );
      expect(
        OutputTokenBudget.exceeds(
            15028, OutputTokenBudget.effectiveContext(contextSetting: 106496)),
        isFalse,
      );
    });

    test('unknown context never warns', () {
      final ctx = OutputTokenBudget.effectiveContext(
        contextSetting: 4096,
        contextSettingApplies: false,
      );
      expect(ctx, 0);
      expect(OutputTokenBudget.exceeds(100000, ctx), isFalse);
    });

    test('equal to the context leaves no room for the prompt', () {
      expect(OutputTokenBudget.exceeds(8192, 8192), isTrue);
      expect(OutputTokenBudget.exceeds(4096, 8192), isFalse);
      expect(OutputTokenBudget.exceeds(0, 8192), isFalse);
    });
  });
}
