import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/system_prompt.dart';
import '../pro/personas/sprite_generator.dart';
import '../providers/settings_provider.dart';
import '../screens/persona_sprites_screen.dart';
import '../utils/app_navigator.dart';

/// What a batch is doing, in words: "3 of 8 expressions" while it runs,
/// then what came of it. A scene is a single picture, so it has no count.
String spriteBatchLabel(AppLocalizations l10n, SpriteBatchState batch) {
  final scene = batch.kind == SpriteBatchKind.scene;
  if (batch.running) {
    return scene
        ? l10n.spriteJobsScene
        : l10n.spriteJobsProgress(batch.done + batch.failed, batch.total);
  }
  if (batch.error != null) return l10n.spriteJobsFailed(batch.failed);
  return scene ? l10n.spriteJobsSceneDone : l10n.spriteGenerateDone(batch.done);
}

/// Floating button shown over every screen while a persona's expressions
/// are being generated in the background, and briefly after they finish.
/// Tap it to open that persona's expressions.
class SpriteJobPill extends StatefulWidget {
  const SpriteJobPill({super.key});

  @override
  State<SpriteJobPill> createState() => _SpriteJobPillState();
}

class _SpriteJobPillState extends State<SpriteJobPill> {
  Timer? _hide;

  @override
  void initState() {
    super.initState();
    ProSpriteJobs.state.addListener(_onState);
    // A batch may already have finished before this was first shown.
    _onState();
  }

  @override
  void dispose() {
    ProSpriteJobs.state.removeListener(_onState);
    _hide?.cancel();
    super.dispose();
  }

  /// A batch that finished cleanly leaves on its own; one with a failure
  /// stays until tapped, so it isn't missed.
  void _onState() {
    final batch = ProSpriteJobs.state.value;
    _hide?.cancel();
    if (batch != null && !batch.running && batch.error == null) {
      _hide = Timer(const Duration(seconds: 8), ProSpriteJobs.dismiss);
    }
  }

  SystemPrompt? _personaOf(BuildContext context, SpriteBatchState batch) {
    final settings = context.read<SettingsProvider>().settings;
    for (final p in settings.savedSystemPrompts ?? const <SystemPrompt>[]) {
      if (p.id == batch.personaId) return p;
    }
    return null;
  }

