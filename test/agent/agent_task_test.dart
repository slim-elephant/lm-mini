import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/agent/agent_task.dart';
import 'package:lm_mini/agent/agent_tasks.dart';
import 'package:lm_mini/models/chat_message.dart';
import 'package:lm_mini/services/tool_service.dart';

void main() {
  test('a plan is read from the tool arguments, loose shapes included', () {
    final plan = AgentPlan.fromArguments({
      'steps': [
        {'title': 'Search flights', 'status': 'done'},
        {'title': 'Search hotels', 'status': 'in_progress'},
        {'step': 'Compare', 'status': 'Pending'},
        'Write the summary',
        {'title': '  '},
      ],
    })!;
    expect(plan.steps.map((s) => s.title), [
      'Search flights',
      'Search hotels',
      'Compare',
      'Write the summary',
    ]);
    expect(plan.steps.map((s) => s.status), [
      AgentStepStatus.done,
      AgentStepStatus.inProgress,
      AgentStepStatus.pending,
      AgentStepStatus.pending,
    ]);
    expect(plan.doneCount, 1);
    expect(plan.current?.title, 'Search hotels');
    expect(AgentPlan.fromArguments({'steps': []}), isNull);
    expect(AgentPlan.fromArguments({'steps': 'later'}), isNull);
  });

  test('a plan is read back from the saved tool-call message', () {
    const saved = 'Tool call: update_plan({"steps":[{"title":"A","status":'
        '"completed"},{"title":"B","status":"failed"}]})';
    final plan = AgentPlan.fromToolCallMessage(saved)!;
    expect(plan.steps.map((s) => s.status),
        [AgentStepStatus.done, AgentStepStatus.failed]);
    expect(AgentPlan.fromToolCallMessage('Tool call: web_search({"query":"x"})'),
        isNull);
    expect(AgentPlan.fromToolCallMessage('Tool call: update_plan({broken'),
        isNull);
  });

  test('the plan tool tells the model what to do next', () {
    expect(
      agentPlanToolResult({
        'steps': [
          {'title': 'A', 'status': 'done'},
          {'title': 'B', 'status': 'pending'},
        ],
      }),
      contains('1 step(s) left'),
    );
    expect(
      agentPlanToolResult({
        'steps': [
          {'title': 'A', 'status': 'done'},
          {'title': 'B', 'status': 'failed'},
        ],
      }),
      contains('write the final result'),
    );
    expect(agentPlanToolResult({}), startsWith('Error'));
  });

  test('old tool results are shortened, the newest stay whole', () {
    final long = 'x' * 3000;
    final messages = <Map<String, dynamic>>[
      {'role': 'system', 'content': long},
      {'role': 'user', 'content': long},
      {'role': 'tool', 'content': long},
      {'role': 'assistant', 'content': long},
      {'role': 'tool', 'content': 'short'},
      {'role': 'tool', 'content': long},
      {'role': 'tool', 'content': long},
    ];
    trimAgentToolResults(messages);
    expect((messages[2]['content'] as String).length, lessThan(900));
    expect(messages[2]['content'], contains('2300 more characters removed'));
    expect(messages[4]['content'], 'short');
    expect(messages[5]['content'], long);
    expect(messages[6]['content'], long);
    expect(messages[0]['content'], long);
    expect(messages[3]['content'], long);
  });

  test('the plan tool is offered only in Task mode, and runs', () async {
    String? name(Map<String, dynamic> tool) =>
        (tool['function'] as Map)['name'] as String?;
    expect(
      ToolService.getAvailableTools(enableWebSearch: false).map(name),
      isNot(contains(kAgentPlanTool)),
    );
    expect(
      ToolService.getAvailableTools(enableWebSearch: false, agentMode: true)
          .map(name),
      contains(kAgentPlanTool),
    );
    final result = await ToolService.executeTool(
      toolName: kAgentPlanTool,
      arguments: {
        'steps': [
          {'title': 'A', 'status': 'pending'},
        ],
      },
    );
    expect(result, contains('Plan saved'));
  });

  group('tasks of a chat', () {
    ChatMessage m(String id, String role, String content) => ChatMessage(
        id: id, role: role, content: content, timestamp: DateTime(2026));
    String plan(String a, String b) =>
        'Tool call: update_plan({"steps":[{"title":"A","status":"$a"},'
        '{"title":"B","status":"$b"}]})';

    test('a finished task closes its open steps and points at its answer', () {
      final messages = [
        m('u1', 'user', 'Plan my trip'),
        m('c1', 'assistant', plan('in_progress', 'pending')),
        m('t1', 'tool', 'Plan saved.'),
        m('c2', 'assistant', 'Tool call: web_search({"query":"x"})'),
        m('t2', 'tool', 'results'),
        m('a1', 'assistant', 'Here is the trip.'),
        m('u2', 'user', 'thanks'),
        m('a2', 'assistant', 'You are welcome.'),
      ];
      final tasks = agentTasksIn(messages);
      expect(tasks, hasLength(1));
      expect(tasks.single.goal, 'Plan my trip');
      expect(tasks.single.finished, isTrue);
      expect(tasks.single.messageId, 'a1');
      expect(tasks.single.plan.doneCount, 2);
      // The last turn has no plan, so nothing is pinned.
      expect(activeAgentPlan(messages), isNull);
    });

    test('a task still working keeps its real progress', () {
      final messages = [
        m('u1', 'user', 'First'),
        m('c1', 'assistant', plan('done', 'failed')),
        m('t1', 'tool', 'Plan saved.'),
        m('a1', 'assistant', 'Done.'),
        m('u2', 'user', 'Second'),
        m('c2', 'assistant', plan('done', 'in_progress')),
        m('t2', 'tool', 'Plan saved.'),
        m('temp_1', 'assistant', ''),
      ];
      final tasks = agentTasksIn(messages);
      expect(tasks.map((t) => t.goal), ['First', 'Second']);
      expect(tasks.first.plan.steps.last.status, AgentStepStatus.failed);
      expect(tasks.last.finished, isFalse);
      expect(tasks.last.plan.doneCount, 1);
      expect(activeAgentPlan(messages)?.current?.title, 'B');
    });
  });
}
