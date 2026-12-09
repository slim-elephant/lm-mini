// LM-MINI-PRO-STUB
import 'package:flutter/foundation.dart';

import '../../models/app_settings.dart';
import '../../models/system_prompt.dart';
import '../../providers/settings_provider.dart';

/// An expression being created for a persona.
class SpriteJob {
  final String personaId;
  final String label;

  const SpriteJob(this.personaId, this.label);
}

/// Creating missing expressions while chatting is part of LM Mini Pro
/// (official app). The open-source build never generates sprites.
class ProSpriteAutoGenerator {
  ProSpriteAutoGenerator._();

  static final ValueNotifier<SpriteJob?> active = ValueNotifier(null);

  static bool canGenerate(AppSettings settings, SystemPrompt persona) => false;

  static void request(
    SettingsProvider settingsProvider,
    String personaId,
    String label, {
    String? outfitId,
  }) {}
}

/// What a background batch is making.
enum SpriteBatchKind { expressions, outfit, scene }

/// Progress of a background batch for one persona.
class SpriteBatchState {
  final String personaId;
  final String personaName;
  final SpriteBatchKind kind;
  final int total;
  final int done;
  final int failed;
  final bool running;
  final String? error;
  final bool pictureIgnored;
  final int queued;

  const SpriteBatchState({
    required this.personaId,
    required this.personaName,
    required this.total,
    this.kind = SpriteBatchKind.expressions,
    this.done = 0,
    this.failed = 0,
    this.running = true,
    this.error,
    this.pictureIgnored = false,
    this.queued = 0,
  });

  double get progress => 0;
}

/// Background sprite generation is part of LM Mini Pro; nothing ever runs
/// in the open-source build.
class ProSpriteJobs {
  ProSpriteJobs._();

  static final ValueNotifier<SpriteBatchState?> state = ValueNotifier(null);

  static bool get isRunning => false;

  static int get queuedCount => 0;

  static Future<void> resume(SettingsProvider settingsProvider) async {}

  static bool startOutfit({
    required SettingsProvider settingsProvider,
    required String personaId,
    required String name,
    required String description,
    required List<String> labels,
    bool samePoses = true,
    bool wear = true,
    void Function(String outfitId)? onReady,
  }) =>
      false;

  static Future<void> cancel(SettingsProvider settingsProvider) async {}

  static void dismiss() {}

  static void resetForTest() {
    state.value = null;
  }
}

