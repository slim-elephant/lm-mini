import 'dart:io';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/system_prompt.dart';
import '../pro/personas/sprite_generation.dart';
import '../utils/expression_tags.dart';
import '../utils/image_picker_helper.dart';
import 'pro_badge.dart';

/// The chip that says what just happened to a character's outfit in this
/// chat: it changed (with Undo), or the story asked for one it doesn't
/// have (with Create).
class ChatOutfitNotice extends StatelessWidget {
  /// `{type: 'changed'|'wants', name, description, started}`.
  final Map<String, dynamic> notice;
  final String personaName;
  final VoidCallback onUndo;
  final VoidCallback onCreate;
  final VoidCallback onDismiss;

  const ChatOutfitNotice({
    super.key,
    required this.notice,
    required this.personaName,
    required this.onUndo,
    required this.onCreate,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final wants = notice['type'] == 'wants';
    final name = (notice['name'] as String?)?.trim() ?? '';
    final started = notice['started'] == true;
    final String text;
    if (!wants) {
      text = name.isEmpty
          ? l10n.chatOutfitChangedDefault
          : l10n.chatOutfitChanged(name);
    } else {
      text = started
          ? l10n.chatOutfitCreating(name)
          : l10n.chatOutfitWants(personaName, name);
    }
    return Material(
      elevation: 4,
      color: cs.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(22),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 2, 2, 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.checkroom_rounded, size: 18, color: cs.primary),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            if (!wants)
              TextButton(
                onPressed: onUndo,
                child: Text(l10n.chatOutfitUndo),
              )
            else if (!started && ProSpriteGeneration.offered)
              TextButton(
                onPressed: onCreate,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l10n.chatOutfitCreate),
                    if (ProSpriteGeneration.locked) ...[
                      const SizedBox(width: 6),
                      const ProBadge(compact: true),
                    ],
                  ],
                ),
              )
            else
              const SizedBox(width: 6),
            IconButton(
              visualDensity: VisualDensity.compact,
              tooltip: MaterialLocalizations.of(context).closeButtonLabel,
              icon: const Icon(Icons.close, size: 18),
              onPressed: onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens the wardrobe for a character in this chat: a row of its outfits to
/// tap. [persona] must be dressed as it is in the chat, so the outfit being
/// worn is marked. [onPick] gets an outfit id, or null for the default set.
Future<void> showChatWardrobeSheet(
  BuildContext context, {
  required SystemPrompt persona,
  required void Function(String? outfitId) onPick,
}) {
  final l10n = AppLocalizations.of(context);
  String? thumb(Map<String, String>? sprites) =>
      ImagePickerHelper.resolveImagePathSync(
          spriteForExpression(sprites, 'neutral'));
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      final cs = Theme.of(sheetContext).colorScheme;
      Widget card({
        required String name,
        String? imagePath,
        IconData? icon,
        bool selected = false,
        bool locked = false,
        required VoidCallback onTap,
      }) =>
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: SizedBox(
              width: 84,
              child: Column(
                children: [
                  Container(
                    width: 84,
                    height: 108,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected ? cs.primary : cs.outlineVariant,
                        width: selected ? 2 : 1,
                      ),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (imagePath != null)
                          Image.file(
                            File(imagePath),
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                            cacheWidth: 260,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.broken_image_outlined),
                          )
                        else
                          Icon(icon ?? Icons.person_outline_rounded,
                              size: 28, color: cs.onSurfaceVariant),
                        if (locked)
                          const Positioned(
                            top: 6,
                            right: 6,
                            child: ProBadge(compact: true),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(sheetContext)
                        .textTheme
                        .labelMedium
                        ?.copyWith(
                          fontWeight: selected ? FontWeight.w700 : null,
                          color: selected ? cs.primary : null,
                        ),
                  ),
                ],
              ),
            ),
          );

      final cards = <Widget>[
        card(
          name: l10n.personaOutfitDefault,
          imagePath: thumb(persona.expressionSprites) ??
              ImagePickerHelper.resolveImagePathSync(persona.avatarPath),
          selected: persona.activeOutfit == null,
          onTap: () {
            Navigator.pop(sheetContext);
            onPick(null);
          },
        ),
        for (final o in persona.outfits ?? const <PersonaOutfit>[])
          card(
            name: o.name,
            imagePath: thumb(o.sprites),
            selected: persona.activeOutfit?.id == o.id,
            onTap: () {
              Navigator.pop(sheetContext);
              onPick(o.id);
            },
          ),
        if (ProSpriteGeneration.offered)
          card(
            name: l10n.personaOutfitNew,
            icon: Icons.add_rounded,
            locked: ProSpriteGeneration.locked,
            onTap: () {
              Navigator.pop(sheetContext);
              ProSpriteGeneration.openNewOutfit(context, persona);
            },
          ),
      ];
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.chatWardrobeTitle(persona.name),
                style: Theme.of(sheetContext).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 136,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: cards.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (_, i) => cards[i],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
