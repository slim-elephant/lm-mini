import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/system_prompt.dart';
import '../pro/personas/sprite_generator.dart';
import '../utils/expression_tags.dart';
import '../utils/image_picker_helper.dart';

/// One character on stage: a persona and its current expression.
class SpriteCastMember {
  final SystemPrompt persona;
  final String? expression;

  const SpriteCastMember(this.persona, this.expression);
}

/// Visual-novel style sprites over the bottom of the chat, flush with the
/// composer and with the side they sit on. The first cast member is the one
/// speaking; in group chats earlier speakers stand behind, smaller and
/// dimmed. Tap to collapse to a small chip.
class ExpressionSpritePanel extends StatefulWidget {
  /// Characters to show, current speaker first. Must not be empty.
  final List<SpriteCastMember> cast;
  final bool collapsed;
  final ValueChanged<bool> onCollapsedChanged;

  /// Space the chat list offers; the sprite takes a share of the height
  /// that depends on [size].
  final double availableHeight;
  final double availableWidth;

  /// `'small'`, `'medium'` or `'large'`.
  final String size;

  /// `'left'`, `'center'` or `'right'`.
  final String position;

  /// A reply is being written, which adds a small bob to the speaker.
  final bool replying;

  /// Long press on the speaker: open its wardrobe.
  final VoidCallback? onLongPress;

  const ExpressionSpritePanel({
    super.key,
    required this.cast,
    required this.collapsed,
    required this.onCollapsedChanged,
    required this.availableHeight,
    this.availableWidth = double.infinity,
    this.size = 'medium',
    this.position = 'right',
    this.replying = false,
    this.onLongPress,
  });

  /// Sprite height for [size] in a chat list [availableHeight] tall.
  static double heightFor(String size, double availableHeight) {
    switch (size) {
      case 'small':
        return (availableHeight * 0.28).clamp(100.0, 220.0);
      case 'large':
        return (availableHeight * 0.55).clamp(160.0, 480.0);
      default:
        return (availableHeight * 0.4).clamp(120.0, 320.0);
    }
  }

  /// Where the panel sits in the chat list for [position].
  static Alignment alignmentFor(String position) {
    switch (position) {
      case 'left':
        return Alignment.bottomLeft;
      case 'center':
        return Alignment.bottomCenter;
      default:
        return Alignment.bottomRight;
    }
  }

  /// Supporting characters are drawn at this share of the speaker's height
  /// and overlap each other by showing this share of their width.
  static const double supportingScale = 0.82;
  static const double supportingOverlap = 0.6;

  /// How many supporting characters fit beside the speaker, at most two.
  static int supportingCountFor({
    required double availableWidth,
    required double speakerWidth,
    required int others,
  }) {
    if (others <= 0 || !availableWidth.isFinite) return math.min(others, 2);
    final each = speakerWidth * supportingScale * supportingOverlap;
    final room = availableWidth * 0.92 - speakerWidth;
    if (room < each) return 0;
    return math.min(math.min(others, 2), room ~/ each);
  }

  @override
  State<ExpressionSpritePanel> createState() => _ExpressionSpritePanelState();
}

