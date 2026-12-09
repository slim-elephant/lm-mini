import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/pro/personas/sprite_generation.dart';
import 'package:lm_mini/pro/personas/sprite_generator.dart';
import 'package:lm_mini/providers/settings_provider.dart';
import 'package:lm_mini/screens/persona_sprites_screen.dart';
import 'package:lm_mini/utils/image_picker_helper.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late Directory dir;
  late String sprite;

  setUpAll(() {
    dir = Directory.systemTemp.createTempSync('sprites_screen_test');
    ImagePickerHelper.debugSetDocsDir(dir.path);
    sprite = '${dir.path}/s.png';
    File(sprite).writeAsBytesSync(
        img.encodePng(img.Image(width: 60, height: 92, numChannels: 4)));
  });
  tearDownAll(() {
    ImagePickerHelper.debugSetDocsDir(null);
    dir.deleteSync(recursive: true);
  });
  tearDown(ProSpriteJobs.resetForTest);

  Future<SettingsProvider> pumpScreen(
    WidgetTester tester, {
    double width = 390,
    bool withOutfit = false,
  }) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = Size(width, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final now = DateTime(2026);
    final sp = SettingsProvider();
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: sp,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const PersonaSpritesScreen(personaId: 'p1'),
      ),
    ));
    sp.addSystemPrompt(SystemPrompt(
      id: 'p1',
      name: 'Kai',
      content: 'x',
      createdAt: now,
      updatedAt: now,
      expressionSprites: {'neutral': sprite, 'joy': sprite},
      outfits: withOutfit
          ? [
              PersonaOutfit(
                  id: 'o1', name: 'Suit', sprites: {'neutral': sprite}),
            ]
          : null,
    ));
    await tester.pump(const Duration(milliseconds: 200));
    return sp;
  }

  testWidgets('sections are in order and fit a small phone', (tester) async {
    await pumpScreen(tester, width: 320, withOutfit: true);
    expect(tester.takeException(), isNull);
    double top(String text) => tester.getTopLeft(find.text(text).first).dy;
    expect(top('Outfits'), lessThan(top('Look in chat')));
    expect(top('Look in chat'), lessThan(top('Import sprites')));
    expect(top('Import sprites'), lessThan(top('neutral')));
    expect(find.text('2 of 28'), findsOneWidget);
    expect(find.text('Default'), findsOneWidget);
    expect(find.text('Suit'), findsOneWidget);
  });

  testWidgets('choosing an outfit wears it and shows its own set',
      (tester) async {
    final sp = await pumpScreen(tester, withOutfit: true);
    await tester.tap(find.text('Suit'));
    await tester.pump(const Duration(milliseconds: 200));
    final persona =
        sp.settings.savedSystemPrompts!.firstWhere((p) => p.id == 'p1');
    expect(persona.activeOutfit?.name, 'Suit');
    // The suit has only a neutral sprite.
    expect(find.text('1 of 28'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tapping an expression opens it large, with its actions',
      (tester) async {
    await pumpScreen(tester);
    await tester.tap(find.text('joy'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Joy'), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    expect(find.text('Remove'), findsOneWidget);
    expect(find.text('Replace image'), findsOneWidget);
    // Making this one picture again is offered wherever generating is.
    expect(find.byKey(const ValueKey('spriteViewerRegenerate')),
        ProSpriteGeneration.offered ? findsOneWidget : findsNothing);
    if (ProSpriteGeneration.offered) {
      expect(find.text('Regenerate'), findsOneWidget);
    }
    expect(tester.takeException(), isNull);

    // Removing from the viewer closes it and frees the cell.
    await tester.tap(find.text('Remove'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(InteractiveViewer), findsNothing);
    expect(find.text('1 of 28'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tapping a missing expression offers to add one',
      (tester) async {
    await pumpScreen(tester);
    await tester.tap(find.text('admiration'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Choose picture'), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('progress with Stop shows only for this character\'s batch',
      (tester) async {
    await pumpScreen(tester);
    expect(find.text('Stop generating'), findsNothing);
    ProSpriteJobs.state.value = const SpriteBatchState(
        personaId: 'someone-else', personaName: 'X', total: 8);
    await tester.pump();
    expect(find.text('Stop generating'), findsNothing);
    ProSpriteJobs.state.value = const SpriteBatchState(
        personaId: 'p1', personaName: 'Kai', total: 8, done: 3);
    await tester.pump();
    expect(find.text('Stop generating'), findsOneWidget);
    expect(find.text('3 of 8 expressions'), findsOneWidget);
    // When it ends the row goes, and the cells stay where they belong.
    final before = tester.getTopLeft(find.text('neutral').first).dy;
    ProSpriteJobs.state.value = null;
    await tester.pump();
    expect(find.text('Stop generating'), findsNothing);
    expect(tester.getTopLeft(find.text('neutral').first).dy, lessThan(before));
    expect(tester.takeException(), isNull);
  });
}
