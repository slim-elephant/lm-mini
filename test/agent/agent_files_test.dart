import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/agent/agent_files.dart';

void main() {
  test('file names are made safe and get their extension', () {
    expect(agentSafeFileName('Tokyo trip', 'xlsx'), 'Tokyo trip.xlsx');
    expect(agentSafeFileName('../../etc/passwd', 'pdf'), 'etc passwd.pdf');
    expect(agentSafeFileName('plan.xlsx', 'xlsx'), 'plan.xlsx');
    expect(agentSafeFileName('  ', 'pdf'), 'file.pdf');
  });

  test('the file name is read back from the tool result', () {
    expect(agentFileNameFromResult('File created: trip.xlsx\n3 row(s)'),
        'trip.xlsx');
    expect(agentFileNameFromResult('Error: send "columns"'), isNull);
  });

  test('rows are read as lists or as objects', () {
    final lists = AgentSheet.fromArguments({
      'columns': ['City', 'Price'],
      'rows': [
        ['Tokyo', 120],
        ['Osaka', '95.5'],
      ],
    })!;
    expect(lists.rows, [
      ['Tokyo', '120'],
      ['Osaka', '95.5'],
    ]);

    final objects = AgentSheet.fromArguments({
      'rows': [
        {'City': 'Tokyo', 'Price': 120},
        {'City': 'Osaka'},
      ],
    })!;
    expect(objects.columns, ['City', 'Price']);
    expect(objects.rows[1], ['Osaka', '']);
    expect(AgentSheet.fromArguments({'rows': 'none'}), isNull);
  });

  test('the xlsx holds a bold header, numbers and escaped text', () {
    final bytes = buildAgentXlsx(const AgentSheet(
      ['Hotel', 'Price'],
      [
        ['A & B <Inn>', '120'],
        ['Zip 00123', '00123'],
      ],
    ));
    final archive = ZipDecoder().decodeBytes(bytes);
    final names = archive.files.map((f) => f.name).toSet();
    expect(
        names,
        containsAll([
          '[Content_Types].xml',
          '_rels/.rels',
          'xl/workbook.xml',
          'xl/_rels/workbook.xml.rels',
          'xl/styles.xml',
          'xl/worksheets/sheet1.xml',
        ]));
    final sheet = utf8.decode(
        archive.findFile('xl/worksheets/sheet1.xml')!.content as List<int>);
    expect(sheet, contains('<c r="A1" t="inlineStr" s="1">'));
    expect(sheet, contains('A &amp; B &lt;Inn&gt;'));
    expect(sheet, contains('<c r="B2"><v>120</v></c>'));
    // A leading zero is kept: this is text, not a number.
    expect(sheet, contains('<c r="B3" t="inlineStr">'));
    expect(sheet, contains('state="frozen"'));
  });

  test('markdown is split into headings, bullets, tables and paragraphs', () {
    final blocks = parseAgentDocument('''
# Trip plan

Two **nights** in [Kyoto](https://example.com/kyoto),
then on to Osaka.

- First stop
  - Nested stop
1. Numbered

| Day | Place |
|-----|-------|
| 1 | Kyoto |
''');
    expect(blocks.map((b) => b.kind).toList(), [
      AgentDocBlockKind.heading,
      AgentDocBlockKind.paragraph,
      AgentDocBlockKind.bullet,
      AgentDocBlockKind.bullet,
      AgentDocBlockKind.bullet,
      AgentDocBlockKind.table,
    ]);
    expect(blocks[0].level, 1);
    expect(blocks[1].text,
        'Two nights in Kyoto (https://example.com/kyoto), then on to Osaka.');
    expect(blocks[2].text, '• First stop');
    expect(blocks[3].level, 1);
    expect(blocks[4].text, '1. Numbered');
    expect(blocks[5].rows, [
      ['Day', 'Place'],
      ['1', 'Kyoto'],
    ]);
  });

  test('a request that names a file type says which tool it needs', () {
    expect(agentRequestedFileTool('Write a short PDF report on sleep'),
        kAgentPdfTool);
    expect(agentRequestedFileTool('compare them in a Spreadsheet'),
        kAgentSpreadsheetTool);
    expect(agentRequestedFileTool('export to Excel please'),
        kAgentSpreadsheetTool);
    expect(agentRequestedFileTool('Which phone is cheapest?'), isNull);
    expect(agentRequestedFileTool('read pdfs faster'), isNull);
  });
}
