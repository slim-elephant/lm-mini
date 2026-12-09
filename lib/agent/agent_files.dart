/// Files a task can hand back: a spreadsheet (.xlsx) or a document (.pdf).
/// They are written to the app's documents folder and shown in the chat as
/// a card the user can open or share.
library;

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

import '../services/pdf_glyph_coverage.dart';

const String kAgentSpreadsheetTool = 'create_spreadsheet';
const String kAgentPdfTool = 'create_pdf';

/// Folder under the app documents the files are kept in.
const String kAgentFilesFolder = 'agent_files';

/// A tool result that made a file starts with this, then the file name.
const String kAgentFileResultPrefix = 'File created: ';

/// Most rows one spreadsheet takes, so one tool call can't fill the disk.
const int kAgentMaxSheetRows = 5000;

bool isAgentFileTool(String toolName) =>
    toolName == kAgentSpreadsheetTool || toolName == kAgentPdfTool;

/// The file tool a request asks for in so many words ("as a PDF", "in a
/// spreadsheet"), or null. Used to catch a model that writes the document
/// as its answer and says it saved a file it never made.
String? agentRequestedFileTool(String request) {
  final text = request.toLowerCase();
  if (RegExp(r'\bpdf\b').hasMatch(text)) return kAgentPdfTool;
  if (RegExp(r'\b(xlsx|excel|spreadsheet)\b').hasMatch(text)) {
    return kAgentSpreadsheetTool;
  }
  return null;
}

/// Sent to the model once when it answered without making the file.
String agentMissingFileReminder(String toolName) =>
    'You have not created the file yet: nothing was saved. Call $toolName '
    'now with the complete content, then give a short final answer.';

List<Map<String, dynamic>> agentFileToolDefinitions() => [
      {
        'type': 'function',
        'function': {
          'name': kAgentSpreadsheetTool,
          'description':
              'Save a table as an Excel file (.xlsx) the user can open. Use '
                  'it to compare options: prices, flights, places to stay, '
                  'itineraries. Every row has one value per column.',
          'parameters': {
            'type': 'object',
            'properties': {
              'filename': {
                'type': 'string',
                'description': 'Short file name without extension',
              },
              'columns': {
                'type': 'array',
                'items': {'type': 'string'},
                'description': 'Column headers',
              },
              'rows': {
                'type': 'array',
                'items': {
                  'type': 'array',
                  'items': {'type': 'string'},
                },
                'description': 'The rows, each a list of cell values',
              },
            },
            'required': ['filename', 'columns', 'rows'],
            'additionalProperties': false,
          },
          'strict': true,
        },
      },
      {
        'type': 'function',
        'function': {
          'name': kAgentPdfTool,
          'description':
              'Save a report as a PDF file the user can open. Write the '
                  'content in Markdown: # headings, - bullets, | tables |, '
                  'plain paragraphs.',
          'parameters': {
            'type': 'object',
            'properties': {
              'filename': {
                'type': 'string',
                'description': 'Short file name without extension',
              },
              'title': {'type': 'string', 'description': 'Document title'},
              'content': {
                'type': 'string',
                'description': 'The document body in Markdown',
              },
            },
            'required': ['filename', 'title', 'content'],
            'additionalProperties': false,
          },
          'strict': true,
        },
      },
    ];

/// The file name in a tool result that made a file, or null.
String? agentFileNameFromResult(String result) {
  if (!result.startsWith(kAgentFileResultPrefix)) return null;
  final line = result.split('\n').first;
  final name = line.substring(kAgentFileResultPrefix.length).trim();
  return name.isEmpty ? null : name;
}

Future<Directory> agentFilesDirectory() async {
  final docs = await getApplicationDocumentsDirectory();
  final dir = Directory('${docs.path}/$kAgentFilesFolder');
  if (!await dir.exists()) await dir.create(recursive: true);
  return dir;
}

/// The saved file of [name]. The documents path changes between installs,
/// so only the name is kept in the chat.
Future<File> agentFile(String name) async =>
    File('${(await agentFilesDirectory()).path}/$name');

/// A safe file name from what the model asked for, with [extension].
String agentSafeFileName(String raw, String extension) {
  var name = raw.trim();
  final dot = name.lastIndexOf('.');
  if (dot > 0 && name.length - dot <= 6) name = name.substring(0, dot);
  name = name
      .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1F]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  name = name.replaceAll(RegExp(r'(^|\s)\.+(?=\s|$)'), ' ');
  name = name
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceFirst(RegExp(r'^[.\s]+'), '')
      .trim();
  if (name.length > 60) name = name.substring(0, 60).trim();
  if (name.isEmpty) name = 'file';
  return '$name.$extension';
}

