import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/utils/esperanto_fallback_localizations.dart';

Widget _app(String code) => MaterialApp(
      locale: Locale(code),
      localizationsDelegates: const [
        ...AppLocalizations.localizationsDelegates,
        ...esperantoFallbackDelegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(AppLocalizations.of(context).settingsTitle)),
          // Widgets that need Flutter's own localizations.
          body: const Column(children: [TextField(), BackButton()]),
        ),
      ),
    );

void main() {
  test('Danish and Esperanto are offered', () {
    final codes =
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    expect(codes, containsAll(['da', 'eo']));
  });

  testWidgets('Danish shows its own text', (tester) async {
    await tester.pumpWidget(_app('da'));
    await tester.pumpAndSettle();
    expect(find.text('Indstillinger'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  // Flutter has no Esperanto text for its own widgets; without the
  // fallback, a text field or back button throws here.
  testWidgets('Esperanto shows its own text and Flutter widgets still work',
      (tester) async {
    await tester.pumpWidget(_app('eo'));
    await tester.pumpAndSettle();
    expect(find.text('Agordoj'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
