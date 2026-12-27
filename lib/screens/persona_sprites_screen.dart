import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/system_prompt.dart';
import '../pro/personas/sprite_generation.dart';
import '../pro/personas/sprite_generator.dart';
import '../providers/settings_provider.dart';
import '../services/character_card_import_service.dart';
import '../utils/expression_tags.dart';
import '../utils/image_picker_helper.dart';
import 'avatar_focus_screen.dart';
import '../widgets/pro_badge.dart';
import '../widgets/sprite_job_pill.dart';

/// Expression sprites for one persona: import (images or a SillyTavern zip),
/// replace, remove, and (Pro) generate with image generation.
class PersonaSpritesScreen extends StatefulWidget {
  final String personaId;

  const PersonaSpritesScreen({super.key, required this.personaId});

  static Future<void> open(BuildContext context, SystemPrompt persona) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PersonaSpritesScreen(personaId: persona.id),
      ),
    );
  }

  @override
  State<PersonaSpritesScreen> createState() => _PersonaSpritesScreenState();
}

class _PersonaSpritesScreenState extends State<PersonaSpritesScreen> {
  bool _busy = false;

  SystemPrompt? _persona(BuildContext context, {bool listen = true}) {
    final settings = listen
        ? context.watch<SettingsProvider>().settings
        : context.read<SettingsProvider>().settings;
    for (final p in settings.savedSystemPrompts ?? const <SystemPrompt>[]) {
      if (p.id == widget.personaId) return p;
    }
    return null;
  }

  void _save(SystemPrompt persona, Map<String, String> sprites) {
    context
        .read<SettingsProvider>()
        .updateSavedSystemPrompt(persona.withActiveSprites(sprites));
  }

  /// Zoom and position used when a sprite is the round message avatar, set
  /// on the neutral sprite so the face fills the circle.
  Future<void> _editAvatarFraming(SystemPrompt persona) async {
    final path = ImagePickerHelper.resolveImagePathSync(
      spriteForExpression(persona.activeSprites, 'neutral'),
    );
    if (path == null) return;
    final focus = await AvatarFocusScreen.open(
      context,
      imagePath: path,
      initialAlignment: Alignment(
        (persona.spriteFocusX ?? 0).clamp(-1.0, 1.0),
        (persona.spriteFocusY ?? -0.8).clamp(-1.0, 1.0),
      ),
      initialScale: (persona.spriteFocusScale ?? 1.0).clamp(1.0, 3.5),
    );
    if (focus == null || !mounted) return;
    final live = _persona(context, listen: false) ?? persona;
    context.read<SettingsProvider>().updateSavedSystemPrompt(
          live.copyWith(
            spriteFocusX: focus.x,
            spriteFocusY: focus.y,
            spriteFocusScale: focus.scale,
          ),
        );
  }

  /// Puts an outfit on (null = the default set).
  void _wear(SystemPrompt persona, String? outfitId) {
    final live = _persona(context, listen: false) ?? persona;
    context.read<SettingsProvider>().updateSavedSystemPrompt(
          outfitId == null
              ? live.copyWith(clearActiveOutfit: true)
              : live.copyWith(activeOutfitId: outfitId),
        );
  }

  Future<void> _deleteOutfit(PersonaOutfit outfit) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l10n.personaOutfitDeleteConfirm(outfit.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.personaOutfitDelete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final live = _persona(context, listen: false);
    if (live == null) return;
    context.read<SettingsProvider>().updateSavedSystemPrompt(live.copyWith(
          outfits: [
            for (final o in live.outfits ?? const <PersonaOutfit>[])
              if (o.id != outfit.id) o,
          ],
          clearActiveOutfit: live.activeOutfitId == outfit.id,
        ));
    await CharacterCardImportService.deleteSpriteFiles(outfit.sprites.values);
  }