  /// While a batch runs, a tap offers to open the expressions or stop.
  /// Once it has finished, a tap opens the expressions and says what
  /// went wrong, if anything did.
  void _onTap(SpriteBatchState batch) {
    final context = rootNavigatorKey.currentContext;
    if (context == null) return;
    if (batch.running) {
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (sheetContext) => _RunningBatchSheet(
          onOpen: () {
            Navigator.of(sheetContext).pop();
            final persona = _personaOf(context, batch);
            if (persona != null) PersonaSpritesScreen.open(context, persona);
          },
        ),
      );
      return;
    }
    ProSpriteJobs.dismiss();
    final persona = _personaOf(context, batch);
    if (persona == null) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final l10n = AppLocalizations.of(context);
    final note = batch.error != null
        ? l10n.spriteJobsFailed(batch.failed)
        : (batch.pictureIgnored ? l10n.spriteGeneratePictureIgnored : null);
    PersonaSpritesScreen.open(context, persona);
    if (note != null) {
      messenger?.showSnackBar(SnackBar(
        content: Text(note),
        duration: const Duration(seconds: 8),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<SpriteBatchState?>(
      valueListenable: ProSpriteJobs.state,
      builder: (context, batch, _) {
        if (batch == null) return const SizedBox.shrink();
        final cs = Theme.of(context).colorScheme;
        final l10n = AppLocalizations.of(context);
        final failed = batch.error != null;
        final label = spriteBatchLabel(l10n, batch);
        return Semantics(
          button: true,
          label: '${batch.personaName}: $label',
          child: Material(
            elevation: 6,
            color: cs.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(28),
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: () => _onTap(batch),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 14, 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 28,
                      height: 28,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (batch.running)
                            CircularProgressIndicator(
                              // Before the first step lands there is
                              // nothing to measure yet.
                              value: batch.progress <= 0.01
                                  ? null
                                  : batch.progress,
                              strokeWidth: 3,
                            ),
                          Icon(
                            batch.running
                                ? Icons.theater_comedy_rounded
                                : (failed
                                    ? Icons.error_outline_rounded
                                    : Icons.check_circle_rounded),
                            size: batch.running ? 14 : 24,
                            color: failed && !batch.running
                                ? cs.error
                                : cs.primary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 150),
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Progress of the running batch with its two actions: open that
/// character's expressions, or stop generating.
class _RunningBatchSheet extends StatelessWidget {
  final VoidCallback onOpen;

  const _RunningBatchSheet({required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<SpriteBatchState?>(
      valueListenable: ProSpriteJobs.state,
      builder: (context, batch, _) {
        if (batch == null) return const SizedBox.shrink();
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  batch.personaName,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                    value: batch.running ? batch.progress : 1),
                const SizedBox(height: 8),
                Text(spriteBatchLabel(l10n, batch)),
                if (batch.queued > 0) ...[
                  const SizedBox(height: 4),
                  Text(
                    l10n.spriteJobsWaiting(batch.queued),
                    key: const ValueKey('spriteJobsWaiting'),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
                const SizedBox(height: 16),
                FilledButton.tonal(
                  onPressed: onOpen,
                  child: Text(l10n.personaExpressionsTitle),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: batch.running
                      ? () {
                          ProSpriteJobs.cancel(
                              context.read<SettingsProvider>());
                          Navigator.of(context).pop();
                        }
                      : null,
                  icon: const Icon(Icons.stop_circle_outlined),
                  label: Text(l10n.spriteJobsStop),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Places [SpriteJobPill] over the whole app and lets the user drag it out
/// of the way: it follows the finger, then settles in the nearest corner
/// and stays there for the rest of the session.
class SpriteJobPillHost extends StatefulWidget {
  const SpriteJobPillHost({super.key});

  @override
  State<SpriteJobPillHost> createState() => _SpriteJobPillHostState();
}

class _SpriteJobPillHostState extends State<SpriteJobPillHost> {
  /// Where the pill rests; kept while the app runs.
  static Alignment _corner = Alignment.bottomRight;

  /// Position while a finger is on it; null when resting.
  Alignment? _dragging;

  /// The corner nearest to [at].
  static Alignment nearestCorner(Alignment at) =>
      Alignment(at.x < 0 ? -1 : 1, at.y < 0 ? -1 : 1);

  @override
  Widget build(BuildContext context) {
    final resting = _dragging == null;
    return LayoutBuilder(
      builder: (context, box) => Padding(
        // Clear of the status bar and title above, and of the composer and
        // home indicator below.
        padding: EdgeInsets.fromLTRB(
          12,
          MediaQuery.paddingOf(context).top + 60,
          12,
          MediaQuery.paddingOf(context).bottom + 96,
        ),
        child: AnimatedAlign(
          // Follows the finger at once, glides to its corner on release.
          duration: Duration(milliseconds: resting ? 220 : 0),
          curve: Curves.easeOut,
          alignment: _dragging ?? _corner,
          child: GestureDetector(
            onPanStart: (_) => setState(() => _dragging = _corner),
            onPanUpdate: (d) {
              final from = _dragging ?? _corner;
              // Alignment runs -1..1 across the free space on each axis.
              final w = (box.maxWidth - 24).clamp(1.0, double.infinity);
              final h = (box.maxHeight - 156).clamp(1.0, double.infinity);
              setState(() => _dragging = Alignment(
                    (from.x + d.delta.dx * 2 / w).clamp(-1.0, 1.0),
                    (from.y + d.delta.dy * 2 / h).clamp(-1.0, 1.0),
                  ));
            },
            onPanEnd: (_) => setState(() {
              _corner = nearestCorner(_dragging ?? _corner);
              _dragging = null;
            }),
            onPanCancel: () => setState(() => _dragging = null),
            child: const SpriteJobPill(),
          ),
        ),
      ),
    );
  }
}

