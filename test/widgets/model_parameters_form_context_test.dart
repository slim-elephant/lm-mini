import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/models/app_settings.dart';
import 'package:lm_mini/models/param_preset.dart';
import 'package:lm_mini/widgets/model_parameters_form.dart';

void main() {
  Future<void> pumpForm(
    WidgetTester tester, {
    required int maxTokens,
    required int contextWindow,
    int loaded = 0,
    VoidCallback? onReload,
  }) async {
    final values = ParamPreset.fromSettings(AppSettings())
        .copyWith(maxTokens: maxTokens, contextWindow: contextWindow);
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ModelParametersForm(
          values: values,
          onChanged: (_) {},
          visibility: ModelParametersVisibility.resolve(
            providerKind: 'lmStudio',
            providerType: null,
            isCloudRouted: false,
            modelId: 'qwen/qwen3-vl-4b',
          ),
          modelMaxContextLength: 262144,
          loadedContextLength: loaded,
          onContextLengthCommitted: onReload,
        ),
      ),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('warns when max output does not fit the loaded context',
      (tester) async {
    var reloads = 0;
    await pumpForm(tester,
        maxTokens: 15028,
        contextWindow: 106496,
        loaded: 8192,
        onReload: () => reloads++);
    expect(find.textContaining('More than the 8.0K context'), findsOneWidget);
    expect(find.textContaining('loaded with 8.0K'), findsOneWidget);
    await tester.tap(find.text('Reload'));
    expect(reloads, 1);
  });

  testWidgets('no notes when max output fits and the loaded context matches',
      (tester) async {
    await pumpForm(tester,
        maxTokens: 4096, contextWindow: 8192, loaded: 8192);
    expect(find.textContaining('More than the'), findsNothing);
    expect(find.textContaining('loaded with'), findsNothing);
  });
}
