/// Character expression sprites (SillyTavern "Character Expressions").
///
/// The model starts each reply with a hidden `[EXPRESSION: joy]` tag. Mini
/// strips it from the text, stores the label on the message, and shows the
/// persona's matching sprite.
library;

/// SillyTavern's expression labels (the GoEmotions set it classifies into).
/// Sprite files are named after these, for example `joy.png` or `joy_2.png`.
const List<String> kExpressionLabels = [
  'admiration',
  'amusement',
  'anger',
  'annoyance',
  'approval',
  'caring',
  'confusion',
  'curiosity',
  'desire',
  'disappointment',
  'disapproval',
  'disgust',
  'embarrassment',
  'excitement',
  'fear',
  'gratitude',
  'grief',
  'joy',
  'love',
  'nervousness',
  'neutral',
  'optimism',
  'pride',
  'realization',
  'relief',
  'remorse',
  'sadness',
  'surprise',
];

/// A smaller set that covers most scenes. Used as the default for sprite
/// generation, so a first run doesn't queue 28 images.
const List<String> kCoreExpressionLabels = [
  'neutral',
  'joy',
  'sadness',
  'anger',
  'surprise',
  'fear',
  'love',
  'embarrassment',
];

const String _kExpressionInstructionMarker = '[EXPRESSION_INSTRUCTION]';

/// Common names that aren't SillyTavern labels but mean the same thing.
const Map<String, String> _kExpressionAliases = {
  'happy': 'joy',
  'happiness': 'joy',
  'smile': 'joy',
  'smiling': 'joy',
  'laugh': 'amusement',
  'laughing': 'amusement',
  'sad': 'sadness',
  'crying': 'sadness',
  'cry': 'sadness',
  'angry': 'anger',
  'mad': 'anger',
  'annoyed': 'annoyance',
  'surprised': 'surprise',
  'shocked': 'surprise',
  'scared': 'fear',
  'afraid': 'fear',
  'embarrassed': 'embarrassment',
  'blush': 'embarrassment',
  'blushing': 'embarrassment',
  'confused': 'confusion',
  'curious': 'curiosity',
  'excited': 'excitement',
  'nervous': 'nervousness',
  'proud': 'pride',
  'relieved': 'relief',
  'disgusted': 'disgust',
  'disappointed': 'disappointment',
  'grateful': 'gratitude',
  'thinking': 'realization',
  'idle': 'neutral',
  'default': 'neutral',
  'calm': 'neutral',
};

/// Maps a label, alias or sprite filename stem (`Joy`, `joy_2`, `happy-1`)
/// to a label in [kExpressionLabels]. Returns null when nothing matches.
String? normalizeExpressionLabel(String raw) {
  var value = raw.trim().toLowerCase();
  if (value.isEmpty) return null;
  // Strip a trailing variant number: joy_2, joy-2, joy 2, joy2.
  value = value.replaceFirst(RegExp(r'[\s_\-.]*\d+$'), '');
  value = value.replaceAll(RegExp(r'[^a-z]'), '');
  if (value.isEmpty) return null;
  if (kExpressionLabels.contains(value)) return value;
  return _kExpressionAliases[value];
}

/// Result of pulling the hidden expression tag out of a reply.
class ExpressionTagResult {
  final String cleanContent;

  /// The reply's final expression: the last valid tag. A reply may change
  /// expression part-way, and the sprite ends on where the mood landed.
  final String? expression;

  /// Every valid tag in order, without immediate repeats.
  final List<String> expressions;

  const ExpressionTagResult(
    this.cleanContent,
    this.expression, [
    this.expressions = const [],
  ]);
}

final RegExp _kExpressionTag =
    RegExp(r'\[EXPRESSION:\s*([^\]\n]{1,40})\]', caseSensitive: false);
final RegExp _kExpressionTagLine = RegExp(
    r'\[EXPRESSION:\s*[^\]\n]{1,40}\][ \t]*\n?',
    caseSensitive: false);
