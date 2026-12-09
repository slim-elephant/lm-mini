import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/providers/chat_provider.dart';
import 'package:lm_mini/providers/settings_provider.dart';
import 'package:lm_mini/providers/theme_provider.dart';
import 'package:lm_mini/screens/appearance_settings_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final width in [320.0, 430.0]) {
    testWidgets('Persona section reads cleanly at ${width.toInt()} wide',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.physicalSize = Size(width, 3200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final sp = SettingsProvider();
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ChatProvider()),
          ChangeNotifierProvider.value(value: sp),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AppearanceSettingsScreen(),
        ),
      ));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);

      // Its own heading, above the first character setting.
      final heading = find.text('Persona');
      expect(heading, findsOneWidget);
      final first = find.text('Character expressions');
      expect(tester.getTopLeft(heading).dy,
          lessThan(tester.getTopLeft(first).dy));

      // A picker is only as wide as the word it shows, however long the
      // other choices are, so the title beside it keeps its room.
      final pickers = find.byWidgetPredicate((w) => w is PopupMenuButton<String>);
      expect(pickers, findsWidgets);
      for (final picker in pickers.evaluate()) {
        expect(picker.size!.width, lessThan(170));
      }

      // The row shows a short word; the menu spells the choice out.
      expect(find.text('Ask first'), findsOneWidget);
      await tester.tap(find.text('Ask first'));
      await tester.pumpAndSettle();
      expect(find.text('Ask before new ones'), findsOneWidget);
      await tester.tap(find.text('Create new ones').last);
      await tester.pumpAndSettle();
      expect(sp.settings.outfitFromStory, 'auto');
      expect(find.text('Automatic'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
