import 'package:lm_mini/utils/safe_launch.dart';
import 'package:flutter/material.dart';

import '../agent/agent_browser.dart';
import '../l10n/app_localizations.dart';
import 'agent_browser_window.dart';
import 'agent_plan_card.dart' show agentAccent;

/// What a task did in its browser, kept with its answer: one line saying
/// how many pages it visited, opening to every step. A page step opens
/// that page in the user's own browser.
class AgentBrowseTrail extends StatefulWidget {
  final List<AgentBrowserStep> steps;
  final Color textColor;

  const AgentBrowseTrail({
    super.key,
    required this.steps,
    required this.textColor,
  });

  @override
  State<AgentBrowseTrail> createState() => _AgentBrowseTrailState();
}

class _AgentBrowseTrailState extends State<AgentBrowseTrail> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final accent = agentAccent(theme.brightness);
    final textColor = widget.textColor;
    final steps = widget.steps;
    final pages =
        steps.where((s) => s.kind == AgentBrowserStepKind.open).toList();
    final sites = <String>[];
    for (final page in pages) {
      final site = agentBrowserSite(page.detail);
      if (site.isNotEmpty && !sites.contains(site)) sites.add(site);
    }
    final summary = pages.isEmpty
        ? l10n.agentBrowsedActions(steps.length)
        : l10n.agentBrowsedPages(pages.length);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.public_rounded, size: 15, color: accent),
                  const SizedBox(width: 6),
                  Text(
                    summary,
                    style: TextStyle(
                      color: textColor.withValues(alpha: 0.9),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (sites.isNotEmpty) ...[
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        sites.join(', '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: textColor.withValues(alpha: 0.55),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(width: 2),
                  Icon(
                    _open
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 17,
                    color: textColor.withValues(alpha: 0.55),
                  ),
                ],
              ),
            ),
          ),
          if (_open)
            Container(
              margin: const EdgeInsets.only(top: 2, left: 6),
              padding: const EdgeInsets.only(left: 10),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                      color: accent.withValues(alpha: 0.45), width: 2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [for (final step in steps) _row(l10n, step, accent)],
              ),
            ),
        ],
      ),
    );
  }

  Widget _row(AppLocalizations l10n, AgentBrowserStep step, Color accent) {
    final textColor = widget.textColor;
    final isPage = step.kind == AgentBrowserStepKind.open;
    final uri = isPage ? Uri.tryParse(step.detail) : null;
    final canOpen = uri != null && uri.scheme.startsWith('http');
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            agentBrowserStepIcon(step.kind),
            size: 14,
            color: isPage ? accent : textColor.withValues(alpha: 0.55),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              agentBrowserStepLabel(l10n, step),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor.withValues(alpha: isPage ? 0.9 : 0.7),
                fontSize: 12.5,
                fontWeight: isPage ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          if (canOpen) ...[
            const SizedBox(width: 4),
            Icon(Icons.open_in_new_rounded,
                size: 12, color: textColor.withValues(alpha: 0.45)),
          ],
        ],
      ),
    );
    if (!canOpen) return row;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => safeLaunchUrl(uri, mode: LaunchMode.externalApplication),
      child: row,
    );
  }
}
