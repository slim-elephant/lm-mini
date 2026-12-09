/// Outfit changes driven by the story.
///
/// A character that has a wardrobe is told its outfit names and asked to
/// write a hidden `[OUTFIT: name]` tag when it changes clothes. For an
/// outfit it doesn't have, it may add what the clothing looks like:
/// `[OUTFIT: Hunt | leather armour, bow, green cloak]`. Mini removes the
/// tag from the reply and changes the outfit for that chat.
library;

import '../models/system_prompt.dart';

const String _kOutfitInstructionMarker = '[OUTFIT_INSTRUCTION]';

/// How the story may change outfits: never, only after asking for an
/// outfit that doesn't exist yet, or creating those without asking.
const List<String> kOutfitStoryModes = ['off', 'ask', 'auto'];

final RegExp _kOutfitTag =
    RegExp(r'\[OUTFIT:\s*([^\]\n]{1,200})\][ \t]*\n?', caseSensitive: false);
final RegExp _kTruncatedOutfitTag =
    RegExp(r'\[OUTFIT:?[^\]\n]{0,200}$', caseSensitive: false);

/// An outfit the reply asked for.
class OutfitRequest {
  final String name;

  /// What the clothing looks like, when the model said so; empty otherwise.
  final String description;

  const OutfitRequest(this.name, [this.description = '']);
}

/// Result of pulling the hidden outfit tag out of a reply.
class OutfitTagResult {
  final String cleanContent;

  /// The last outfit asked for; null when there was no usable tag.
  final OutfitRequest? request;

  const OutfitTagResult(this.cleanContent, this.request);
}

OutfitRequest? _parse(String raw) {
  final parts = raw.split('|');
  // Models sometimes wrap the name in quotes or stars.
  final name = parts.first.replaceAll(RegExp(r'''["'*`]'''), '').trim();
  if (name.isEmpty || name.length > 40) return null;
  final description =
      parts.length > 1 ? parts.sublist(1).join('|').trim() : '';
  return OutfitRequest(name, description);
}

/// Removes every `[OUTFIT: …]` tag and returns the last usable one. A tag
/// cut off at the end of the output is removed too.
OutfitTagResult extractOutfitTag(String content) {
  if (!content.toUpperCase().contains('[OUTFIT')) {
    return OutfitTagResult(content, null);
  }
  OutfitRequest? request;
  for (final match in _kOutfitTag.allMatches(content)) {
    request = _parse(match.group(1) ?? '') ?? request;
  }
  var clean = content.replaceAll(_kOutfitTag, '');
  clean = clean.replaceFirst(_kTruncatedOutfitTag, '');
  return OutfitTagResult(clean.trim(), request);
}

/// Display-only cleanup while a reply streams in: hides complete tags and
/// one that is still being written.
String stripOutfitTagsForDisplay(String text) {
  if (!text.contains('[')) return text;
  var out = text.replaceAll(_kOutfitTag, '');
  out = out.replaceFirst(_kTruncatedOutfitTag, '');
  // A lone '[' or '[OUT…' prefix at the very start while streaming.
  final trimmed = out.trimLeft();
  if (trimmed.isNotEmpty &&
      '[OUTFIT:'.startsWith(trimmed.toUpperCase()) &&
      trimmed.length < 8) {
    return '';
  }
  return out;
}

/// What a request means for a persona's wardrobe.
enum OutfitMatchKind {
  /// Back to the default set.
  defaultSet,

  /// One of the persona's outfits.
  existing,

  /// Nothing by that name: a new outfit would have to be made.
  unknown,
}

class OutfitMatch {
  final OutfitMatchKind kind;
  final PersonaOutfit? outfit;

  const OutfitMatch(this.kind, [this.outfit]);
}

String _key(String name) =>
    name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();

/// Names a model may use for the default set.
const Set<String> _kDefaultNames = {
  'default',
  'normal',
  'usual',
  'original',
  'regular',
  'everyday',
  'default outfit',
  'usual outfit',
  'usual clothes',
  'normal clothes',
};

/// Finds the outfit a request names: exact name first, then a name that
/// contains or is contained in it ("hunting gear" for "Hunting").
OutfitMatch matchOutfit(SystemPrompt persona, String requestedName) {
  final want = _key(requestedName);
  if (want.isEmpty) return const OutfitMatch(OutfitMatchKind.unknown);
  if (_kDefaultNames.contains(want)) {
    return const OutfitMatch(OutfitMatchKind.defaultSet);
  }
  final outfits = persona.outfits ?? const <PersonaOutfit>[];
  for (final o in outfits) {
    if (_key(o.name) == want) return OutfitMatch(OutfitMatchKind.existing, o);
  }
  for (final o in outfits) {
    final have = _key(o.name);
    if (have.length >= 3 && (want.contains(have) || have.contains(want))) {
      return OutfitMatch(OutfitMatchKind.existing, o);
    }
  }
  return const OutfitMatch(OutfitMatchKind.unknown);
}