class _ExpressionSpritePanelState extends State<ExpressionSpritePanel>
    with SingleTickerProviderStateMixin {
  /// One slow loop drives both the idle "breathing" and the reply bob.
  late final AnimationController _idle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  );
  bool _animating = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(ExpressionSpritePanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation();
  }

  /// Motion runs only while the sprite is showing and the system allows it.
  void _syncAnimation() {
    final want = !widget.collapsed && !MediaQuery.disableAnimationsOf(context);
    if (want == _animating) return;
    _animating = want;
    if (want) {
      _idle.repeat();
    } else {
      _idle.stop();
    }
  }

  @override
  void dispose() {
    _idle.dispose();
    super.dispose();
  }

  static String _labelText(String label) =>
      label.isEmpty ? label : label[0].toUpperCase() + label.substring(1);

  static String? _pathFor(SpriteCastMember member) =>
      ImagePickerHelper.resolveImagePathSync(
        spriteForExpression(member.persona.activeSprites, member.expression),
      );

  static String _shownLabel(SpriteCastMember member) =>
      member.expression != null &&
              member.persona.activeSprites?[member.expression] != null
          ? member.expression!
          : 'neutral';

  Widget _sprite(
    SpriteCastMember member, {
    required double height,
    required Alignment alignment,
  }) {
    final path = _pathFor(member);
    if (path == null) return const SizedBox.shrink();
    return SizedBox(
      height: height,
      width: height * 0.75,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: Image.file(
          File(path),
          key: ValueKey(path),
          fit: BoxFit.contain,
          // Sprites are rarely the box's exact shape; push the spare width
          // away from the edge the figure should touch.
          alignment: alignment,
          gaplessPlayback: true,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final speaker = widget.cast.first;
    final path = _pathFor(speaker);
    if (path == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final label = _shownLabel(speaker);

    if (widget.collapsed) {
      return Semantics(
        button: true,
        label: l10n.spritePanelShow(speaker.persona.name),
        child: GestureDetector(
          onTap: () => widget.onCollapsedChanged(false),
          onLongPress: widget.onLongPress,
          child: Container(
            padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
            decoration: BoxDecoration(
              color: Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest
                  .withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: FileImage(File(path)),
                ),
                const SizedBox(width: 8),
                Text(
                  _labelText(label),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
          ),
        ),
      );
    }

    final height =
        ExpressionSpritePanel.heightFor(widget.size, widget.availableHeight);
    final edge = ExpressionSpritePanel.alignmentFor(widget.position);
    final others = [
      for (final m in widget.cast.skip(1))
        if (_pathFor(m) != null) m,
    ];
    final shown = ExpressionSpritePanel.supportingCountFor(
      availableWidth: widget.availableWidth,
      speakerWidth: height * 0.75,
      others: others.length,
    );

    Widget supporting(SpriteCastMember m) => Opacity(
          opacity: 0.55,
          child: Align(
            alignment: Alignment.bottomCenter,
            widthFactor: ExpressionSpritePanel.supportingOverlap,
            child: _sprite(
              m,
              height: height * ExpressionSpritePanel.supportingScale,
              alignment: Alignment.bottomCenter,
            ),
          ),
        );

    final speakerSprite = AnimatedBuilder(
      animation: _idle,
      builder: (context, child) {
        final t = _idle.value * 2 * math.pi;
        // Breathing: a barely visible rise and fall, anchored at the feet.
        final breathe = 1 + 0.008 * (1 + math.sin(t)) / 2;
        // While replying, a quicker small bob.
        final bob = widget.replying ? -2.5 * math.sin(t * 4).abs() : 0.0;
        return Transform.translate(
          offset: Offset(0, bob),
          child: Transform.scale(
            scale: breathe,
            alignment: Alignment.bottomCenter,
            child: child,
          ),
        );
      },
      child: _sprite(speaker, height: height, alignment: edge),
    );

    final behind = [for (final m in others.take(shown)) supporting(m)];
    // The speaker stands at the panel's own edge; the others trail inward.
    final List<Widget> row;
    if (widget.position == 'left') {
      row = [speakerSprite, ...behind];
    } else if (widget.position == 'center' && behind.length == 2) {
      row = [behind[0], speakerSprite, behind[1]];
    } else {
      row = [...behind.reversed, speakerSprite];
    }

    return Semantics(
      image: true,
      label: '${speaker.persona.name}: ${_labelText(label)}',
      child: GestureDetector(
        onTap: () => widget.onCollapsedChanged(true),
        onLongPress: widget.onLongPress,
        child: Stack(
          alignment: edge,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: row,
            ),
            // A missing expression is being created for the speaker.
            Positioned(
              top: 0,
              child: ValueListenableBuilder<SpriteJob?>(
                valueListenable: ProSpriteAutoGenerator.active,
                builder: (context, job, _) {
                  if (job == null || job.personaId != speaker.persona.id) {
                    return const SizedBox.shrink();
                  }
                  final cs = Theme.of(context).colorScheme;
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: cs.surfaceContainerHighest.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(
                          width: 10,
                          height: 10,
                          child: CircularProgressIndicator(strokeWidth: 1.5),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l10n.spritePanelCreating(_labelText(job.label)),
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
