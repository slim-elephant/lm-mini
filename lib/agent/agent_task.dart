/// Task mode: the model works on a goal over many tool calls instead of
/// answering in one reply. It keeps a short plan the chat shows as it goes.
library;

import 'dart:convert';

/// Name of the tool the model reports its plan and progress with.
const String kAgentPlanTool = 'update_plan';

/// Tool calls one task may make before it has to answer.
const int kAgentMaxToolLoops = 40;

/// How often a task may call the same tool. A normal chat stops at 3, which
/// a task passes on its plan updates alone.
const int kAgentToolRepeatLimit = 30;

/// Added to the system prompt while Task mode is on.
const String kAgentSystemInstruction = '''
You are in Task mode. Work on the user's goal by yourself, step by step, using your tools, until it is done.

How to work:
1. Start by calling $kAgentPlanTool with 3 to 7 short steps.
2. Do one step at a time. Call $kAgentPlanTool again whenever a step starts or finishes, always sending the full list of steps with their current status.
3. Get facts from your tools. Never make up prices, dates, links or numbers.
4. If a tool fails, try once more in a different way. If it still fails, mark the step failed and carry on with what you have.
5. Do not ask the user questions unless you cannot continue without an answer.
6. When the result is a comparison, a list of options or a plan with many items, save it with create_spreadsheet. When the user asks for a document or a report, save it with create_pdf. Make a file once, at the end, when you have all the facts.
7. When every step is done or failed, write the final result: the answer first, then the details, then the sources you used.''';

enum AgentStepStatus { pending, inProgress, done, failed }

class AgentStep {
  final String title;
  final AgentStepStatus status;

  const AgentStep(this.title, this.status);
}

/// The plan as the model last reported it.
class AgentPlan {
  final List<AgentStep> steps;

  const AgentPlan(this.steps);

  int get doneCount =>
      steps.where((s) => s.status == AgentStepStatus.done).length;

  /// The step being worked on, if any.
  AgentStep? get current {
    for (final step in steps) {
      if (step.status == AgentStepStatus.inProgress) return step;
    }
    return null;
  }

  /// The plan of a task that ended with its answer: steps the model never
  /// closed count as done, failed ones stay failed.
  AgentPlan finished() => AgentPlan([
        for (final step in steps)
          AgentStep(
            step.title,
            step.status == AgentStepStatus.failed
                ? AgentStepStatus.failed
                : AgentStepStatus.done,
          ),
      ]);

  /// Reads the arguments of an `update_plan` call. Small models send the
  /// steps as plain strings, or under another key; all of those are read.
  /// Null when there is no usable step.
  static AgentPlan? fromArguments(Map<String, dynamic> arguments) {
    final raw = arguments['steps'] ?? arguments['plan'] ?? arguments['tasks'];
    if (raw is! List) return null;
    final steps = <AgentStep>[];
    for (final entry in raw) {
      if (entry is String) {
        if (entry.trim().isNotEmpty) {
          steps.add(AgentStep(entry.trim(), AgentStepStatus.pending));
        }
        continue;
      }
      if (entry is! Map) continue;
      final title = (entry['title'] ??
              entry['step'] ??
              entry['name'] ??
              entry['description'] ??
              '')
          .toString()
          .trim();
      if (title.isEmpty) continue;
      steps.add(AgentStep(title, _status(entry['status'])));
    }
    return steps.isEmpty ? null : AgentPlan(steps);
  }

  /// The plan in a saved tool-call message
  /// (`Tool call: update_plan({...})`), or null.
  static AgentPlan? fromToolCallMessage(String content) {
    const prefix = 'Tool call: $kAgentPlanTool(';
    if (!content.startsWith(prefix) || !content.endsWith(')')) return null;
    try {
      final decoded = jsonDecode(
          content.substring(prefix.length, content.length - 1));
      if (decoded is! Map) return null;
      return fromArguments(Map<String, dynamic>.from(decoded));
    } catch (_) {
      return null;
    }
  }

  static AgentStepStatus _status(Object? raw) {
    final value =
        raw?.toString().toLowerCase().replaceAll(RegExp(r'[\s_-]'), '') ?? '';
    switch (value) {
      case 'inprogress':
      case 'active':
      case 'running':
      case 'started':
      case 'doing':
        return AgentStepStatus.inProgress;
      case 'done':
      case 'complete':
      case 'completed':
      case 'finished':
        return AgentStepStatus.done;
      case 'failed':
      case 'error':
      case 'skipped':
      case 'blocked':
        return AgentStepStatus.failed;
      default:
        return AgentStepStatus.pending;
    }
  }
}

/// Definition of the plan tool, in the OpenAI function format.
Map<String, dynamic> agentPlanToolDefinition() => {
      'type': 'function',
      'function': {
        'name': kAgentPlanTool,
        'description':
            'Show the user your plan and progress. Call it first with your '
                'steps, then again each time a step starts or finishes. '
                'Always send the full list.',
        'parameters': {
          'type': 'object',
          'properties': {
            'steps': {
              'type': 'array',
              'items': {
                'type': 'object',
                'properties': {
                  'title': {
                    'type': 'string',
                    'description': 'A few words saying what this step does',
                  },
                  'status': {
                    'type': 'string',
                    'enum': ['pending', 'in_progress', 'done', 'failed'],
                  },
                },
                'required': ['title', 'status'],
                'additionalProperties': false,
              },
            },
          },
          'required': ['steps'],
          'additionalProperties': false,
        },
        'strict': true,
      },
    };

/// What the plan tool answers the model with.
String agentPlanToolResult(Map<String, dynamic> arguments) {
  final plan = AgentPlan.fromArguments(arguments);
  if (plan == null) {
    return 'Error: send "steps" as a list of {title, status}.';
  }
  final left = plan.steps
      .where((s) =>
          s.status == AgentStepStatus.pending ||
          s.status == AgentStepStatus.inProgress)
      .length;
  return left == 0
      ? 'Plan saved. Every step is finished: write the final result now.'
      : 'Plan saved. $left step(s) left. Continue with the next step.';
}

/// True for what the browser tools answer with: a view of a web page.
bool isAgentPageView(String toolResult) {
  final head =
      toolResult.length > 400 ? toolResult.substring(0, 400) : toolResult;
  return (head.startsWith('Page: ') || head.contains('\nPage: ')) &&
      head.contains('\nURL: ');
}

/// Shortens tool results the model has already used, in place, so a long
/// task fits in the context. The newest [keepRecent] results stay whole.
///
/// Views of a web page are cut harder: every action returns the page as it
/// is now, so only the newest view is worth its space. Older ones keep
/// their title and address.
void trimAgentToolResults(
  List<Map<String, dynamic>> messages, {
  int keepRecent = 2,
  int maxChars = 700,
  int maxOldPageChars = 260,
}) {
  var seen = 0;
  var seenPage = false;
  for (var i = messages.length - 1; i >= 0; i--) {
    final message = messages[i];
    if (message['role'] != 'tool') continue;
    seen++;
    final content = message['content'];
    if (content is! String) continue;
    final page = isAgentPageView(content);
    final int limit;
    if (page) {
      if (!seenPage) {
        seenPage = true;
        continue;
      }
      limit = maxOldPageChars;
    } else {
      if (seen <= keepRecent) continue;
      limit = maxChars;
    }
    if (content.length <= limit) continue;
    message['content'] = page
        ? '${content.substring(0, limit)}\n'
            '[… an older view of this page, removed to save space.]'
        : '${content.substring(0, limit)}\n'
            '[… ${content.length - limit} more characters removed to save '
            'space. Call the tool again if you need them.]';
  }
}
