import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/utils/outfit_tags.dart';

SystemPrompt _persona([List<PersonaOutfit>? outfits]) {
  final now = DateTime(2026);
  return SystemPrompt(
      id: 'p', name: 'Kai', content: 'x', createdAt: now, updatedAt: now,
      outfits: outfits);
}

const _wardrobe = [
  PersonaOutfit(id: 'o1', name: 'Sleepwear', description: 'grey pyjamas'),
  PersonaOutfit(id: 'o2', name: 'Hunting gear'),
];

void main() {
  group('extractOutfitTag', () {
    test('strips the tag and returns the name', () {
      final r = extractOutfitTag('[OUTFIT: Sleepwear]\nHe yawns.');
      expect(r.request?.name, 'Sleepwear');
      expect(r.request?.description, '');
      expect(r.cleanContent, 'He yawns.');
    });

    test('a new outfit may carry a description', () {
      final r = extractOutfitTag(
          'Ready. [outfit: "Hunt" | leather armour, bow, green cloak]');
      expect(r.request?.name, 'Hunt');
      expect(r.request?.description, 'leather armour, bow, green cloak');
      expect(r.cleanContent, 'Ready.');
    });

    test('the last tag wins; junk and cut-off tags are dropped', () {
      final r = extractOutfitTag(
          '[OUTFIT: Armor] a [OUTFIT: ] b [OUTFIT: Sleepwear] c [OUTFIT: Hu');
      expect(r.request?.name, 'Sleepwear');
      expect(r.cleanContent, 'a b c');
      expect(extractOutfitTag('No tags [here]').request, isNull);
      expect(extractOutfitTag('No tags [here]').cleanContent, 'No tags [here]');
    });

    test('works next to an expression tag', () {
      final r = extractOutfitTag('[EXPRESSION: joy]\n[OUTFIT: Armor]\nLet us go.');
      expect(r.request?.name, 'Armor');
      expect(r.cleanContent, '[EXPRESSION: joy]\nLet us go.');
    });
  });

  test('a tag still streaming is hidden', () {
    expect(stripOutfitTagsForDisplay('[OUT'), '');
    expect(stripOutfitTagsForDisplay('[OUTFIT: Sleep'), '');
    expect(stripOutfitTagsForDisplay('[OUTFIT: Sleepwear]\nHi'), 'Hi');
    expect(stripOutfitTagsForDisplay('See [1] for more'), 'See [1] for more');
  });

  group('matchOutfit', () {
    final persona = _persona(_wardrobe);

    test('by name, ignoring case and punctuation', () {
      expect(matchOutfit(persona, 'sleepwear').outfit?.id, 'o1');
      expect(matchOutfit(persona, 'HUNTING-GEAR').outfit?.id, 'o2');
    });

    test('a close name finds the same outfit', () {
      expect(matchOutfit(persona, 'Hunting').outfit?.id, 'o2');
      expect(matchOutfit(persona, 'his sleepwear').outfit?.id, 'o1');
    });

    test('default words go back to the default set', () {
      for (final n in ['Default', 'usual clothes', 'Normal']) {
        expect(matchOutfit(persona, n).kind, OutfitMatchKind.defaultSet,
            reason: n);
      }
    });

    test('anything else is unknown', () {
      expect(matchOutfit(persona, 'Ball gown').kind, OutfitMatchKind.unknown);
      expect(matchOutfit(_persona(), 'Armor').kind, OutfitMatchKind.unknown);
      expect(matchOutfit(persona, '').kind, OutfitMatchKind.unknown);
    });
  });

  group('instruction', () {
    test('tells the character its wardrobe and what it wears', () {
      final persona = _persona(_wardrobe);
      final text = outfitSystemInstruction(persona, wearing: _wardrobe.first);
      expect(text, contains('Right now you are wearing: Sleepwear.'));
      expect(
          text,
          contains('Your outfits: Default (your usual clothes), '
              'Sleepwear (grey pyjamas), Hunting gear.'));
      // It is not asked to write a tag; the change is read afterwards.
      expect(text, isNot(contains('[OUTFIT:')));
      expect(outfitSystemInstruction(persona, wearing: null),
          contains('Right now you are wearing: Default.'));
      // A name written with its description still finds the outfit.
      expect(matchOutfit(persona, 'Sleepwear (grey pyjamas)').outfit?.id, 'o1');
    });

    test('nothing to say without outfits', () {
      expect(outfitSystemInstruction(_persona(), wearing: null), '');
    });

    test('added once', () {
      final text = outfitSystemInstruction(_persona(_wardrobe), wearing: null);
      final once = applyOutfitInstructionToSystem('You are Kai.', text);
      expect(applyOutfitInstructionToSystem(once, text), once);
      expect(applyOutfitInstructionToSystem('You are Kai.', ''), 'You are Kai.');
      final turn = appendOutfitTurnReminder('Hello',
          wearingName: 'Sleepwear', hasWardrobe: true);
      expect(turn, contains('Right now you are wearing: Sleepwear.'));
      expect(
          appendOutfitTurnReminder(turn,
              wearingName: 'Sleepwear', hasWardrobe: true),
          turn);
      expect(
          appendOutfitTurnReminder('Hello',
              wearingName: null, hasWardrobe: false),
          'Hello');
    });
  });

  group('reading a change from the story', () {
    test('the question lists the wardrobe and the last exchange', () {
      final q = outfitCheckUserPrompt(_persona(_wardrobe),
          wearing: _wardrobe.first,
          userText: 'Put your  armour on!',
          replyText: 'On it.\nStrapping in.');
      expect(
          q,
          contains('Outfits: Default (their usual clothes), '
              'Sleepwear (grey pyjamas), Hunting gear.'));
      expect(q, contains('Had on: Sleepwear.'));
      expect(q, contains('User said: Put your armour on!'));
      expect(q, contains('Character replied: On it. Strapping in.'));
      // Very long text is cut, so the question stays small.
      final long = outfitCheckUserPrompt(_persona(_wardrobe),
          wearing: null, userText: 'a' * 5000, replyText: 'b' * 5000);
      expect(long.length, lessThan(2200));
    });

    test('new outfits are only offered when allowed', () {
      expect(outfitCheckSystemPrompt(mayCreate: true), contains('NEW:'));
      expect(outfitCheckSystemPrompt(mayCreate: false),
          allOf(isNot(contains('NEW:')), contains('from the list')));
    });

    test('answers are read in the shapes models give them', () {
      OutfitCheckAnswer a(String raw) => parseOutfitCheckAnswer(raw)!;
      expect(a('Armor').request.name, 'Armor');
      expect(a('Armor').isNew, isFalse);
      expect(a('Armor | Steel plate armour').request.name, 'Armor');
      expect(a('"Sleepwear".').request.name, 'Sleepwear');
      expect(a('Answer: Default\n(no change)').request.name, 'Default');
      final swim =
          a('NEW: Swimsuit | A tight, bright blue one-piece swimsuit.');
      expect(swim.isNew, isTrue);
      expect(swim.request.name, 'Swimsuit');
      expect(swim.request.description,
          'A tight, bright blue one-piece swimsuit');
      // New, with no description given.
      final doublet = a('new - Green velvet doublet');
      expect(doublet.isNew, isTrue);
      expect(doublet.request.name, 'Green velvet doublet');
      expect(doublet.request.description, '');
      // New, given only as a long description.
      final velvet = a('NEW: Dark green velvet doublet with silver buttons');
      expect(velvet.isNew, isTrue);
      expect(velvet.request.name, 'Dark green velvet');
      expect(velvet.request.description,
          'Dark green velvet doublet with silver buttons');
      expect(parseOutfitCheckAnswer('  \n '), isNull);
    });
  });
}