Future<File> _freeFile(String raw, String extension) async {
  final dir = await agentFilesDirectory();
  final wanted = agentSafeFileName(raw, extension);
  final base = wanted.substring(0, wanted.length - extension.length - 1);
  var file = File('${dir.path}/$wanted');
  for (var n = 2; await file.exists(); n++) {
    file = File('${dir.path}/$base $n.$extension');
  }
  return file;
}

String _fileName(File file) => file.uri.pathSegments.last;

// ── Spreadsheet ─────────────────────────────────────────────────────────────

/// The header and rows in the arguments of a `create_spreadsheet` call.
/// Small models send rows as objects, or cells as numbers; both are read.
class AgentSheet {
  final List<String> columns;
  final List<List<String>> rows;

  const AgentSheet(this.columns, this.rows);

  static AgentSheet? fromArguments(Map<String, dynamic> arguments) {
    final rawRows = arguments['rows'] ?? arguments['data'];
    if (rawRows is! List) return null;
    final columns = <String>[
      if (arguments['columns'] is List)
        for (final c in arguments['columns'] as List) _cell(c),
    ];
    final rows = <List<String>>[];
    for (final raw in rawRows.take(kAgentMaxSheetRows)) {
      if (raw is List) {
        rows.add([for (final c in raw) _cell(c)]);
      } else if (raw is Map) {
        if (columns.isEmpty) {
          columns.addAll(raw.keys.map((k) => k.toString()));
        }
        rows.add([for (final c in columns) _cell(raw[c])]);
      }
    }
    if (columns.isEmpty && rows.isEmpty) return null;
    return AgentSheet(columns, rows);
  }

  static String _cell(Object? value) {
    if (value == null) return '';
    if (value is String) return value.trim();
    if (value is num || value is bool) return value.toString();
    return jsonEncode(value);
  }
}

final RegExp _number = RegExp(r'^-?(0|[1-9]\d{0,14})(\.\d{1,10})?$');

String _xml(String text) => text
    .replaceAll(RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]'), '')
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');

String _columnLetters(int index) {
  var n = index + 1;
  var letters = '';
  while (n > 0) {
    final rem = (n - 1) % 26;
    letters = String.fromCharCode(65 + rem) + letters;
    n = (n - 1) ~/ 26;
  }
  return letters;
}

