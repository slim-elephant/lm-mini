import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/providers/chat_provider.dart';
import 'package:lm_mini/providers/settings_provider.dart';
import 'package:lm_mini/providers/theme_provider.dart';
import 'package:lm_mini/screens/image_generation_settings_screen.dart';
import 'package:lm_mini/services/cloud_image_service.dart';
import 'package:lm_mini_premium/lm_mini_premium.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SettingsProvider sp;

  Future<void> pumpScreen(WidgetTester tester,
      {List<CloudApiProvider> providers = const []}) async {
    SharedPreferences.setMockInitialValues({});
    await tester.runAsync(() async {
      await CloudApiService().load(force: true);
      for (final p in List.of(CloudApiService().providers)) {
        await CloudApiService().removeProvider(p.id);
      }
      for (final p in providers) {
        await CloudApiService().saveProvider(p);
      }
    });
    tester.view.physicalSize = const Size(430, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    sp = SettingsProvider();
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider.value(value: sp),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ImageGenerationSettingsScreen(),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 300));
    await sp.updateSettings(
        sp.settings.copyWith(imageGenEnabled: true, imageGenProvider: 'cloud'));
    await tester.pump(const Duration(milliseconds: 300));
  }

  tearDown(() => CloudImageService.instance.debugClient = http.Client());

  testWidgets('with no usable provider it says where to add one',
      (tester) async {
    await pumpScreen(tester, providers: [
      CloudApiProvider(
          id: 'm', name: 'Mistral', type: CloudApiType.mistral, apiKey: 'k'),
    ]);
    expect(find.byKey(const ValueKey('cloudImageNoProviders')), findsOneWidget);
    // No server address is asked for with a cloud provider.
    expect(find.widgetWithText(TextField, 'Server URL'), findsNothing);
    expect(find.text('Find on network'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('picking a provider and a model saves them, and Test reports',
      (tester) async {
    var status = 200;
    CloudImageService.instance.debugClient = MockClient((req) async =>
        http.Response(
            status == 200 ? '{"data":[]}' : '{"error":{"message":"Bad key"}}',
            status));
    await pumpScreen(tester, providers: [
      CloudApiProvider(
          id: 'oa', name: 'My OpenAI', type: CloudApiType.openai, apiKey: 'k'),
      CloudApiProvider(
          id: 'm', name: 'Mistral', type: CloudApiType.mistral, apiKey: 'k'),
    ]);
    expect(find.byKey(const ValueKey('cloudImageModel')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('cloudImageProvider')));
    await tester.pumpAndSettle();
    expect(find.text('Mistral'), findsNothing);
    await tester.tap(find.text('My OpenAI').last);
    await tester.pumpAndSettle();
    expect(sp.settings.imageGenCloudProviderId, 'oa');
    expect(sp.settings.isImageGenReady, isTrue);

    // The known models are offered; one tap fills the field.
    await tester.tap(find.byKey(const ValueKey('cloudImageModelList')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('gpt-image-1-mini').last);
    await tester.pumpAndSettle();
    expect(sp.settings.imageGenCloudModel, 'gpt-image-1-mini');

    await tester.enterText(
        find.byKey(const ValueKey('cloudImageModel')), ' my-model ');
    await tester.pump();
    expect(sp.settings.imageGenCloudModel, 'my-model');

    await tester.tap(find.text('Test'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('Key accepted'), findsOneWidget);

    status = 401;
    await tester.tap(find.text('Test'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('HTTP 401: Bad key'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
