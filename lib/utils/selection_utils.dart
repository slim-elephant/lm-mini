/// Maps text selected in a rendered reply back to its markdown source, so a
/// copied selection keeps its formatting.
class SelectionUtils {
  /// Characters that are markdown syntax in the source and may be missing
  /// from (or drawn differently in) the rendered text. They are ignored on
  /// both sides when looking for the selection.
  static const _syntax = '*_#`~[]()<>\\\$-+|•◦▪';

  /// Emphasis markers kept with a selection that starts or ends on them.
  static const _inline = '*_`~';

  static bool _skipped(String ch) => ch.trim().isEmpty || _syntax.contains(ch);

  /// The markdown behind [plainText], or [plainText] itself when the
  /// selection cannot be found as one run in [markdown].
  ///
  /// The selection must match as one unbroken run. An earlier version
  /// matched it as a loose subsequence: it started at the first matching
  /// letter anywhere in the reply and skipped ahead over other text, so a
  /// short selection could copy most of the message.
  static String extractMarkdown(String plainText, String markdown) {
    if (plainText.isEmpty) return plainText;

    final needle = StringBuffer();
    for (var i = 0; i < plainText.length; i++) {
      final ch = plainText[i];
      if (!_skipped(ch)) needle.write(ch);
    }
    if (needle.isEmpty) return plainText;

    final hay = StringBuffer();
    final sourceIndex = <int>[];
    for (var i = 0; i < markdown.length; i++) {
      final ch = markdown[i];
      if (_skipped(ch)) continue;
      hay.write(ch);
      sourceIndex.add(i);
    }

    final at = hay.toString().indexOf(needle.toString());
    if (at < 0) return plainText;

    var start = sourceIndex[at];
    var end = sourceIndex[at + needle.length - 1] + 1;
    while (start > 0 && _inline.contains(markdown[start - 1])) {
      start--;
    }
    while (end < markdown.length && _inline.contains(markdown[end])) {
      end++;
    }
    return markdown.substring(start, end).trim();
  }
}
