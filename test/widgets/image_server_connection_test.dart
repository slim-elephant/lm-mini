import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/providers/chat_provider.dart';
import 'package:lm_mini/providers/settings_provider.dart';
import 'package:lm_mini/providers/theme_provider.dart';
import 'package:lm_mini/screens/image_generation_settings_screen.dart';
import 'package:lm_mini/utils/image_server_url.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('failed tests are sorted into plain reasons', () {
    expect(
        classifyImageServerError(
            'Invalid argument(s): No host specified in URI http//1.2.3.4:7860/x'),
        ImageServerProblem.invalidAddress);
    expect(
        classifyImageServerError(
            'Connection refused. Ensure ComfyUI is running with the --listen flag.'),
        ImageServerProblem.unreachable);
    expect(classifyImageServerError('TimeoutException after 0:00:10'),
        ImageServerProblem.unreachable);
    expect(
        classifyImageServerError(
            "SocketException: Failed host lookup: 'studio.local'"),
        ImageServerProblem.unreachable);
    expect(classifyImageServerError('HTTP 404'), ImageServerProblem.other);
    expect(isValidImageServerUrl('http://192.168.1.5:8188'), isTrue);
    expect(isValidImageServerUrl('http://'), isFalse);
    expect(isValidImageServerUrl('ftp://host'), isFalse);
  });

  Future<void> pumpScreen(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(430, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ImageGenerationSettingsScreen(),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 300));
  }

  Finder urlField() => find.widgetWithText(TextField, 'Server URL');

  testWidgets('a mistyped address is repaired, tested, and marked red',
      (tester) async {
    await pumpScreen(tester);
    expect(urlField(), findsOneWidget);
    expect(find.text('Find on network'), findsOneWidget);

    await tester.enterText(urlField(), 'http//192.168.100.107:7860');
    await tester.tap(find.text('Test'));
    // The test harness answers every request with HTTP 400, so the server
    // "answers, but not as an image server".
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(tester.takeException(), isNull);

    // The box now holds the repaired address, and it was saved.
    final field = tester.widget<TextField>(urlField());
    expect(field.controller!.text, 'http://192.168.100.107:7860');
    final settings =
        tester.element(urlField()).read<SettingsProvider>().settings;
    expect(settings.imageGenServerUrl, 'http://192.168.100.107:7860');

    // Red box with a plain message, and no spinner left running.
    expect(field.decoration!.errorText, isNotNull);
    expect(find.textContaining('not as this kind of image server'),
        findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    // Editing the address clears the red state until the next test.
    await tester.enterText(urlField(), 'http://192.168.100.107:8188');
    await tester.pump();
    expect(tester.widget<TextField>(urlField()).decoration!.errorText, isNull);
  });

  testWidgets('an address with no host is refused without a request',
      (tester) async {
    await pumpScreen(tester);
    await tester.enterText(urlField(), 'http://');
    await tester.tap(find.text('Test'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.takeException(), isNull);
    expect(find.textContaining("This address isn't valid"), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('an address saved broken earlier still works when used',
      (tester) async {
    await pumpScreen(tester);
    final sp = tester.element(urlField()).read<SettingsProvider>();
    sp.updateSettings(
        sp.settings.copyWith(imageGenServerUrl: 'http//192.168.100.107:7860/'));
    expect(sp.settings.effectiveImageGenUrl, 'http://192.168.100.107:7860');
  });
}
