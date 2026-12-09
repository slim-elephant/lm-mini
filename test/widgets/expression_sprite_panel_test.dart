import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/models/app_settings.dart';
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/widgets/expression_sprite_panel.dart';

void main() {
  supportingTests();
  test('sprite height grows with the size setting and stays in bounds', () {
    const h = 600.0;
    final small = ExpressionSpritePanel.heightFor('small', h);
    final medium = ExpressionSpritePanel.heightFor('medium', h);
    final large = ExpressionSpritePanel.heightFor('large', h);
    expect(small, lessThan(medium));
    expect(medium, lessThan(large));
    expect(medium, 240); // unchanged default: 40% of the list
    expect(ExpressionSpritePanel.heightFor('large', 5000), 480);
    expect(ExpressionSpritePanel.heightFor('small', 50), 100);
    expect(ExpressionSpritePanel.heightFor('bogus', h), medium);
  });

  test('position maps to a bottom alignment, right by default', () {
    expect(ExpressionSpritePanel.alignmentFor('left'), Alignment.bottomLeft);
    expect(
        ExpressionSpritePanel.alignmentFor('center'), Alignment.bottomCenter);
    expect(ExpressionSpritePanel.alignmentFor('right'), Alignment.bottomRight);
    expect(ExpressionSpritePanel.alignmentFor('bogus'), Alignment.bottomRight);
  });

  test('sprite panel settings survive a save and reject unknown values', () {
    final saved = AppSettings()
        .copyWith(spritePanelSize: 'large', spritePanelPosition: 'left')
        .toJson();
    final back = AppSettings.fromJson(saved);
    expect(back.spritePanelSize, 'large');
    expect(back.spritePanelPosition, 'left');

    final bad = AppSettings.fromJson(
        {...saved, 'spritePanelSize': 'huge', 'spritePanelPosition': 'top'});
    expect(bad.spritePanelSize, 'medium');
    expect(bad.spritePanelPosition, 'right');
  });

  test('sprite avatar framing is saved on the persona and can be cleared', () {
    final now = DateTime(2026);
    final p = SystemPrompt(
      id: 'p',
      name: 'Sera',
      content: 'x',
      createdAt: now,
      updatedAt: now,
    ).copyWith(spriteFocusX: 0.1, spriteFocusY: -0.6, spriteFocusScale: 2.2);
    final back = SystemPrompt.fromJson(p.toJson());
    expect(back.spriteFocusX, 0.1);
    expect(back.spriteFocusY, -0.6);
    expect(back.spriteFocusScale, 2.2);
    // Changing the avatar must not drop the sprite framing.
    expect(back.copyWith(clearAvatar: true).spriteFocusScale, 2.2);
    expect(back.copyWith(clearSpriteFocus: true).spriteFocusScale, isNull);
  });
}

// Supporting characters in group chats.
void supportingTests() {
  test('supporting characters fit the width, two at most', () {
    int n(double width, int others) => ExpressionSpritePanel.supportingCountFor(
        availableWidth: width, speakerWidth: 180, others: others);
    expect(n(390, 0), 0);
    expect(n(260, 3), 0); // phone with a large sprite: speaker only
    expect(n(320, 3), 1);
    expect(n(900, 3), 2); // never more than two behind the speaker
    expect(n(900, 1), 1);
  });
}
