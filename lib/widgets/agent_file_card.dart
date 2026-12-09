import 'dart:io';

import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';

import '../agent/agent_files.dart';
import '../l10n/app_localizations.dart';
import '../utils/share_helper.dart';

/// A file a task made, shown under its answer: tap to open, or share it.
class AgentFileCard extends StatefulWidget {
  final String name;
  final Color textColor;

  const AgentFileCard({super.key, required this.name, required this.textColor});

  @override
  State<AgentFileCard> createState() => _AgentFileCardState();
}

class _AgentFileCardState extends State<AgentFileCard> {
  File? _file;
  int? _bytes;
  bool _missing = false;

  @override
  void initState() {
    super.initState();
    _resolve();
  }

  @override
  void didUpdateWidget(AgentFileCard old) {
    super.didUpdateWidget(old);
    if (old.name != widget.name) _resolve();
  }

  Future<void> _resolve() async {
    final file = await agentFile(widget.name);
    final exists = await file.exists();
    final bytes = exists ? await file.length() : null;
    if (!mounted) return;
    setState(() {
      _file = file;
      _bytes = bytes;
      _missing = !exists;
    });
  }

  bool get _isSheet => widget.name.toLowerCase().endsWith('.xlsx');

  String get _sizeLabel {
    final bytes = _bytes;
    if (bytes == null) return '';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  Future<void> _open() async {
    final file = _file;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (file == null || _missing) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.fileNotFound)));
      return;
    }
    final result = await OpenFile.open(
      file.path,
      type: _isSheet
          ? 'application/vnd.openxmlformats-officedocument.'
              'spreadsheetml.sheet'
          : 'application/pdf',
    );
    if (result.type != ResultType.done && mounted) {
      messenger.showSnackBar(
          SnackBar(content: Text(l10n.couldNotOpenFile(result.message))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The card has its own surface, so it reads the same in a bubble, in
    // the full-width look and over a chat background picture.
    final scheme = Theme.of(context).colorScheme;
    final textColor = scheme.onSurface;
    final color = _isSheet ? const Color(0xFF22A565) : const Color(0xFFE5484D);
    final dot = widget.name.lastIndexOf('.');
    final extension =
        dot < 0 ? '' : widget.name.substring(dot + 1).toUpperCase();
    final detail = _missing
        ? l10n.fileNotFound
        : [extension, _sizeLabel].where((s) => s.isNotEmpty).join(' · ');

    return Opacity(
      opacity: _missing ? 0.55 : 1,
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Material(
          color: Color.alphaBlend(
              textColor.withValues(alpha: 0.05), scheme.surface),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: textColor.withValues(alpha: 0.14)),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: _open,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(
                      _isSheet
                          ? Icons.table_chart_rounded
                          : Icons.picture_as_pdf_rounded,
                      size: 20,
                      color: color,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (detail.isNotEmpty)
                          Text(
                            detail,
                            style: TextStyle(
                              color: textColor.withValues(alpha: 0.6),
                              fontSize: 11.5,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (!_missing && _file != null)
                    Builder(
                      builder: (anchor) => IconButton(
                        tooltip: l10n.share,
                        visualDensity: VisualDensity.compact,
                        icon: Icon(Icons.ios_share_rounded,
                            size: 19, color: textColor.withValues(alpha: 0.7)),
                        onPressed: () =>
                            shareFileFromContext(anchor, _file!.path),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
