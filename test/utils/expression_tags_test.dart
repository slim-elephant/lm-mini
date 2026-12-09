import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/expression_tags.dart';

void main() {
  group('normalizeExpressionLabel', () {
    test('labels, case, variants and aliases', () {
      expect(normalizeExpressionLabel('Joy'), 'joy');
      expect(normalizeExpressionLabel('joy_2'), 'joy');
      expect(normalizeExpressionLabel('anger-1'), 'anger');
      expect(normalizeExpressionLabel('happy'), 'joy');
      expect(normalizeExpressionLabel('Blushing'), 'embarrassment');
      expect(normalizeExpressionLabel('background'), isNull);
      expect(normalizeExpressionLabel(''), isNull);
    });
  });

  group('extractExpressionTag', () {
    test('strips the tag and returns the label', () {
      final r = extractExpressionTag('[EXPRESSION: joy]\nHello there!');
      expect(r.expression, 'joy');
      expect(r.cleanContent, 'Hello there!');
    });

    test('the last valid tag is the reply\'s expression', () {
      final r = extractExpressionTag(
          '[expression: Happy] Hi [EXPRESSION: anger] again');
      expect(r.expression, 'anger');
      expect(r.expressions, ['joy', 'anger']);
      expect(r.cleanContent, 'Hi again');
    });

    test('a tag opening a later paragraph leaves no blank line', () {
      final r = extractExpressionTag(
          '[EXPRESSION: joy]\nWelcome back!\n\n[EXPRESSION: surprise]\n'
          'Wait, what happened to your arm?');
      expect(r.expressions, ['joy', 'surprise']);
      expect(r.expression, 'surprise');
      expect(r.cleanContent,
          'Welcome back!\n\nWait, what happened to your arm?');
    });

    test('repeats and unknown labels do not count as a change', () {
      final r = extractExpressionTag(
          '[EXPRESSION: joy] a [EXPRESSION: joy] b [EXPRESSION: wobbly] c');
      expect(r.expressions, ['joy']);
      expect(r.expression, 'joy');
    });

    test('unknown label is removed but ignored', () {
      final r = extractExpressionTag('[EXPRESSION: smug-ish] Fine.');
      expect(r.expression, isNull);
      expect(r.cleanContent, 'Fine.');
    });

    test('truncated tag at the end is removed', () {
      final r = extractExpressionTag('Answer text [EXPRESSION: jo');
      expect(r.expression, isNull);
      expect(r.cleanContent, 'Answer text');
    });

    test('no tag leaves content untouched', () {
      final r = extractExpressionTag('Plain [link](x)');
      expect(r.expression, isNull);
      expect(r.cleanContent, 'Plain [link](x)');
    });
  });

  group('stripExpressionTagsForDisplay', () {
    test('hides a tag that is still streaming', () {
      expect(stripExpressionTagsForDisplay('['), '');
      expect(stripExpressionTagsForDisplay('[EXPRE'), '');
      expect(stripExpressionTagsForDisplay('[EXPRESSION: jo'), '');
      expect(stripExpressionTagsForDisplay('[EXPRESSION: joy] Hel'), 'Hel');
    });

    test('keeps normal brackets', () {
      expect(stripExpressionTagsForDisplay('[1] footnote'), '[1] footnote');
    });
  });

  group('instructions', () {
    test('system instruction is added once', () {
      final once = applyExpressionInstructionToSystem('Base', ['joy', 'neutral']);
      expect(once, contains('[EXPRESSION: label]'));
      expect(once, contains('joy, neutral'));
      expect(applyExpressionInstructionToSystem(once, ['joy']), once);
      expect(applyExpressionInstructionToSystem('Base', null), 'Base');
      expect(applyExpressionInstructionToSystem('Base', const []), 'Base');
    });

    test('turn reminder is added once', () {
      final once = appendExpressionTurnReminder('Hi', ['joy']);
      expect(appendExpressionTurnReminder(once, ['joy']), once);
      expect(appendExpressionTurnReminder('Hi', null), 'Hi');
    });
  });

  test('labels and sprite lookup', () {
    final sprites = {'joy': 'a.png', 'anger': 'b.png', 'weird': 'c.png'};
    expect(expressionLabelsForSprites(sprites), ['anger', 'joy', 'neutral']);
    expect(spriteForExpression(sprites, 'joy'), 'a.png');
    expect(spriteForExpression({'neutral': 'n.png', 'joy': 'a.png'}, 'fear'),
        'n.png');
    expect(spriteForExpression(sprites, null), 'a.png');
    expect(spriteForExpression(null, 'joy'), isNull);
  });

  group('latestExpressionTag', () {
    test('follows the newest complete tag while a reply streams', () {
      expect(latestExpressionTag('[EXPRESSION: jo'), isNull);
      expect(latestExpressionTag('[EXPRESSION: joy] Hi'), 'joy');
      expect(
          latestExpressionTag('[EXPRESSION: joy] Hi\n\n[EXPRESSION: fear] Oh'),
          'fear');
      // A tag still being typed doesn't replace the last complete one.
      expect(latestExpressionTag('[EXPRESSION: joy] Hi\n\n[EXPRESSION: fe'),
          'joy');
      expect(latestExpressionTag('No tags [here]'), isNull);
    });
  });

  group('inferExpressionFromText', () {
    const all = kCoreExpressionLabels;

    test('reads an obvious mood from wording or emoji', () {
      expect(inferExpressionFromText('*She smiles and laughs.* Hello!', all),
          'joy');
      expect(inferExpressionFromText('Tears run down her face. *sobs*', all),
          'sadness');
      expect(inferExpressionFromText('How dare you! *glares*', all), 'anger');
      expect(inferExpressionFromText('Oh no 😱', all), 'fear');
    });

    test('stays quiet on plain text and whole-word only', () {
      expect(inferExpressionFromText('The capital of France is Paris.', all),
          isNull);
      // "disadvantage" contains "sad" but is not a mood.
      expect(inferExpressionFromText('That is a disadvantage.', all), isNull);
      expect(inferExpressionFromText('', all), isNull);
    });

    test('only offers expressions the persona may use', () {
      expect(inferExpressionFromText('*smiles*', const ['neutral', 'anger']),
          isNull);
      expect(inferExpressionFromText('*smiles*', const []), isNull);
    });
  });

  group('expressionLabelsForPersona', () {
    test('without growing, only the sprites it has plus neutral', () {
      expect(expressionLabelsForPersona({'joy': 'a.png'}), ['joy', 'neutral']);
      expect(expressionLabelsForPersona(null), isEmpty);
    });

    test('growing offers the core set before the sprites exist', () {
      final labels = expressionLabelsForPersona(null, growing: true);
      expect(labels.toSet(), kCoreExpressionLabels.toSet());
      final more =
          expressionLabelsForPersona({'pride': 'p.png'}, growing: true);
      expect(more, contains('pride'));
      expect(more, containsAll(kCoreExpressionLabels));
    });
  });
}
