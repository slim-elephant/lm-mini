import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/markdown_table_repair.dart';
import 'package:markdown/markdown.dart' as md;

bool _isTable(String text) => md
    .markdownToHtml(text, extensionSet: md.ExtensionSet.gitHubFlavored)
    .contains('<table>');

void main() {
  test('a delimiter row with a missing pipe becomes a table again', () {
    // Both lines came from a 4B model on LM Studio.
    for (final delimiter in [
      '| :--- | :--- | :--- | :--- :---: | :--- |',
      '| :--- | :--- | :--- | :--- : | :--- | :--- |',
      '|---|---|',
      '|—|—|—|—|—|—|',
    ]) {
      final text = 'Here you go:\n\n'
          '| Day | Breakfast | Lunch | Dinner | Snack | Calories |\n'
          '$delimiter\n'
          '| Mon | Oats | Wrap | Salmon | Apple | 1900 |';
      expect(_isTable(text), isFalse, reason: delimiter);
      final fixed = repairMarkdownTables(text);
      expect(_isTable(fixed), isTrue, reason: delimiter);
      expect(fixed, contains('| Mon | Oats | Wrap | Salmon | Apple | 1900 |'));
    }
  });

  test('a good table, code and plain text are left alone', () {
    const good = '| A | B |\n|:--|--:|\n| 1 | 2 |';
    expect(repairMarkdownTables(good), good);
    const code = '```\n| A | B | C |\n|---|---|\n```';
    expect(repairMarkdownTables(code), code);
    const heading = 'a | b\n---\ntext';
    expect(repairMarkdownTables(heading), heading);
    const prose = 'Use a - b | c for that.\nNext line.';
    expect(repairMarkdownTables(prose), prose);
  });

  test('a pipe inside code does not count as a column', () {
    const text = '| Cmd | Use |\n|---|---|---|\n| `a|b` | pipe |';
    final fixed = repairMarkdownTables(text);
    expect(fixed.split('\n')[1], '| --- | --- |');
  });
}
