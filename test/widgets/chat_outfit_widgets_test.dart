import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/widgets/chat_outfit_widgets.dart';

void main() {
  final now = DateTime(2026);
  SystemPrompt persona({String? worn}) => SystemPrompt(
        id: 'p',
        name: 'Kai',
        content: 'x',
        createdAt: now,
        updatedAt: now,
        outfits: const [
          PersonaOutfit(id: 'o1', name: 'Sleepwear'),
          PersonaOutfit(id: 'o2', name: 'Armor'),
        ],
        activeOutfitId: worn,
      );

  Future<void> pump(WidgetTester tester, Widget child,
      {double width = 320}) async {
    tester.view.physicalSize = Size(width, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Center(child: child)),
    ));
    await tester.pump();
  }

  testWidgets('a change shows its name with Undo and fits a small phone',
      (tester) async {
    var undone = 0, dismissed = 0;
    await pump(
      tester,
      ChatOutfitNotice(
        notice: const {'type': 'changed', 'name': 'Sleepwear', 'previous': ''},
        personaName: 'Kai',
        onUndo: () => undone++,
        onCreate: () {},
        onDismiss: () => dismissed++,
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Changed into Sleepwear'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await tester.tap(find.byTooltip('Close'));
    expect([undone, dismissed], [1, 1]);
  });

  testWidgets('back to the default has its own wording', (tester) async {
    await pump(
      tester,
      ChatOutfitNotice(
        notice: const {'type': 'changed', 'name': '', 'previous': 'o1'},
        personaName: 'Kai',
        onUndo: () {},
        onCreate: () {},
        onDismiss: () {},
      ),
    );
    expect(find.text('Back to the default outfit'), findsOneWidget);
  });

  testWidgets('a wanted outfit is named; long names stay inside the screen',
      (tester) async {
    await pump(
      tester,
      ChatOutfitNotice(
        notice: const {
          'type': 'wants',
          'name': 'Dark green velvet doublet with silver buttons',
        },
        personaName: 'Seraphina of the Eldoria Glade',
        onUndo: () {},
        onCreate: () {},
        onDismiss: () {},
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.textContaining('wants a new outfit'), findsOneWidget);
    expect(find.text('Undo'), findsNothing);
    expect(tester.getRect(find.byType(ChatOutfitNotice)).width,
        lessThanOrEqualTo(320));
  });

  testWidgets('once creation started, it says so and offers nothing to tap',
      (tester) async {
    await pump(
      tester,
      ChatOutfitNotice(
        notice: const {'type': 'wants', 'name': 'Swimsuit', 'started': true},
        personaName: 'Kai',
        onUndo: () {},
        onCreate: () {},
        onDismiss: () {},
      ),
    );
    expect(find.text('Creating Swimsuit…'), findsOneWidget);
    expect(find.text('Create'), findsNothing);
  });

  testWidgets('the wardrobe lists outfits and reports the one picked',
      (tester) async {
    final picked = <String?>[];
    await pump(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showChatWardrobeSheet(context,
              persona: persona(worn: 'o2'), onPick: picked.add),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text("Kai's outfits"), findsOneWidget);
    expect(find.text('Default'), findsOneWidget);
    expect(find.text('Armor'), findsOneWidget);
    await tester.tap(find.text('Sleepwear'));
    await tester.pumpAndSettle();
    expect(picked, ['o1']);
    expect(find.text("Kai's outfits"), findsNothing);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Default'));
    await tester.pumpAndSettle();
    expect(picked, ['o1', null]);
  });
}