  /// Opens the photo picker. iOS fails the whole pick when it cannot load
  /// the chosen photo (still in iCloud, or a format it cannot convert);
  /// that used to surface as an unhandled error report.
  Future<PlatformFile?> _pickPicture() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final picked = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: false,
      );
      return picked?.files.firstOrNull;
    } on PlatformException catch (e) {
      debugPrint('Sprite picture pick failed: ${e.code} ${e.message}');
      messenger.showSnackBar(const SnackBar(
        content: Text(
          "Couldn't load that picture. If it is in iCloud, open it in "
          'Photos first so it downloads, then try again.',
        ),
      ));
      return null;
    }
  }

  /// Picks a picture for the scene behind this persona's chats.
  Future<void> _pickScene(SystemPrompt persona) async {
    final file = await _pickPicture();
    if (file == null) return;
    final bytes = file.bytes ??
        (file.path != null ? await File(file.path!).readAsBytes() : null);
    if (bytes == null || !mounted) return;
    final rel = await CharacterCardImportService.saveSpriteBytes(
      persona.id,
      'scene',
      bytes,
      ext: (file.extension ?? 'png').toLowerCase(),
    );
    if (!mounted) return;
    final live = _persona(context, listen: false) ?? persona;
    final old = live.sceneBackgroundPath;
    context
        .read<SettingsProvider>()
        .updateSavedSystemPrompt(live.copyWith(sceneBackgroundPath: rel));
    if (old != null) {
      await CharacterCardImportService.deleteSpriteFiles([old]);
    }
  }

  Future<void> _removeScene(SystemPrompt persona) async {
    final live = _persona(context, listen: false) ?? persona;
    final old = live.sceneBackgroundPath;
    if (old == null) return;
    context
        .read<SettingsProvider>()
        .updateSavedSystemPrompt(live.copyWith(clearSceneBackground: true));
    await CharacterCardImportService.deleteSpriteFiles([old]);
  }

  Future<void> _import() async {
    final persona = _persona(context, listen: false);
    if (persona == null) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final result =
          await CharacterCardImportService.pickAndImportSprites(persona);
      if (result == null || !mounted) return;
      final live = _persona(context, listen: false) ?? persona;
      final replaced = [
        for (final e in (live.activeSprites ?? {}).entries)
          if (result.sprites[e.key] != e.value) e.value,
      ];
      _save(live, result.sprites);
      await CharacterCardImportService.deleteSpriteFiles(replaced);
      final parts = [l10n.personaExpressionsImported(result.added)];
      if (result.unmatched.isNotEmpty) {
        parts.add(l10n
            .personaExpressionsUnmatched(result.unmatched.take(5).join(', ')));
      }
      messenger.showSnackBar(SnackBar(content: Text(parts.join('\n'))));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _replace(String label) async {
    final persona = _persona(context, listen: false);
    if (persona == null) return;
    final file = await _pickPicture();
    if (file == null) return;
    final bytes = file.bytes ??
        (file.path != null ? await File(file.path!).readAsBytes() : null);
    if (bytes == null || !mounted) return;
    final ext = (file.extension ?? 'png').toLowerCase();
    final rel = await CharacterCardImportService.saveSpriteBytes(
      persona.id,
      label,
      bytes,
      ext: ext,
      outfitId: persona.activeOutfit?.id,
    );
    if (!mounted) return;
    final live = _persona(context, listen: false) ?? persona;
    final old = live.activeSprites?[label];
    _save(live, {...?live.activeSprites, label: rel});
    if (old != null) await CharacterCardImportService.deleteSpriteFiles([old]);
  }

  Future<void> _remove(String label) async {
    final persona = _persona(context, listen: false);
    final old = persona?.activeSprites?[label];
    if (persona == null || old == null) return;
    final next = Map<String, String>.from(persona.activeSprites!)
      ..remove(label);
    _save(persona, next);
    await CharacterCardImportService.deleteSpriteFiles([old]);
  }

  Future<void> _removeAll() async {
    final persona = _persona(context, listen: false);
    if (persona == null || !persona.hasExpressionSprites) return;
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l10n.personaExpressionsRemoveAllConfirm(persona.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.personaExpressionsRemoveAll),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final old = persona.activeSprites!.values.toList();
    _save(persona, const {});
    await CharacterCardImportService.deleteSpriteFiles(old);
  }

  /// A missing expression: choose a picture for it, or generate it.
  void _showMissingActions(SystemPrompt persona, String label) {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.personaSceneChoose),
              onTap: () {
                Navigator.pop(ctx);
                _replace(label);
              },
            ),
            if (ProSpriteGeneration.offered)
              ListTile(
                leading: const Icon(Icons.auto_awesome_outlined),
                title: Text(l10n.spriteGenerateButton),
                trailing: ProSpriteGeneration.locked
                    ? const ProBadge(compact: true)
                    : null,
                onTap: () {
                  Navigator.pop(ctx);
                  ProSpriteGeneration.generateSingle(context, persona, label);
                },
              ),
          ],
        ),
      ),
    );
  }

  /// Opens an expression full screen, with the others a swipe away.
  void _openViewer(SystemPrompt persona, List<String> labels, String label) {
    showDialog<void>(
      context: context,
      useSafeArea: false,
      builder: (_) => _SpriteViewer(
        personaId: persona.id,
        labels: labels,
        initialLabel: label,
        onReplace: _replace,
        onRemove: _remove,
        onRegenerate: (l) {
          final live = _persona(context, listen: false);
          if (live != null) {
            ProSpriteGeneration.generateSingle(context, live, l,
                editPrompt: true);
          }
        },
      ),
    );
  }

  Widget _sectionTitle(String title, {String? trailing}) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          if (trailing != null)
            Text(
              trailing,
              style: theme.textTheme.labelLarge
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
        ],
      ),
    );
  }

  /// The wardrobe: the default set, each outfit, and a card to add one.
  Widget _outfitRow(SystemPrompt persona, AppLocalizations l10n) {
    String? thumbOf(Map<String, String>? sprites) =>
        ImagePickerHelper.resolveImagePathSync(
            spriteForExpression(sprites, 'neutral'));
    final cards = <Widget>[
      _OutfitCard(
        name: l10n.personaOutfitDefault,
        // Before any sprite exists, the avatar stands in.
        imagePath: thumbOf(persona.expressionSprites) ??
            ImagePickerHelper.resolveImagePathSync(persona.avatarPath),
        selected: persona.activeOutfit == null,
        onTap: () => _wear(persona, null),
      ),
      for (final o in persona.outfits ?? const <PersonaOutfit>[])
        _OutfitCard(
          name: o.name,
          imagePath: thumbOf(o.sprites),
          selected: persona.activeOutfit?.id == o.id,
          onTap: () => _wear(persona, o.id),
        ),
      if (ProSpriteGeneration.offered)
        _OutfitCard(
          name: l10n.personaOutfitNew,
          icon: Icons.add_rounded,
          locked: ProSpriteGeneration.locked,
          onTap: () => ProSpriteGeneration.openNewOutfit(context, persona),
        ),
    ];
    return SizedBox(
      height: _OutfitCard.height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cards.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) => cards[i],
      ),
    );
  }

  /// Scene and message-avatar framing, one row each.
  Widget _lookCard(
    SystemPrompt persona,
    AppLocalizations l10n,
    ColorScheme cs,
    bool hasSprites,
  ) {
    final scene =
        ImagePickerHelper.resolveImagePathSync(persona.sceneBackgroundPath);
    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 40,
                    height: 52,
                    child: scene != null
                        ? Image.file(
                            File(scene),
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.broken_image_outlined),
                          )
                        : ColoredBox(
                            color: cs.surfaceContainerHighest,
                            child: Icon(Icons.landscape_outlined,
                                size: 20, color: cs.onSurfaceVariant),
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.personaSceneTitle,
                          style: Theme.of(context).textTheme.titleSmall),
                      Text(
                        l10n.personaSceneShort,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: l10n.personaSceneChoose,
                  icon: const Icon(Icons.photo_library_outlined),
                  onPressed: () => _pickScene(persona),
                ),
                if (ProSpriteGeneration.offered)
                  IconButton(
                    tooltip: l10n.personaSceneGenerateTitle,
                    icon: const Icon(Icons.auto_awesome_outlined),
                    onPressed: () => ProSpriteGeneration.openSceneGenerator(
                        context, persona),
                  ),
                if (scene != null)
                  IconButton(
                    tooltip: l10n.personaExpressionsRemove,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _removeScene(persona),
                  ),
              ],
            ),
          ),
          if (hasSprites) ...[
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.center_focus_strong_outlined),
              title: Text(l10n.personaExpressionsAvatarFraming),
              subtitle: Text(l10n.personaExpressionsAvatarFramingHelp),
              trailing: const Icon(Icons.chevron_right),
              onTap: _busy ? null : () => _editAvatarFraming(persona),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final persona = _persona(context);
    if (persona == null) {
      return Scaffold(appBar: AppBar());
    }
    final sprites = persona.activeSprites ?? const <String, String>{};
    final cs = Theme.of(context).colorScheme;
    // Sprites the persona has first, then the rest of the labels.
    final have = [
      for (final l in kExpressionLabels)
        if (sprites.containsKey(l)) l,
    ];
    final labels = [
      ...have,
      for (final l in kExpressionLabels)
        if (!sprites.containsKey(l)) l,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Shrinks before the buttons beside it are pushed off screen
            // (narrow phones, large text).
            Flexible(
              child: Text(
                l10n.personaExpressionsTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: l10n.personaExpressionsAbout,
            icon: const Icon(Icons.info_outline),
            onPressed: () => showDialog<void>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(l10n.personaExpressionsTitle),
                content: Text(l10n.personaExpressionsSubtitle),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(MaterialLocalizations.of(ctx).okButtonLabel),
                  ),
                ],
              ),
            ),
          ),
          if (persona.activeOutfit != null)
            IconButton(
              tooltip: l10n.personaOutfitDelete,
              icon: const Icon(Icons.delete_outline),
              onPressed:
                  _busy ? null : () => _deleteOutfit(persona.activeOutfit!),
            )
          else if (sprites.isNotEmpty)
            IconButton(
              tooltip: l10n.personaExpressionsRemoveAll,
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: _busy ? null : _removeAll,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          ValueListenableBuilder<SpriteBatchState?>(
            valueListenable: ProSpriteJobs.state,
            builder: (context, batch, _) {
              if (batch == null ||
                  !batch.running ||
                  batch.personaId != persona.id) {
                return const SizedBox.shrink();
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(spriteBatchLabel(l10n, batch)),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(value: batch.progress),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton.icon(
                        onPressed: () => ProSpriteJobs.cancel(
                            context.read<SettingsProvider>()),
                        icon: const Icon(Icons.stop_circle_outlined, size: 18),
                        label: Text(l10n.spriteJobsStop),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          // Which set the character wears. Everything below edits that set.
          _sectionTitle(l10n.personaOutfitsTitle),
          _outfitRow(persona, l10n),
          const SizedBox(height: 20),
          // Above the grid: 28 cells would push it out of sight.
          _sectionTitle(l10n.personaLookTitle),
          _lookCard(persona, l10n, cs, sprites.isNotEmpty),
          const SizedBox(height: 20),
          _sectionTitle(
            l10n.personaExpressionsTitle,
            trailing: l10n.personaExpressionsCountOf(
                have.length, kExpressionLabels.length),
          ),
          Row(
            children: [
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: _busy ? null : _import,
                  icon: _busy
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.file_upload_outlined),
                  label: Text(
                    l10n.personaExpressionsImport,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              if (ProSpriteGeneration.offered) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () =>
                        ProSpriteGeneration.openGenerate(context, persona),
                    icon: const Icon(Icons.auto_awesome_outlined),
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            l10n.spriteGenerateButton,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (ProSpriteGeneration.locked) ...[
                          const SizedBox(width: 6),
                          const ProBadge(compact: true),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 120,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.72,
            ),
            itemCount: labels.length,
            itemBuilder: (context, i) {
              final label = labels[i];
              final path =
                  ImagePickerHelper.resolveImagePathSync(sprites[label]);
              return _SpriteCell(
                label: label,
                path: path,
                missingText: l10n.personaExpressionsMissing,
                onTap: () => path != null
                    ? _openViewer(persona, have, label)
                    : _showMissingActions(persona, label),
              );
            },
          ),
        ],
      ),
    );
  }
}

String _capitalized(String label) =>
    label.isEmpty ? label : label[0].toUpperCase() + label.substring(1);

/// One outfit in the wardrobe row: a thumbnail (or an icon) and its name.
class _OutfitCard extends StatelessWidget {
  final String name;
  final String? imagePath;
  final IconData? icon;
  final bool selected;
  final bool locked;
  final VoidCallback onTap;

  static const double height = 126;

  const _OutfitCard({
    required this.name,
    required this.onTap,
    this.imagePath,
    this.icon,
    this.selected = false,
    this.locked = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: name,
      child: GestureDetector(
        // The name under the picture is part of the target too.
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 78,
          child: Column(
            children: [
              Material(
                color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: selected ? cs.primary : cs.outlineVariant,
                    width: selected ? 2 : 1,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onTap,
                  child: SizedBox(
                    width: 78,
                    height: 98,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (imagePath != null)
                          Image.file(
                            File(imagePath!),
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                            cacheWidth: 240,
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
                ),
              ),
              const SizedBox(height: 6),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: selected ? FontWeight.w700 : null,
                      color: selected ? cs.primary : null,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SpriteCell extends StatelessWidget {
  final String label;
  final String? path;
  final String missingText;
  final VoidCallback onTap;

  const _SpriteCell({
    required this.label,
    required this.path,
    required this.missingText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    // The box is drawn by this Material itself. (An Ink decoration is drawn
    // by a Material further up and can be left behind, out of place, when
    // the list above changes height.)
    return Material(
      color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: path != null
              ? cs.primary.withValues(alpha: 0.4)
              : cs.outlineVariant,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              child: path != null
                  ? Padding(
                      padding: const EdgeInsets.all(4),
                      child: Image.file(
                        File(path!),
                        key: ValueKey(path),
                        fit: BoxFit.contain,
                        cacheWidth: 300,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.broken_image_outlined),
                      ),
                    )
                  : Center(
                      child: Text(
                        missingText,
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
              child: Text(
                label,
                maxLines: 1,
                style: Theme.of(context).textTheme.labelMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// An expression shown large: pinch to zoom, swipe to the next one, and
/// replace, regenerate or remove it from here.
class _SpriteViewer extends StatefulWidget {
  final String personaId;
  final List<String> labels;
  final String initialLabel;
  final void Function(String label) onReplace;
  final void Function(String label) onRemove;
  final void Function(String label) onRegenerate;

  const _SpriteViewer({
    required this.personaId,
    required this.labels,
    required this.initialLabel,
    required this.onReplace,
    required this.onRemove,
    required this.onRegenerate,
  });

  @override
  State<_SpriteViewer> createState() => _SpriteViewerState();
}

class _SpriteViewerState extends State<_SpriteViewer> {
  late int _index = widget.labels
      .indexOf(widget.initialLabel)
      .clamp(0, widget.labels.length - 1);
  late final PageController _pages = PageController(initialPage: _index);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _act(void Function(String label) action) {
    final label = widget.labels[_index];
    Navigator.of(context).pop();
    action(label);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsProvider>().settings;
    SystemPrompt? persona;
    for (final p in settings.savedSystemPrompts ?? const <SystemPrompt>[]) {
      if (p.id == widget.personaId) persona = p;
    }
    final sprites = persona?.activeSprites ?? const <String, String>{};
    final label = widget.labels[_index];
    const onDark = Colors.white;

    return Dialog.fullscreen(
      backgroundColor: const Color(0xFF101014),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 16, 4),
              child: Row(
                children: [
                  IconButton(
                    tooltip: MaterialLocalizations.of(context).closeButtonLabel,
                    icon: const Icon(Icons.close, color: onDark),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: Text(
                      _capitalized(label),
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: onDark),
                    ),
                  ),
                  Text(
                    '${_index + 1} / ${widget.labels.length}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pages,
                itemCount: widget.labels.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) {
                  final path = ImagePickerHelper.resolveImagePathSync(
                      sprites[widget.labels[i]]);
                  if (path == null) {
                    return const Center(
                      child: Icon(Icons.broken_image_outlined,
                          color: Colors.white54, size: 40),
                    );
                  }
                  return InteractiveViewer(
                    maxScale: 5,
                    child: Center(
                      child: Image.file(
                        File(path),
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(
                            Icons.broken_image_outlined,
                            color: Colors.white54),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: onDark),
                    onPressed: () => _act(widget.onReplace),
                    icon: const Icon(Icons.photo_library_outlined, size: 18),
                    label: Text(l10n.personaExpressionsReplace),
                  ),
                  if (ProSpriteGeneration.offered)
                    TextButton.icon(
                      style: TextButton.styleFrom(foregroundColor: onDark),
                      key: const ValueKey('spriteViewerRegenerate'),
                      onPressed: () => _act(widget.onRegenerate),
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: Text(l10n.regenerate),
                    ),
                  TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: onDark),
                    onPressed: () => _act(widget.onRemove),
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: Text(l10n.personaExpressionsRemove),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
