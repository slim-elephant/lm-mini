import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/system_prompt.dart';
import '../providers/settings_provider.dart';
import '../utils/image_picker_helper.dart';

/// Lets the user put their personas in the order they want on the home
/// screen: a list with drag handles. Each move is saved at once.
class PersonaReorderSheet extends StatelessWidget {
  const PersonaReorderSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        useSafeArea: true,
        builder: (_) => const PersonaReorderSheet(),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sp = context.watch<SettingsProvider>();
    final personas = [
      for (final p in sp.settings.savedSystemPrompts ?? const <SystemPrompt>[])
        if (p.isPersona) p,
    ];
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 8, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.personaReorderTitle,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              l10n.personaReorderHelp,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
          Flexible(
            child: ReorderableListView.builder(
              shrinkWrap: true,
              buildDefaultDragHandles: false,
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: personas.length,
              onReorder: (from, to) {
                final ids = [for (final p in personas) p.id];
                if (to > from) to -= 1;
                ids.insert(to, ids.removeAt(from));
                context.read<SettingsProvider>().reorderPersonas(ids);
              },
              itemBuilder: (context, i) {
                final p = personas[i];
                final color = p.color != null
                    ? Color(p.color!)
                    : theme.colorScheme.primary;
                final avatar = p.avatarPath != null
                    ? ImagePickerHelper.resolveImagePathSync(p.avatarPath!)
                    : null;
                return ListTile(
                  key: ValueKey('personaReorder_${p.id}'),
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: color.withValues(alpha: 0.18),
                    backgroundImage:
                        avatar != null ? FileImage(File(avatar)) : null,
                    child: avatar == null
                        ? Text(
                            p.name.isEmpty ? '?' : p.name[0].toUpperCase(),
                            style: TextStyle(
                                color: color, fontWeight: FontWeight.w600),
                          )
                        : null,
                  ),
                  title: Text(p.name,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  trailing: ReorderableDragStartListener(
                    index: i,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Icon(Icons.drag_handle_rounded,
                          color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
