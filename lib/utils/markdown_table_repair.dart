/// Small models often get the line under a table's header wrong: a pipe
/// goes missing (`| :--- | :--- :---: |`) or the column count is off. The
/// markdown parser then shows no table at all, only rows of pipes. This
/// rewrites such a line to match the header, and leaves everything else
/// (code blocks included) as it is.
library;

final RegExp _kDelimiterish = RegExp(r'^[\s|:\-–—]+$');
final RegExp _kValidDelimiterCell = RegExp(r'^\s*:?-+:?\s*$');
final RegExp _kFence = RegExp(r'^\s*(```|~~~)');

String repairMarkdownTables(String text) {
  if (!text.contains('|')) return text;
  final lines = text.split('\n');
  var inFence = false;
  var changed = false;
  for (var i = 0; i < lines.length; i++) {
    if (_kFence.hasMatch(lines[i])) {
      inFence = !inFence;
      continue;
    }
    if (inFence || i + 1 >= lines.length) continue;
    final header = lines[i];
    final below = lines[i + 1].replaceAll('\r', '');
    if (!header.contains('|') || _kDelimiterish.hasMatch(header)) continue;
    if (!below.contains('|') ||
        !RegExp(r'[-–—]').hasMatch(below) ||
        !_kDelimiterish.hasMatch(below)) {
      continue;
    }
    final columns = _cells(header).length;
    if (columns < 2) continue;
    final cells = _cells(below);
    final valid = cells.length == columns &&
        cells.every((cell) => _kValidDelimiterCell.hasMatch(cell));
    if (valid) continue;
    final indent = RegExp(r'^\s*').stringMatch(header) ?? '';
    lines[i + 1] = '$indent|${List.filled(columns, ' --- ').join('|')}|';
    changed = true;
  }
  return changed ? lines.join('\n') : text;
}

/// The cells of one table row. A pipe inside `code` or after a backslash
/// does not split a cell.
List<String> _cells(String row) {
  var line = row.trim();
  if (line.startsWith('|')) line = line.substring(1);
  if (line.endsWith('|') && !line.endsWith(r'\|')) {
    line = line.substring(0, line.length - 1);
  }
  final cells = <String>[];
  final cell = StringBuffer();
  var inCode = false;
  for (var i = 0; i < line.length; i++) {
    final char = line[i];
    if (char == '`') inCode = !inCode;
    if (char == r'\' && i + 1 < line.length && line[i + 1] == '|') {
      cell.write(r'\|');
      i++;
      continue;
    }
    if (char == '|' && !inCode) {
      cells.add(cell.toString());
      cell.clear();
      continue;
    }
    cell.write(char);
  }
  cells.add(cell.toString());
  return cells;
}
