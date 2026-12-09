import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/utils/expression_tags.dart';
import 'package:lm_mini/utils/sprite_prompts.dart';

void main() {
  test('every expression has face words; some add body language', () {
    for (final label in kExpressionLabels) {
      expect(kExpressionFacePrompts[label], isNotNull, reason: label);
    }
    expect(spriteExpressionWords('anger', withPose: false), 'angry expression');
    expect(spriteExpressionWords('anger', withPose: true),
        'angry expression, arms crossed');
    // No body language of its own: the face words alone.
    expect(spriteExpressionWords('joy', withPose: true),
        'happy expression, big smile');
  });

  test('templates fill in and add the backdrop in their own style', () {
    final face = buildSpritePrompt(
        kind: SpritePromptKind.face, overrides: const {}, expression: 'smile');
    expect(face, startsWith('Change the facial expression to: smile.'));
    expect(face, endsWith('Plain solid white background.'));

    final pose = buildSpritePrompt(
        kind: SpritePromptKind.pose,
        overrides: const {},
        expression: 'smile, waving',
        plainBackground: false);
    expect(pose, contains('Keep the head the same size'));
    expect(pose, startsWith('Change the facial expression and the body pose'));
    // Every editing instruction says to keep a photo a photo.
    for (final kind in SpritePromptKind.values) {
      if (kind == SpritePromptKind.description) continue;
      expect(kDefaultSpritePrompts[kind],
          contains('a photograph stays a realistic photograph'),
          reason: kind.name);
      expect(kDefaultSpritePrompts[kind], isNot(contains('Draw')));
    }
    expect(pose, isNot(contains('background')));

    final tags = buildSpritePrompt(
        kind: SpritePromptKind.description,
        overrides: const {},
        expression: 'smile',
        appearance: 'short black hair');
    expect(tags, startsWith('short black hair, smile, solo'));
    expect(tags, endsWith(', plain white background'));

    final outfit = buildSpritePrompt(
        kind: SpritePromptKind.outfit,
        overrides: const {},
        expression: '',
        outfit: 'a grey suit');
    expect(outfit, startsWith('Change only the clothing to: a grey suit.'));
    expect(outfit, isNot(contains('full body')));
    // Full body is only added when asked, and only to outfit prompts.
    expect(
        buildSpritePrompt(
            kind: SpritePromptKind.outfit,
            overrides: const {},
            expression: '',
            outfit: 'a grey suit',
            fullBody: true),
        contains('Show the full body from head to feet'));
    expect(
        buildSpritePrompt(
            kind: SpritePromptKind.face,
            overrides: const {},
            expression: 'smile',
            fullBody: true),
        isNot(contains('full body')));
  });

  test('framing: like the reference by default, full body when asked', () {
    expect(spriteFramingWords(fullBody: false, hasReference: true),
        contains('the same crop'));
    expect(spriteFramingWords(fullBody: false, hasReference: false),
        'upper body portrait');
    expect(spriteFramingWords(fullBody: true, hasReference: true),
        contains('Full body'));
    final portrait = buildSpritePrompt(
        kind: SpritePromptKind.portrait,
        overrides: const {},
        expression: 'calm',
        framing: spriteFramingWords(fullBody: true, hasReference: true),
        plainBackground: false);
    expect(portrait, contains('Full body from head to feet'));
    expect(portrait, isNot(contains('{framing}')));
    expect(portrait, isNot(contains('Upper body')));
    // Nothing is left unfilled in any default prompt.
    for (final kind in SpritePromptKind.values) {
      final text = buildSpritePrompt(
          kind: kind, overrides: const {}, expression: 'x', outfit: 'y');
      expect(text, isNot(contains('{')), reason: kind.name);
    }
  });

  test('an empty appearance leaves no stray comma', () {
    expect(
        buildSpritePrompt(
            kind: SpritePromptKind.description,
            overrides: const {},
            expression: 'smile',
            plainBackground: false),
        startsWith('smile, solo'));
  });

  test('a saved template replaces the default; blank falls back', () {
    final mine = {'face': 'Same man, new face: {expression}'};
    expect(
        buildSpritePrompt(
            kind: SpritePromptKind.face,
            overrides: mine,
            expression: 'frown',
            plainBackground: false),
        'Same man, new face: frown');
    expect(spritePromptTemplate(SpritePromptKind.face, const {'face': '  '}),
        kDefaultSpritePrompts[SpritePromptKind.face]);
    // Other kinds are unaffected by one override.
    expect(spritePromptTemplate(SpritePromptKind.pose, mine),
        kDefaultSpritePrompts[SpritePromptKind.pose]);
  });

  group('outfits', () {
    final now = DateTime(2026);
    final base = SystemPrompt(
      id: 'p',
      name: 'Kai',
      content: 'x',
      createdAt: now,
      updatedAt: now,
      expressionSprites: const {'neutral': 'n.png', 'joy': 'j.png'},
      outfits: const [
        PersonaOutfit(
            id: 'o1',
            name: 'Suit',
            description: 'a grey suit',
            sprites: {'neutral': 'o1-n.png'}),
      ],
    );

    test('the worn set is the outfit when one is on', () {
      expect(base.activeSprites, base.expressionSprites);
      final dressed = base.copyWith(activeOutfitId: 'o1');
      expect(dressed.activeOutfit?.name, 'Suit');
      expect(dressed.activeSprites, {'neutral': 'o1-n.png'});
      // An expression the outfit lacks falls back to the outfit's neutral,
      // never to the default set's clothes.
      expect(spriteForExpression(dressed.activeSprites, 'joy'), 'o1-n.png');
      expect(dressed.copyWith(clearActiveOutfit: true).activeSprites,
          base.expressionSprites);
    });

    test('edits go to the worn set only', () {
      final dressed = base.copyWith(activeOutfitId: 'o1');
      final more =
          dressed.withActiveSprites({'neutral': 'o1-n.png', 'joy': 'o1-j.png'});
      expect(more.outfits!.single.sprites['joy'], 'o1-j.png');
      expect(more.expressionSprites, base.expressionSprites);
      final plain = base.withActiveSprites({'neutral': 'n2.png'});
      expect(plain.expressionSprites, {'neutral': 'n2.png'});
      expect(plain.outfits!.single.sprites, {'neutral': 'o1-n.png'});
    });

    test('outfits survive a save; a stale worn id falls back to default', () {
      final back = SystemPrompt.fromJson(
          base.copyWith(activeOutfitId: 'o1').toJson());
      expect(back.outfits!.single.description, 'a grey suit');
      expect(back.activeSprites, {'neutral': 'o1-n.png'});
      final stale = SystemPrompt.fromJson(
          base.copyWith(activeOutfitId: 'gone').toJson());
      expect(stale.activeOutfit, isNull);
      expect(stale.activeSprites, base.expressionSprites);
      expect(PersonaOutfit.fromJson(const {'name': 'x'}), isNull);
    });
  });

  test('an outfit with poses of its own stands still, posing', () {
    final text = buildSpritePrompt(
        kind: SpritePromptKind.outfitPose,
        overrides: const {},
        expression: '',
        outfit: 'a grey suit',
        pose: kOutfitPose,
        fullBody: true);
    expect(text, startsWith('Change the clothing to: a grey suit.'));
    expect(text, contains('Change the body pose to: standing still'));
    expect(text, contains('posing for it'));
    // Unlike the redress template, it doesn't ask to keep the pose.
    expect(text, isNot(contains('pose and framing')));
    expect(text, contains('Show the full body from head to feet'));
    expect(text, isNot(contains('{')));
  });

  test('no expression asks for a blush (the model paints it as blotches)', () {
    for (final words in kExpressionFacePrompts.values) {
      expect(words.toLowerCase(), isNot(contains('blush')), reason: words);
    }
  });

  test('a model that returns transparency is asked for it, not for white',
      () {
    final edit = buildSpritePrompt(
        kind: SpritePromptKind.face, overrides: const {}, expression: 'smile');
    expect(edit, endsWith(kSpriteWhiteBackgroundSentence));
    final asked = askForTransparency(edit);
    expect(asked, isNot(contains('white background')));
    expect(asked, endsWith(kSpriteTransparentSentence));
    expect(asked, startsWith('Change the facial expression to: smile.'));

    // A description (words only) carries the backdrop as a tag.
    final tags = buildSpritePrompt(
        kind: SpritePromptKind.description,
        overrides: const {},
        expression: 'smile',
        appearance: 'a knight');
    final askedTags = askForTransparency(tags);
    expect(askedTags, isNot(contains('white background')));
    expect(askedTags, endsWith(kSpriteTransparentSentence));
    expect(askedTags, startsWith('a knight, smile'));

    // The other instruction builders too.
    for (final p in [
      buildSpriteRefinePrompt(),
      buildSpriteChangePrompt(const ['longer sleeves']),
      buildSpriteClothingPicturePrompt(),
    ]) {
      expect(askForTransparency(p), contains(kSpriteTransparentSentence));
      expect(askForTransparency(p), isNot(contains('white background')));
    }
    // A prompt that says nothing about the backdrop is left alone.
    expect(askForTransparency('a cat on a sofa'), 'a cat on a sofa');
  });
}
