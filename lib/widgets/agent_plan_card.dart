import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../agent/agent_task.dart';
import '../agent/agent_tasks.dart';
import '../l10n/app_localizations.dart';
import '../providers/chat_provider.dart';

/// The colour Task mode is shown in: the composer, the plan card and the
/// task list all use it, so a task reads as its own thing next to chat.
Color agentAccent(Brightness brightness) => brightness == Brightness.dark
    ? const Color(0xFFFFB454)
    : const Color(0xFFB45309);

/// The plan of a task: each step with its state, and how far along it is.
///
/// [running] is true while the task still works. [status] is what it is
/// doing right now ("Loading model…", "Searching…"), shown under the title.
/// With [collapsible] the steps fold away to the current one.
class AgentPlanCard extends StatefulWidget {
  final AgentPlan plan;
  final bool running;
  final Color textColor;
  final String? status;
  final String? goal;
  final bool collapsible;
  final bool finished;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry margin;

  const AgentPlanCard({
    super.key,
    required this.plan,
    required this.running,
    required this.textColor,
    this.status,
    this.goal,
    this.collapsible = false,
    this.finished = false,
    this.onTap,
    this.margin = const EdgeInsets.only(bottom: 8),
  });

  @override
  State<AgentPlanCard> createState() => _AgentPlanCardState();
}

class _AgentPlanCardState extends State<AgentPlanCard> {
  bool _open = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final accent = agentAccent(theme.brightness);
    final plan = widget.plan;
    final total = plan.steps.length;
    final done = plan.doneCount;
    final textColor = widget.textColor;
    final current = plan.current;
    final showSteps = !widget.collapsible || _open;

    final String stateLabel;
    if (widget.running) {
      stateLabel = l10n.agentWorking;
    } else if (widget.finished || done == total) {
      stateLabel = l10n.agentFinished;
    } else {
      stateLabel = l10n.agentStopped;
    }

    final card = Container(
      margin: widget.margin,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          accent.withValues(alpha: 0.10),
          theme.colorScheme.surface,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.checklist_rounded, size: 16, color: accent),
              const SizedBox(width: 6),
              Text(
                l10n.agentTaskTitle,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  stateLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$done/$total',
                style: TextStyle(
                  color: textColor.withValues(alpha: 0.6),
                  fontSize: 12,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              if (widget.collapsible) ...[
                const SizedBox(width: 4),
                Icon(
                  _open
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  size: 18,
                  color: textColor.withValues(alpha: 0.6),
                ),
              ],
            ],
          ),
          if (widget.goal != null && widget.goal!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              widget.goal!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor.withValues(alpha: 0.75),
                fontSize: 12.5,
                height: 1.3,
              ),
            ),
          ],
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: total == 0 ? 0 : done / total,
              minHeight: 4,
              color: accent,
              backgroundColor: textColor.withValues(alpha: 0.12),
            ),
          ),
          if (widget.running &&
              widget.status != null &&
              widget.status!.trim().isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              widget.status!.trim(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor.withValues(alpha: 0.6),
                fontSize: 12,
              ),
            ),
          ],
          const SizedBox(height: 6),
          if (showSteps)
            for (final step in plan.steps) _row(step, accent)
          else if (current != null)
            _row(current, accent),
        ],
      ),
    );

    final onTap = widget.collapsible
        ? () => setState(() => _open = !_open)
        : widget.onTap;
    if (onTap == null) return card;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: card,
    );
  }

  Widget _row(AgentStep step, Color accent) {
    final scheme = Theme.of(context).colorScheme;
    final textColor = widget.textColor;
    final active = step.status == AgentStepStatus.inProgress;
    final Widget mark;
    switch (step.status) {
      case AgentStepStatus.done:
        mark = Icon(Icons.check_circle_rounded, size: 16, color: accent);
      case AgentStepStatus.failed:
        mark = Icon(Icons.error_outline_rounded, size: 16, color: scheme.error);
      case AgentStepStatus.inProgress:
        mark = widget.running
            ? SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2, color: accent),
              )
            : Icon(Icons.pause_circle_outline_rounded,
                size: 16, color: textColor.withValues(alpha: 0.6));
      case AgentStepStatus.pending:
        mark = Icon(Icons.radio_button_unchecked_rounded,
            size: 16, color: textColor.withValues(alpha: 0.35));
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: SizedBox(width: 16, height: 16, child: Center(child: mark)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              step.title,
              style: TextStyle(
                color: textColor.withValues(
                    alpha: step.status == AgentStepStatus.pending ? 0.6 : 0.95),
                fontSize: 13,
                height: 1.3,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                decoration: step.status == AgentStepStatus.failed
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The running task, pinned above the messages so it stays in view while
/// the chat scrolls. Gone when no task is working.
class AgentTaskBanner extends StatelessWidget {
  const AgentTaskBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatProvider>();
    if (!chat.isSendingMessage) return const SizedBox.shrink();
    final plan = activeAgentPlan(chat.currentMessages);
    if (plan == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
      child: AgentPlanCard(
        plan: plan,
        running: true,
        status: chat.streamingStatus,
        collapsible: true,
        margin: EdgeInsets.zero,
        textColor: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

/// Lists the tasks of a chat. Resolves to the id of the message to jump to
/// when one is picked.
Future<String?> showAgentTasksSheet(
  BuildContext context,
  List<AgentTaskRecord> tasks,
) {
  final l10n = AppLocalizations.of(context);
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final scheme = Theme.of(sheetContext).colorScheme;
      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(sheetContext).size.height * 0.75,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Text(
                  l10n.agentTasksTitle,
                  style: Theme.of(sheetContext)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: tasks.length,
                  itemBuilder: (_, index) {
                    // Newest first.
                    final task = tasks[tasks.length - 1 - index];
                    return AgentPlanCard(
                      plan: task.plan,
                      running: false,
                      finished: task.finished,
                      goal: task.goal,
                      textColor: scheme.onSurface,
                      margin: const EdgeInsets.only(bottom: 10),
                      onTap: () =>
                          Navigator.of(sheetContext).pop(task.messageId),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