final RegExp _kTruncatedExpressionTag =
    RegExp(r'\[EXPRESSION:?[^\]\n]{0,40}$', caseSensitive: false);

/// Removes every `[EXPRESSION: …]` tag and returns the valid labels; the
/// last one is the reply's expression. A tag cut off at the end of the
/// output is removed too.
ExpressionTagResult extractExpressionTag(String content) {
  if (!content.toUpperCase().contains('[EXPRESSION')) {
    return ExpressionTagResult(content, null);
  }
  final labels = <String>[];
  for (final match in _kExpressionTag.allMatches(content)) {
    final label = normalizeExpressionLabel(match.group(1) ?? '');
    if (label != null && (labels.isEmpty || labels.last != label)) {
      labels.add(label);
    }
  }
  // A tag on its own line takes that line with it, so a mid-reply tag
  // doesn't leave a blank line behind.
  var clean = content.replaceAll(_kExpressionTagLine, '');
  clean = clean.replaceFirst(_kTruncatedExpressionTag, '');
  return ExpressionTagResult(
    clean.trim(),
    labels.isEmpty ? null : labels.last,
    labels,
  );
}

/// The most recent complete, valid tag in a reply that is still streaming,
/// so the sprite can change as the text arrives. Null when there is none.
String? latestExpressionTag(String content) {
  if (!content.contains('[')) return null;
  String? label;
  for (final match in _kExpressionTag.allMatches(content)) {
    label = normalizeExpressionLabel(match.group(1) ?? '') ?? label;
  }
  return label;
}

/// Display-only cleanup while a reply streams in: hides complete tags and a
/// tag that is still being written.
String stripExpressionTagsForDisplay(String text) {
  if (!text.contains('[')) return text;
  var out = text.replaceAll(_kExpressionTag, '');
  out = out.replaceFirst(_kTruncatedExpressionTag, '');
  // A lone '[' or '[EXP…' prefix at the very start while streaming.
  final trimmed = out.trimLeft();
  if (trimmed.isNotEmpty &&
      '[EXPRESSION:'.startsWith(trimmed.toUpperCase()) &&
      trimmed.length < 12) {
    return '';
  }
  return out.trimLeft();
}

/// System instruction asking for the tag. [labels] are the expressions the
/// persona has sprites for.
String expressionSystemInstruction(List<String> labels) =>
    '\n\n$_kExpressionInstructionMarker Start each reply with a hidden tag '
    '[EXPRESSION: label] naming your current facial expression, using exactly '
    'one of: ${labels.join(', ')}. Then write the reply. If your expression '
    'changes later in the reply, put a new tag at the start of that '
    'paragraph. Never mention or explain the tags.';

/// Short per-turn reminder (LM Studio stateful sessions only send the
/// system prompt once).
String expressionTurnReminder(List<String> labels) =>
    '\n\n$_kExpressionInstructionMarker Begin your reply with '
    '[EXPRESSION: ${labels.take(6).join('|')}|…]. Do not mention the tag.';

String applyExpressionInstructionToSystem(
  String systemPrompt,
  List<String>? labels,
) {
  if (labels == null || labels.isEmpty) return systemPrompt;
  if (systemPrompt.contains(_kExpressionInstructionMarker)) {
    return systemPrompt;
  }
  return '$systemPrompt${expressionSystemInstruction(labels)}';
}

String appendExpressionTurnReminder(String content, List<String>? labels) {
  if (labels == null || labels.isEmpty) return content;
  if (content.contains(_kExpressionInstructionMarker)) return content;
  return '$content${expressionTurnReminder(labels)}';
}

/// Labels the model may use for a persona: its sprite labels, plus
/// `neutral` so the model always has a calm option.
List<String> expressionLabelsForSprites(Map<String, String>? sprites) {
  if (sprites == null || sprites.isEmpty) return const [];
  final labels = <String>{
    for (final key in sprites.keys)
      if (kExpressionLabels.contains(key)) key,
  };
  labels.add('neutral');
  return [
    for (final label in kExpressionLabels)
      if (labels.contains(label)) label,
  ];
}