/// What the character is told about its wardrobe, so it knows what it has
/// on and what it could change into. Empty when it has no outfits.
///
/// It is not asked to announce a change. Small models don't do that
/// reliably (they keep naming the outfit they were told they wear, even
/// right after writing that they changed), so a change is read from the
/// story afterwards; see [outfitCheckUserPrompt].
///
/// [wearing] is the outfit worn in this chat (null = the default set).
String outfitSystemInstruction(
  SystemPrompt persona, {
  required PersonaOutfit? wearing,
}) {
  final outfits = persona.outfits ?? const <PersonaOutfit>[];
  if (outfits.isEmpty) return '';
  return '\n\n$_kOutfitInstructionMarker Your outfits: '
      '${_listOutfits(outfits, 'your')}. Right now you are wearing: '
      '${wearing?.name ?? 'Default'}. You can change clothes when the story '
      'calls for it; simply say so as part of the story.';
}

String _listOutfits(List<PersonaOutfit> outfits, String whose) => [
      'Default ($whose usual clothes)',
      for (final o in outfits)
        o.description.trim().isEmpty
            ? o.name
            : '${o.name} (${o.description.trim()})',
    ].join(', ');

String applyOutfitInstructionToSystem(String systemPrompt, String instruction) {
  if (instruction.isEmpty ||
      systemPrompt.contains(_kOutfitInstructionMarker)) {
    return systemPrompt;
  }
  return '$systemPrompt$instruction';
}

/// Short per-turn reminder (LM Studio stateful sessions only send the
/// system prompt once, so a change of clothes has to be told again).
String appendOutfitTurnReminder(
  String content, {
  required String? wearingName,
  required bool hasWardrobe,
}) {
  if (!hasWardrobe || content.contains(_kOutfitInstructionMarker)) {
    return content;
  }
  return '$content\n\n$_kOutfitInstructionMarker Right now you are wearing: '
      '${wearingName ?? 'Default'}.';
}

// ── Reading a change of clothes from the story ──────────────────────────
//
// After a reply, the model is asked one separate, simple question: given
// the outfits, what the character had on, and the last exchange, what does
// it have on now? Asked on its own, even a 2B model answers this well; the
// same model fails when it has to tag its own replies.

/// The instruction for that question. With [mayCreate] the answer may name
/// an outfit that doesn't exist yet.
String outfitCheckSystemPrompt({required bool mayCreate}) {
  const base = 'You keep track of what a story character is wearing. You are '
      "given the character's outfits, what they had on, and the latest "
      'exchange. Answer with one line only: the name of the outfit they have '
      'on now. If nothing in the exchange is about changing clothes, answer '
      'with the outfit they had on.';
  return mayCreate
      ? '$base If they change into clothing that none of the listed outfits '
          'describes, do not pick the closest one: answer NEW: short name | '
          'what the clothing looks like. Example: they change into a ball '
          'gown and no listed outfit is a gown -> NEW: Ball gown | long blue '
          'silk dress.'
      : '$base Only answer with a name from the list.';
}

String _cap(String text, int max) {
  final t = text.trim().replaceAll(RegExp(r'\s+'), ' ');
  return t.length <= max ? t : '${t.substring(0, max)}…';
}

/// The question itself, for the last exchange of a chat.
String outfitCheckUserPrompt(
  SystemPrompt persona, {
  required PersonaOutfit? wearing,
  required String userText,
  required String replyText,
}) {
  final outfits = persona.outfits ?? const <PersonaOutfit>[];
  return 'Outfits: ${_listOutfits(outfits, 'their')}.\n'
      'Had on: ${wearing?.name ?? 'Default'}.\n'
      'User said: ${_cap(userText, 600)}\n'
      'Character replied: ${_cap(replyText, 1200)}\n'
      'What do they have on now?';
}

class OutfitCheckAnswer {
  final OutfitRequest request;

  /// Offered as an outfit that isn't in the wardrobe.
  final bool isNew;

  const OutfitCheckAnswer(this.request, {required this.isNew});
}

final RegExp _kAnswerLead =
    RegExp(r'^(answer|outfit|now)\s*[:\-]\s*', caseSensitive: false);
final RegExp _kAnswerNew = RegExp(r'^new\s*[:\-]\s*', caseSensitive: false);
final RegExp _kAnswerEdges = RegExp('^[\\s\\-*"\'`]+|[\\s"\'`.]+\$');

/// Reads the answer to the question: the outfit named, flagged
/// [OutfitCheckAnswer.isNew] when it was offered as one that doesn't exist
/// yet. Null when the answer is empty or unusable.
OutfitCheckAnswer? parseOutfitCheckAnswer(String raw) {
  var line = '';
  for (final l in raw.split('\n')) {
    if (l.trim().isNotEmpty) {
      line = l.trim();
      break;
    }
  }
  if (line.isEmpty) return null;
  // "Answer: Armor", "- Armor", quotes and trailing full stops.
  line = line.replaceFirst(_kAnswerLead, '').replaceAll(_kAnswerEdges, '');
  final isNew = _kAnswerNew.hasMatch(line);
  if (isNew) line = line.replaceFirst(_kAnswerNew, '');
  line = line.replaceAll(_kAnswerEdges, '');
  // A new outfit given only as a description ("Dark green velvet doublet
  // with silver buttons"): the first words name it, the whole describes it.
  if (isNew && !line.contains('|') && line.length > 40) {
    final words = line.split(RegExp(r'\s+'));
    line = '${words.take(3).join(' ')} | $line';
  }
  final request = _parse(line);
  return request == null ? null : OutfitCheckAnswer(request, isNew: isNew);
}
