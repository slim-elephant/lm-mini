// LM-MINI-PRO-STUB
import 'package:flutter/material.dart';

import '../../models/system_prompt.dart';

/// Sprite generation is part of LM Mini Pro (official app). The open-source
/// build imports and shows sprites but does not generate them.
class ProSpriteGeneration {
  ProSpriteGeneration._();

  static bool get offered => false;

  static bool get locked => true;

  static void openGenerate(BuildContext context, SystemPrompt persona) {}

  static void openNewOutfit(BuildContext context, SystemPrompt persona) {}

  static void openSceneGenerator(BuildContext context, SystemPrompt persona) {}

  static bool createFromStory(
    BuildContext context,
    SystemPrompt persona, {
    required String name,
    required String description,
    required void Function(String outfitId) onReady,
    bool silent = false,
  }) =>
      false;

  static Future<void> generateSingle(
    BuildContext context,
    SystemPrompt persona,
    String label, {
    bool editPrompt = false,
  }) async {}
}