/// Labels offered to the model for a persona. With [growing] (missing
/// sprites are created while chatting) the core set is offered even before
/// the persona has those sprites.
List<String> expressionLabelsForPersona(
  Map<String, String>? sprites, {
  bool growing = false,
}) {
  if (!growing) return expressionLabelsForSprites(sprites);
  final labels = <String>{
    ...kCoreExpressionLabels,
    for (final key in sprites?.keys ?? const <String>[])
      if (kExpressionLabels.contains(key)) key,
  };
  return [
    for (final label in kExpressionLabels)
      if (labels.contains(label)) label,
  ];
}

/// Words and emoji that give away a mood, for replies where the model left
/// the tag out. Checked in order; the label with the most hits wins and
/// earlier entries win ties.
const Map<String, List<String>> _kExpressionCues = {
  'anger': [
    'angry', 'angrily', 'furious', 'glare', 'glares', 'glaring', 'snarl',
    'snaps', 'rage', 'how dare', 'clenches', 'scowl', '😠', '😡', '🤬',
  ],
  'fear': [
    'afraid', 'scared', 'terrified', 'trembl', 'frighten', 'shiver', 'panic',
    'backs away', 'flinch', '😨', '😱', '😰',
  ],
  'sadness': [
    'sad', 'sadly', 'tears', 'cries', 'crying', 'sob', 'weep', 'sorrow',
    'heartbroken', 'sniffle', 'looks down', 'voice breaks', '😢', '😭', '😞',
    '😔',
  ],
  'surprise': [
    'surprised', 'gasps', 'gasp', 'eyes widen', 'startled', 'shocked',
    'what?!', 'no way', '😲', '😮', '😳',
  ],
  'embarrassment': [
    'blush', 'embarrass', 'flustered', 'looks away', 'stammer', 'stutter',
    'fidget', 'cheeks redden', '😊', '🙈',
  ],
  'love': [
    'i love you', 'my love', 'kisses', 'adore', 'lovingly', 'beloved',
    'embraces', 'holds you close', '❤️', '😍', '🥰', '😘', '💕',
  ],
  'joy': [
    'smile', 'smiles', 'smiling', 'grin', 'laugh', 'giggle', 'chuckle',
    'beams', 'happy', 'happily', 'delighted', 'cheerful', 'wonderful', 'yay',
    '😄', '😁', '😀', '😃', '😆', '🙂', '😂', '🤣',
  ],
};

/// Guesses a reply's expression from its wording when the model wrote no
/// tag. Only returns labels in [allowed], and null when nothing stands out
/// (the sprite then stays on neutral).
String? inferExpressionFromText(String text, List<String> allowed) {
  if (text.trim().isEmpty || allowed.isEmpty) return null;
  final lower = text.toLowerCase();
  String? best;
  var bestHits = 0;
  for (final entry in _kExpressionCues.entries) {
    if (!allowed.contains(entry.key)) continue;
    var hits = 0;
    for (final cue in entry.value) {
      final isWord = RegExp(r'^[a-z ]+$').hasMatch(cue);
      if (isWord) {
        // Whole words (or word starts, for stems like "trembl").
        hits += RegExp('\\b${RegExp.escape(cue)}').allMatches(lower).length;
      } else if (lower.contains(cue)) {
        hits++;
      }
    }
    if (hits > bestHits) {
      bestHits = hits;
      best = entry.key;
    }
  }
  return best;
}

/// Sprite path for [expression], falling back to `neutral`, then to any
/// sprite. Returns null when the persona has none.
String? spriteForExpression(Map<String, String>? sprites, String? expression) {
  if (sprites == null || sprites.isEmpty) return null;
  if (expression != null && sprites[expression] != null) {
    return sprites[expression];
  }
  return sprites['neutral'] ?? sprites.values.first;
}
