import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';
import '../utils/sprite_prompts.dart';

/// Settings → Image Generation → Expression prompts: the instructions used
/// to generate a character's expressions, poses and outfits. Each box shows
/// the built-in prompt until the user writes their own; clearing a box goes
/// back to the built-in one.
class SpritePromptSettingsScreen extends StatefulWidget {
  const SpritePromptSettingsScreen({super.key});

  @override
  State<SpritePromptSettingsScreen> createState() =>
      _SpritePromptSettingsScreenState();
}

class _SpritePromptSettingsScreenState
    extends State<SpritePromptSettingsScreen> {
  final Map<SpritePromptKind, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    final overrides =
        context.read<SettingsProvider>().settings.spritePromptOverrides;
    for (final kind in SpritePromptKind.values) {
      _controllers[kind] =
          TextEditingController(text: spritePromptTemplate(kind, overrides));
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// Saves [text] for [kind]. Text equal to the built-in prompt, or empty,
  /// is stored as "no override" so later improvements to it still apply.
  void _save(SpritePromptKind kind, String text) {
    final sp = context.read<SettingsProvider>();
    final next = Map<String, String>.from(sp.settings.spritePromptOverrides);
    final value = text.trim();
    if (value.isEmpty || value == kDefaultSpritePrompts[kind]) {
      next.remove(kind.key);
    } else {
      next[kind.key] = value;
    }
    sp.updateSettings(sp.settings.copyWith(spritePromptOverrides: next));
  }

  void _reset(SpritePromptKind kind) {
    _controllers[kind]!.text = kDefaultSpritePrompts[kind]!;
    _save(kind, '');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final overrides =
        context.watch<SettingsProvider>().settings.spritePromptOverrides;
    final labels = {
      SpritePromptKind.face: l10n.spritePromptFace,
      SpritePromptKind.pose: l10n.spritePromptPose,
      SpritePromptKind.freePose: l10n.spritePromptFreePose,
      SpritePromptKind.portrait: l10n.spritePromptPortrait,
      SpritePromptKind.outfit: l10n.spritePromptOutfit,
      SpritePromptKind.outfitPose: l10n.spritePromptOutfitPose,
      SpritePromptKind.description: l10n.spritePromptDescription,
    };
    return Scaffold(
      appBar: AppBar(title: Text(l10n.spritePromptsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.spritePromptsHelp,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          for (final entry in labels.entries) ...[
            TextField(
              key: ValueKey('spritePrompt_${entry.key.key}'),
              controller: _controllers[entry.key],
              minLines: 2,
              maxLines: 6,
              maxLength: 600,
              decoration: InputDecoration(
                labelText: entry.value,
                border: const OutlineInputBorder(),
              ),
              onChanged: (v) {
                _save(entry.key, v);
                setState(() {});
              },
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: overrides.containsKey(entry.key.key)
                    ? () => _reset(entry.key)
                    : null,
                child: Text(l10n.resetToDefault),
              ),
            ),
            const SizedBox(height: 4),
          ],
        ],
      ),
    );
  }
}
