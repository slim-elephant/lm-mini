import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/models/lm_studio_model.dart';
import 'package:lm_mini/providers/settings_provider.dart';
import 'package:lm_mini/widgets/select_model_sheet.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _NoModels extends SettingsProvider {
  int loads = 0;

  @override
  List<LMStudioModel> get availableModels => const [];

  @override
  List<LMStudioModel> get chatAvailableModels => const [];

  @override
  Future<void> loadAvailableModels({bool silent = false}) async => loads++;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<_NoModels> open(WidgetTester tester, void Function(bool) done) async {
    // Mac window size: the picker is a centred dialog here.
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final sp = _NoModels();
    await tester.pumpWidget(ChangeNotifierProvider<SettingsProvider>.value(
      value: sp,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => done(await showSelectModelSheet(context)),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));
    return sp;
  }

  testWidgets('empty picker can be closed', (tester) async {
    bool? result;
    await open(tester, (r) => result = r);
    expect(find.byTooltip('Close'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(result, isFalse);
    expect(find.byTooltip('Close'), findsNothing);
  });

  testWidgets('empty picker offers settings and a retry', (tester) async {
    final sp = await open(tester, (_) {});
    expect(find.text('Open Settings'), findsOneWidget);
    final before = sp.loads;
    await tester.tap(find.text('Try Again'));
    await tester.pump();
    expect(sp.loads, before + 1);
  });
}