/// The worksheet XML of [sheet]: a bold, frozen header row, numbers as
/// numbers so they can be sorted and summed, everything else as text.
String agentSheetXml(AgentSheet sheet) {
  final table = <List<String>>[
    if (sheet.columns.isNotEmpty) sheet.columns,
    ...sheet.rows,
  ];
  final hasHeader = sheet.columns.isNotEmpty;
  final columnCount =
      table.fold<int>(0, (max, row) => row.length > max ? row.length : max);

  final out = StringBuffer()
    ..write('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
    ..write('<worksheet xmlns="http://schemas.openxmlformats.org/'
        'spreadsheetml/2006/main">');
  if (hasHeader) {
    out.write('<sheetViews><sheetView workbookViewId="0">'
        '<pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" '
        'state="frozen"/></sheetView></sheetViews>');
  }
  if (columnCount > 0) {
    out.write('<cols>');
    for (var c = 0; c < columnCount; c++) {
      var longest = 6;
      for (final row in table) {
        if (c < row.length && row[c].length > longest) longest = row[c].length;
      }
      final width = (longest > 60 ? 60 : longest) + 2;
      out.write('<col min="${c + 1}" max="${c + 1}" width="$width" '
          'customWidth="1"/>');
    }
    out.write('</cols>');
  }
  out.write('<sheetData>');
  for (var r = 0; r < table.length; r++) {
    final header = hasHeader && r == 0;
    out.write('<row r="${r + 1}">');
    for (var c = 0; c < table[r].length; c++) {
      final value = table[r][c];
      if (value.isEmpty) continue;
      final ref = '${_columnLetters(c)}${r + 1}';
      if (!header && _number.hasMatch(value)) {
        out.write('<c r="$ref"><v>$value</v></c>');
      } else {
        out.write('<c r="$ref" t="inlineStr"${header ? ' s="1"' : ''}>'
            '<is><t xml:space="preserve">${_xml(value)}</t></is></c>');
      }
    }
    out.write('</row>');
  }
  out.write('</sheetData></worksheet>');
  return out.toString();
}

/// A whole .xlsx file holding [sheet].
List<int> buildAgentXlsx(AgentSheet sheet, {String sheetName = 'Sheet1'}) {
  const head = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>';
  const pkg = 'http://schemas.openxmlformats.org/package/2006';
  const doc = 'http://schemas.openxmlformats.org/officeDocument/2006';
  const main = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main';
  final files = <String, String>{
    '[Content_Types].xml': '$head<Types xmlns="$pkg/content-types">'
        '<Default Extension="rels" ContentType="application/vnd.'
        'openxmlformats-package.relationships+xml"/>'
        '<Default Extension="xml" ContentType="application/xml"/>'
        '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.'
        'openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
        '<Override PartName="/xl/worksheets/sheet1.xml" ContentType="'
        'application/vnd.openxmlformats-officedocument.spreadsheetml.'
        'worksheet+xml"/>'
        '<Override PartName="/xl/styles.xml" ContentType="application/vnd.'
        'openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
        '</Types>',
    '_rels/.rels': '$head<Relationships xmlns="$pkg/relationships">'
        '<Relationship Id="rId1" Type="$doc/relationships/officeDocument" '
        'Target="xl/workbook.xml"/></Relationships>',
    'xl/workbook.xml': '$head<workbook xmlns="$main" '
        'xmlns:r="$doc/relationships"><sheets>'
        '<sheet name="${_xml(sheetName)}" sheetId="1" r:id="rId1"/>'
        '</sheets></workbook>',
    'xl/_rels/workbook.xml.rels':
        '$head<Relationships xmlns="$pkg/relationships">'
            '<Relationship Id="rId1" Type="$doc/relationships/worksheet" '
            'Target="worksheets/sheet1.xml"/>'
            '<Relationship Id="rId2" Type="$doc/relationships/styles" '
            'Target="styles.xml"/></Relationships>',
    'xl/styles.xml': '$head<styleSheet xmlns="$main">'
        '<fonts count="2"><font><sz val="11"/><name val="Calibri"/></font>'
        '<font><b/><sz val="11"/><name val="Calibri"/></font></fonts>'
        '<fills count="2"><fill><patternFill patternType="none"/></fill>'
        '<fill><patternFill patternType="gray125"/></fill></fills>'
        '<borders count="1"><border><left/><right/><top/><bottom/>'
        '<diagonal/></border></borders>'
        '<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" '
        'borderId="0"/></cellStyleXfs>'
        '<cellXfs count="2"><xf numFmtId="0" fontId="0" fillId="0" '
        'borderId="0" xfId="0"/><xf numFmtId="0" fontId="1" fillId="0" '
        'borderId="0" xfId="0" applyFont="1"/></cellXfs>'
        '</styleSheet>',
    'xl/worksheets/sheet1.xml': agentSheetXml(sheet),
  };
  final archive = Archive();
  files.forEach((name, text) {
    final bytes = utf8.encode(text);
    archive.addFile(ArchiveFile(name, bytes.length, bytes));
  });
  return ZipEncoder().encode(archive)!;
}

/// Runs a `create_spreadsheet` call and answers the model.
Future<String> createAgentSpreadsheet(Map<String, dynamic> arguments) async {
  final sheet = AgentSheet.fromArguments(arguments);
  if (sheet == null || sheet.rows.isEmpty) {
    return 'Error: send "columns" as a list of headers and "rows" as a list '
        'of rows, each a list of cell values.';
  }
  final file = await _freeFile(
      (arguments['filename'] ?? arguments['name'] ?? 'table').toString(),
      'xlsx');
  await file.writeAsBytes(buildAgentXlsx(sheet), flush: true);
  return '$kAgentFileResultPrefix${_fileName(file)}\n'
      '${sheet.rows.length} row(s), ${sheet.columns.length} column(s). The '
      'user sees the file in the chat and can open it. Do not repeat the '
      'whole table in your answer.';
}

// ── PDF ─────────────────────────────────────────────────────────────────────

enum AgentDocBlockKind { heading, paragraph, bullet, table }

/// One piece of a document: a heading, a paragraph, a bullet or a table.
class AgentDocBlock {
  final AgentDocBlockKind kind;
  final String text;

  /// Heading level 1–3, or the indent depth of a bullet.
  final int level;
  final List<List<String>> rows;

  const AgentDocBlock(this.kind, this.text,
      {this.level = 0, this.rows = const []});
}

final RegExp _tableRule =
    RegExp(r'^\|?\s*:?-{2,}:?\s*(\|\s*:?-{2,}:?\s*)*\|?$');
final RegExp _bullet = RegExp(r'^(\s*)([-*+•]|\d+[.)])\s+(.*)$');

/// Inline Markdown as plain text: marks dropped, links kept as "text (url)".
String agentPlainInline(String text) => text
    .replaceAllMapped(RegExp(r'!?\[([^\]]*)\]\(([^)\s]+)[^)]*\)'), (m) {
      final label = m[1]!.trim();
      final url = m[2]!;
      return label.isEmpty || label == url ? url : '$label ($url)';
    })
    .replaceAllMapped(RegExp(r'(\*\*|__)(.+?)\1'), (m) => m[2]!)
    .replaceAllMapped(
        RegExp(r'(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])'), (m) => m[1]!)
    .replaceAllMapped(RegExp(r'`([^`]+)`'), (m) => m[1]!)
    .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n');

List<String> _tableCells(String line) {
  var row = line.trim();
  if (row.startsWith('|')) row = row.substring(1);
  if (row.endsWith('|')) row = row.substring(0, row.length - 1);
  return [for (final cell in row.split('|')) agentPlainInline(cell.trim())];
}

/// Splits the Markdown a model writes into the blocks a PDF is drawn from.
List<AgentDocBlock> parseAgentDocument(String markdown) {
  final blocks = <AgentDocBlock>[];
  final paragraph = <String>[];
  void flush() {
    if (paragraph.isEmpty) return;
    blocks.add(AgentDocBlock(
        AgentDocBlockKind.paragraph,
        // Links listed one per line stay one per line.
        agentPlainInline(paragraph
            .join(paragraph.any((l) => l.startsWith('http')) ? '\n' : ' '))));
    paragraph.clear();
  }

  final lines = markdown.replaceAll('\r\n', '\n').split('\n');
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('```')) {
      flush();
      continue;
    }
    if (RegExp(r'^([-*_])\1{2,}$').hasMatch(trimmed)) {
      flush();
      continue;
    }
    final heading = RegExp(r'^(#{1,6})\s+(.*)$').firstMatch(trimmed);
    if (heading != null) {
      flush();
      final level = heading[1]!.length;
      blocks.add(AgentDocBlock(
        AgentDocBlockKind.heading,
        agentPlainInline(heading[2]!.replaceAll(RegExp(r'\s*#+$'), '')),
        level: level > 3 ? 3 : level,
      ));
      continue;
    }
    if (trimmed.startsWith('|') && trimmed.indexOf('|', 1) > 0) {
      flush();
      final rows = <List<String>>[];
      while (i < lines.length && lines[i].trim().startsWith('|')) {
        final row = lines[i].trim();
        if (!_tableRule.hasMatch(row)) rows.add(_tableCells(row));
        i++;
      }
      i--;
      if (rows.isNotEmpty) {
        blocks.add(AgentDocBlock(AgentDocBlockKind.table, '', rows: rows));
      }
      continue;
    }
    final bullet = _bullet.firstMatch(line);
    if (bullet != null) {
      flush();
      final mark = bullet[2]!;
      final numbered = RegExp(r'^\d').hasMatch(mark);
      blocks.add(AgentDocBlock(
        AgentDocBlockKind.bullet,
        '${numbered ? mark : '•'} ${agentPlainInline(bullet[3]!)}',
        level: bullet[1]!.length ~/ 2,
      ));
      continue;
    }
    paragraph.add(trimmed);
  }
  flush();
  return blocks;
}

