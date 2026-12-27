import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/models/app_settings.dart';
import 'package:lm_mini/providers/chat_provider.dart';
import 'package:lm_mini/providers/settings_provider.dart';
import 'package:lm_mini/providers/theme_provider.dart';
import 'package:lm_mini/widgets/message_input.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _note = ValueKey('tools-unsupported-note');

Future<void> _pump(WidgetTester tester, AppSettings settings) async {
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: MessageInput(
              onSendMessage: (_, {imageUrls, fileAttachments}) {},
              messages: const [],
              settings: settings,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('expanded bars say the model does not support tool use',
      (tester) async {
    await _pump(
      tester,
      AppSettings(
        activeProviderKind: 'ollama',
        selectedModel: 'deepseek-coder:6.7b',
        enableToolUse: true,
      ),
    );
    // Collapsed: no note.
    expect(find.byKey(_note), findsNothing);

    await tester.tap(find.byIcon(Icons.expand_less));
    await tester.pump();

    expect(find.byKey(_note), findsOneWidget);
    expect(find.text("This model doesn't support tool use."), findsOneWidget);
  });

  testWidgets('no note for a model that takes tools', (tester) async {
    await _pump(
      tester,
      AppSettings(
        activeProviderKind: 'ollama',
        selectedModel: 'qwen2.5:7b',
        enableToolUse: true,
      ),
    );
    await tester.tap(find.byIcon(Icons.expand_less));
    await tester.pump();
    expect(find.byIcon(Icons.expand_more), findsOneWidget);
    expect(find.byKey(_note), findsNothing);
  });
}
