import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/models/app_settings.dart';
import 'package:lm_mini/utils/sprite_prompts.dart';

void main() {
  test('sprite prompt settings survive a save', () {
    final saved = AppSettings()
        .copyWith(
          spritePoseChanges: false,
          spritePromptOverrides: {'face': 'Same man: {expression}'},
        )
        .toJson();
    final back = AppSettings.fromJson(saved);
    expect(back.spritePoseChanges, isFalse);
    expect(back.spritePromptOverrides, {'face': 'Same man: {expression}'});
    expect(
        spritePromptTemplate(SpritePromptKind.face, back.spritePromptOverrides),
        'Same man: {expression}');
    // Defaults: poses change, nothing overridden.
    final fresh = AppSettings.fromJson(AppSettings().toJson());
    expect(fresh.spritePoseChanges, isTrue);
    expect(fresh.spritePromptOverrides, isEmpty);
    expect(const Key('x'), isNotNull);
  });
}
