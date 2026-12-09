import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/providers/settings_provider.dart';
import 'package:lm_mini/widgets/persona_reorder_sheet.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

SystemPrompt _p(String id, {bool persona = true}) {
  final now = DateTime(2026);
  return SystemPrompt(
    id: id,
    name: 'Name $id',
    content: 'x',
    createdAt: now,
    updatedAt: now,
    color: persona ? 0xFF112233 : null,
  );
}

void main() {
  late SettingsProvider sp;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    sp = SettingsProvider();
    await sp.updateSettings(sp.settings.copyWith(savedSystemPrompts: [
      _p('a'),
      _p('plain', persona: false),
      _p('b'),
      _p('c'),
    ]));
  });

  List<String> ids() =>
      [for (final p in sp.settings.savedSystemPrompts!) p.id];

  test('personas take the new order; plain prompts keep their place', () {
    sp.reorderPersonas(['c', 'a', 'b']);
    expect(ids(), ['c', 'plain', 'a', 'b']);
    // A persona left out (added meanwhile) stays, after the listed ones.
    sp.reorderPersonas(['b', 'c']);
    expect(ids(), ['b', 'plain', 'c', 'a']);
    // Unknown ids are ignored; a doubled id changes nothing.
    sp.reorderPersonas(['zzz', 'a']);
    expect(ids(), ['a', 'plain', 'b', 'c']);
    sp.reorderPersonas(['b', 'b', 'a']);
    expect(ids(), ['a', 'plain', 'b', 'c']);
  });

  testWidgets('dragging a handle moves the persona and saves the order',
      (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: sp,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => PersonaReorderSheet.show(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Reorder personas'), findsOneWidget);
    // Only personas are listed, in their current order.
    expect(find.text('Name plain'), findsNothing);
    double y(String id) =>
        tester.getTopLeft(find.byKey(ValueKey('personaReorder_$id'))).dy;
    expect(y('a'), lessThan(y('b')));
    expect(y('b'), lessThan(y('c')));

    // Drag the first persona below the second one.
    final handle = find.descendant(
        of: find.byKey(const ValueKey('personaReorder_a')),
        matching: find.byIcon(Icons.drag_handle_rounded));
    final row = y('b') - y('a');
    final gesture = await tester.startGesture(tester.getCenter(handle));
    await tester.pump(const Duration(milliseconds: 100));
    for (var i = 0; i < 4; i++) {
      await gesture.moveBy(Offset(0, row * 0.35));
      await tester.pump(const Duration(milliseconds: 50));
    }
    await gesture.up();
    await tester.pumpAndSettle();

    expect(ids(), ['b', 'plain', 'a', 'c']);
    expect(y('b'), lessThan(y('a')));
    expect(y('a'), lessThan(y('c')));
    expect(tester.takeException(), isNull);
  });
}