class _DocFonts {
  final Uint8List regular;
  final Uint8List bold;
  final GlyphCoverage coverage;

  _DocFonts(this.regular, this.bold)
      : coverage = GlyphCoverage.fromTrueType(regular)
            .intersect(GlyphCoverage.fromTrueType(bold));

  static Future<_DocFonts>? _cached;

  static Future<_DocFonts> load() => _cached ??= _read();

  static Future<_DocFonts> _read() async {
    Future<Uint8List> bytes(String name) async =>
        (await rootBundle.load('assets/fonts/$name')).buffer.asUint8List();
    try {
      return _DocFonts(await bytes('NotoSans-Regular.ttf'),
          await bytes('NotoSans-Bold.ttf'));
    } catch (_) {
      _cached = null;
      rethrow;
    }
  }
}

/// A PDF of [title] and the Markdown [content].
Future<List<int>> buildAgentPdf(String title, String content) async {
  final fonts = await _DocFonts.load();
  String t(String s) => sanitizeForPdfFont(s, fonts.coverage);
  PdfFont regular(double size) => PdfTrueTypeFont(fonts.regular, size);
  PdfFont bold(double size) => PdfTrueTypeFont(fonts.bold, size);

  final document = PdfDocument();
  try {
    document.pageSettings.margins.all = 44;
    final titleFont = bold(20);
    final headingFonts = [bold(15), bold(12.5), bold(11)];
    final body = regular(10.5);
    final tableFont = regular(9);
    final tableHead = bold(9);

    var page = document.pages.add();
    var y = 0.0;
    double width() => page.getClientSize().width;
    double height() => page.getClientSize().height;

    void text(String value, PdfFont font,
        {double indent = 0, double after = 6, PdfBrush? brush}) {
      if (value.trim().isEmpty) return;
      if (y + font.height + 2 > height()) {
        page = document.pages.add();
        y = 0;
      }
      final w = width() - indent;
      final result = PdfTextElement(
        text: value,
        font: font,
        brush: brush ?? PdfBrushes.black,
      ).draw(
        page: page,
        bounds: Rect.fromLTWH(indent, y, w, 0),
        format: PdfLayoutFormat(
          layoutType: PdfLayoutType.paginate,
          breakType: PdfLayoutBreakType.fitPage,
          paginateBounds: Rect.fromLTWH(indent, 0, w, height()),
        ),
      );
      if (result != null) {
        page = result.page;
        y = result.bounds.bottom + after;
      }
    }

    if (title.trim().isNotEmpty) {
      text(t(title.trim()), titleFont, after: 6);
      page.graphics.drawLine(
          PdfPen(PdfColor(200, 200, 200)), Offset(0, y), Offset(width(), y));
      y += 12;
    }

    for (final block in parseAgentDocument(content)) {
      switch (block.kind) {
        case AgentDocBlockKind.heading:
          y += 6;
          text(t(block.text), headingFonts[block.level - 1], after: 5);
        case AgentDocBlockKind.paragraph:
          text(t(block.text), body, after: 8);
        case AgentDocBlockKind.bullet:
          text(t(block.text), body, indent: 10.0 + block.level * 12, after: 3);
        case AgentDocBlockKind.table:
          final columns = block.rows
              .fold<int>(0, (m, row) => row.length > m ? row.length : m);
          if (columns == 0) break;
          final grid = PdfGrid()
            ..columns.add(count: columns)
            ..style = PdfGridStyle(
              font: tableFont,
              cellPadding: PdfPaddings(left: 4, right: 4, top: 3, bottom: 3),
            );
          for (var r = 0; r < block.rows.length; r++) {
            final cells = block.rows[r];
            final PdfGridRow row;
            if (r == 0 && block.rows.length > 1) {
              row = grid.headers.add(1)[0];
              row.style = PdfGridRowStyle(
                font: tableHead,
                backgroundBrush: PdfSolidBrush(PdfColor(238, 238, 238)),
              );
            } else {
              row = grid.rows.add();
            }
            for (var c = 0; c < columns; c++) {
              row.cells[c].value = c < cells.length ? t(cells[c]) : '';
            }
          }
          if (y + 40 > height()) {
            page = document.pages.add();
            y = 0;
          }
          final result = grid.draw(
            page: page,
            bounds: Rect.fromLTWH(0, y, width(), 0),
            format: PdfLayoutFormat(layoutType: PdfLayoutType.paginate),
          );
          if (result != null) {
            page = result.page;
            y = result.bounds.bottom + 10;
          }
      }
    }
    return await document.save();
  } finally {
    document.dispose();
  }
}

/// Runs a `create_pdf` call and answers the model.
Future<String> createAgentPdf(Map<String, dynamic> arguments) async {
  final content =
      (arguments['content'] ?? arguments['text'] ?? arguments['body'] ?? '')
          .toString();
  if (content.trim().isEmpty) {
    return 'Error: send the document text in "content".';
  }
  final title = (arguments['title'] ?? '').toString();
  final file = await _freeFile(
      (arguments['filename'] ?? arguments['name'] ?? title).toString(), 'pdf');
  await file.writeAsBytes(await buildAgentPdf(title, content), flush: true);
  return '$kAgentFileResultPrefix${_fileName(file)}\n'
      'The user sees the file in the chat and can open it. Do not repeat the '
      'whole document in your answer.';
}

/// Runs a file tool, or returns null when [toolName] is not one.
Future<String>? runAgentFileTool(
    String toolName, Map<String, dynamic> arguments) {
  switch (toolName) {
    case kAgentSpreadsheetTool:
      return createAgentSpreadsheet(arguments);
    case kAgentPdfTool:
      return createAgentPdf(arguments);
  }
  return null;
}
