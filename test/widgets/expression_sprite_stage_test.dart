import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/utils/image_picker_helper.dart';
import 'package:lm_mini/widgets/expression_sprite_panel.dart';

void main() {
  late Directory dir;
  late String sprite;

  setUpAll(() {
    dir = Directory.systemTemp.createTempSync('sprite_stage_test');
    ImagePickerHelper.debugSetDocsDir(dir.path);
    sprite = '${dir.path}/neutral.png';
    File(sprite).writeAsBytesSync(
        img.encodePng(img.Image(width: 60, height: 92, numChannels: 4)));
  });
  tearDownAll(() {
    ImagePickerHelper.debugSetDocsDir(null);
    dir.deleteSync(recursive: true);
  });

  SystemPrompt persona(String id) {
    final now = DateTime(2026);
    return SystemPrompt(
      id: id,
      name: 'P$id',
      content: 'x',
      createdAt: now,
      updatedAt: now,
      expressionSprites: {'neutral': sprite, 'joy': sprite},
    );
  }

  Future<void> pumpStage(
    WidgetTester tester, {
    required Size size,
    required int castSize,
    String position = 'right',
    String spriteSize = 'medium',
    bool collapsed = false,
    bool replying = false,
    bool reduceMotion = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: MediaQuery(
        data: MediaQueryData(size: size, disableAnimations: reduceMotion),
        child: Scaffold(
          body: LayoutBuilder(
            builder: (context, box) => Align(
              alignment: ExpressionSpritePanel.alignmentFor(position),
              child: ExpressionSpritePanel(
                cast: [
                  for (var i = 0; i < castSize; i++)
                    SpriteCastMember(persona('$i'), i.isEven ? 'joy' : null),
                ],
                collapsed: collapsed,
                onCollapsedChanged: (_) {},
                availableHeight: box.maxHeight,
                availableWidth: box.maxWidth,
                size: spriteSize,
                position: position,
                replying: replying,
              ),
            ),
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('one character sits flush in its corner on a small phone',
      (tester) async {
    for (final position in ['left', 'center', 'right']) {
      await pumpStage(tester,
          size: const Size(320, 480), castSize: 1, position: position);
      expect(tester.takeException(), isNull);
      expect(find.byType(Image), findsOneWidget);
      final box = tester.getRect(find.byType(ExpressionSpritePanel));
      expect(box.height, greaterThan(100));
      expect(box.bottom, 480, reason: 'no gap under the sprite');
      if (position == 'left') expect(box.left, 0);
      if (position == 'right') expect(box.right, 320);
    }
  });

  testWidgets('a group of three fits a narrow phone at every size',
      (tester) async {
    for (final spriteSize in ['small', 'medium', 'large']) {
      for (final position in ['left', 'center', 'right']) {
        await pumpStage(tester,
            size: const Size(320, 640),
            castSize: 3,
            position: position,
            spriteSize: spriteSize,
            replying: true);
        expect(tester.takeException(), isNull,
            reason: '$spriteSize $position overflowed');
        final box = tester.getRect(find.byType(ExpressionSpritePanel));
        expect(box.width, lessThanOrEqualTo(320));
      }
    }
  });

  testWidgets('a wide window shows the speaker and two others', (tester) async {
    await pumpStage(tester, size: const Size(1200, 800), castSize: 3);
    expect(tester.takeException(), isNull);
    expect(find.byType(Image), findsNWidgets(3));
  });

  testWidgets('collapsed and reduced-motion states build and settle',
      (tester) async {
    await pumpStage(tester,
        size: const Size(390, 700), castSize: 2, collapsed: true);
    expect(tester.takeException(), isNull);
    expect(find.text('Joy'), findsOneWidget);

    // With reduced motion nothing keeps animating, so the tree can settle.
    await pumpStage(tester,
        size: const Size(390, 700), castSize: 1, reduceMotion: true);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
