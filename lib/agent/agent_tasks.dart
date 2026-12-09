/// The tasks of one chat, read from its saved messages.
library;

import '../models/chat_message.dart';
import 'agent_task.dart';

/// One task: the user's goal, its plan, and where its answer is.
class AgentTaskRecord {
  /// What the user asked for.
  final String goal;

  /// The plan as last reported. Steps left open are closed when [finished].
  final AgentPlan plan;

  /// The task ended with an answer.
  final bool finished;

  /// The message to jump to: the answer, or the last one of the task.
  final String messageId;

  const AgentTaskRecord({
    required this.goal,
    required this.plan,
    required this.finished,
    required this.messageId,
  });
}

bool _isToolCall(ChatMessage m) =>
    m.role == 'assistant' &&
    (m.content.startsWith('Tool call:') ||
        m.content.startsWith('MCP call:') ||
        m.content.startsWith('🔧 MCP call:'));

/// Every task in [messages] (oldest first), in order.
List<AgentTaskRecord> agentTasksIn(List<ChatMessage> messages) {
  final tasks = <AgentTaskRecord>[];
  String goal = '';
  AgentPlan? plan;
  String? lastId;
  String? answerId;

  void close() {
    final current = plan;
    if (current != null && lastId != null) {
      final finished = answerId != null;
      tasks.add(AgentTaskRecord(
        goal: goal,
        plan: finished ? current.finished() : current,
        finished: finished,
        messageId: answerId ?? lastId,
      ));
    }
    plan = null;
    answerId = null;
  }

  for (final message in messages) {
    if (message.id.startsWith('temp_')) continue;
    if (message.role == 'user') {
      close();
      goal = message.content.trim();
      continue;
    }
    if (message.role == 'assistant') {
      final update = AgentPlan.fromToolCallMessage(message.content);
      if (update != null) {
        plan = update;
        answerId = null;
        lastId = message.id;
      } else if (plan != null && !_isToolCall(message)) {
        if (message.content.trim().isNotEmpty) answerId = message.id;
        lastId = message.id;
      }
    } else if (plan != null) {
      lastId = message.id;
    }
  }
  close();
  return tasks;
}

/// The plan of the task being worked on: the one after the last user
/// message. Null when that turn has no plan (yet).
AgentPlan? activeAgentPlan(List<ChatMessage> messages) {
  for (var i = messages.length - 1; i >= 0; i--) {
    final message = messages[i];
    if (message.role == 'user') return null;
    if (message.role != 'assistant') continue;
    final plan = AgentPlan.fromToolCallMessage(message.content);
    if (plan != null) return plan;
  }
  return null;
}
