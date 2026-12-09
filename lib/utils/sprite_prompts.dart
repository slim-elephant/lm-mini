/// Prompts used to generate a persona's expression sprites.
///
/// Each template is filled with words for one expression. The defaults can
/// be changed in Settings → Image Generation → Expression prompts; a saved
/// change is kept as an override, so the defaults can still improve.
library;

/// The face for each expression label.
const Map<String, String> kExpressionFacePrompts = {
  'admiration': 'admiring expression, bright eyes, soft smile',
  'amusement': 'amused expression, laughing',
  'anger': 'angry expression',
  'annoyance': 'annoyed expression, frowning, rolling eyes',
  'approval': 'approving expression, slight smile',
  'caring': 'caring expression, gentle warm smile',
  'confusion': 'confused expression, raised eyebrow',
  'curiosity': 'curious expression, wide eyes',
  'desire': 'longing expression, half-lidded eyes, soft gaze',
  'disappointment': 'disappointed expression, downcast eyes',
  'disapproval': 'disapproving expression, frown',
  'disgust': 'disgusted expression, wrinkled nose',
  'embarrassment': 'embarrassed expression, shy awkward smile, looking away',
  'excitement': 'excited expression, big smile, bright eyes',
  'fear': 'scared expression, wide eyes',
  'gratitude': 'grateful expression, warm smile',
  'grief': 'grieving expression, tears streaming',
  'joy': 'happy expression, big smile',
  'love': 'loving expression, soft eyes, warm smile',
  'nervousness': 'nervous expression, tense, awkward smile',
  'neutral': 'neutral expression, calm',
  'optimism': 'hopeful expression, bright smile',
  'pride': 'proud expression, confident smirk',
  'realization': 'realization expression, eyes wide, mouth open',
  'relief': 'relieved expression, relaxed smile',
  'remorse': 'remorseful expression, guilty look, eyes down',
  'sadness': 'sad expression, frown',
  'surprise': 'surprised expression, open mouth, raised eyebrows',
};

/// The body language that goes with each expression, used when poses are
/// allowed to change. An expression left out keeps to its face words.
const Map<String, String> kExpressionPosePrompts = {
  'admiration': 'hands clasped together',
  'amusement': 'hand near the mouth',
  'anger': 'arms crossed',
  'annoyance': 'hand on hip',
  'approval': 'thumbs up',
  'caring': 'one hand reaching out gently',
  'confusion': 'head tilted, finger on chin',
  'curiosity': 'leaning forward slightly',
  'desire': 'hand on chest',
  'disappointment': 'shoulders slumped',
  'disapproval': 'arms crossed, head shaking',
  'disgust': 'leaning back, hand raised',
  'excitement': 'both fists raised in a cheer',
  'fear': 'hands raised defensively',
  'gratitude': 'hand on chest, slight bow',
  'grief': 'hands covering the face partly',
  'nervousness': 'fidgeting with fingers',
  'neutral': 'arms relaxed at the sides',
  'optimism': 'chin up, fist raised lightly',
  'pride': 'hands on hips, chin up',
  'realization': 'finger pointing up',
  'relief': 'hand on chest, sighing',
  'remorse': 'head lowered, hands together',
  'sadness': 'arms hugging the body',
  'surprise': 'leaning back',
};

/// Words for [label]: the face, plus the body language when [withPose].
String spriteExpressionWords(String label, {required bool withPose}) {
  final face = kExpressionFacePrompts[label] ?? label;
  final pose = withPose ? kExpressionPosePrompts[label] : null;
  return pose == null ? face : '$face, $pose';
}

/// Which template a sprite is made with.
enum SpritePromptKind {
  /// Editing model, from the neutral sprite: only the face changes.
  face,

  /// Editing model, from the neutral sprite: face and pose change, the head
  /// stays where it is.
  pose,

  /// Editing model, from the neutral sprite: face and pose change and the
  /// figure may move in the frame, for fuller body language. The head no
  /// longer stays put, so one avatar framing can't fit every sprite.
  freePose,

  /// Editing model, from the avatar: the character redrawn as a portrait.
  portrait,

  /// No editing model: a plain description, with or without a start image.
  description,

  /// Editing model: the same character in other clothes.
  outfit,

  /// Editing model: other clothes and a new stance, for an outfit that
  /// gets poses of its own.
  outfitPose,
}

extension SpritePromptKindKey on SpritePromptKind {
  /// Key in `AppSettings.spritePromptOverrides`.
  String get key => name;
}

/// Placeholders a template may use.
const String kSpriteExpressionPlaceholder = '{expression}';
const String kSpriteAppearancePlaceholder = '{appearance}';
const String kSpriteOutfitPlaceholder = '{outfit}';
const String kSpriteFramingPlaceholder = '{framing}';
const String kSpritePosePlaceholder = '{pose}';

/// How an outfit's first picture stands: still and posing for the camera,
/// whatever the pose of the picture it is made from. The user changes it
/// from there with their own words.
const String kOutfitPose =
    'standing still and upright, facing the camera and posing for it, '
    'both arms hanging straight down at the sides, legs straight';

/// How much of the character a new picture shows. By default it is framed
/// like the reference picture it comes from; full body shows head to feet.
String spriteFramingWords({
  required bool fullBody,
  required bool hasReference,
}) {
  if (fullBody) return 'Full body from head to feet, standing';
  // Spelled out: a vaguer "framed like the reference" came back as a
  // tighter head-and-shoulders crop.
  return hasReference
      ? 'The same pose, the same crop and the same distance from the camera '
          'as the reference image'
      : 'upper body portrait';
}

/// Said in every instruction for an editing model. Without it the model
/// tends to redraw a photograph as an illustration.
const String _kKeepStyle =
    'the same visual style as the reference image (a photograph stays a '
    'realistic photograph)';

/// The change comes first and what to keep second: asked the other way
/// round, the model holds on to the reference and barely changes it.
const Map<SpritePromptKind, String> kDefaultSpritePrompts = {
  SpritePromptKind.face:
      'Change the facial expression to: {expression}. Keep the same '
          'character, hair, outfit, pose and framing, and $_kKeepStyle.',
  SpritePromptKind.pose:
      'Change the facial expression and the body pose to: {expression}. '
          'Keep the same character, hair and outfit, and $_kKeepStyle. Keep '
          'the head the same size and in the same place in the frame.',
  SpritePromptKind.freePose:
      'Change the facial expression and the body pose to: {expression}. '
          'Keep the same character, hair and outfit, and $_kKeepStyle. The '
          'whole body may move and lean to show the mood, staying in frame.',
  SpritePromptKind.portrait:
      'Show the same character as in the reference image: same face, same '
          'hair, same eyes, same outfit, and $_kKeepStyle. {framing}, '
          'facing the viewer, {expression}.',
  SpritePromptKind.description:
      '{appearance}, {expression}, solo, {framing}, looking at viewer, '
          'same character design',
  SpritePromptKind.outfit:
      'Change only the clothing to: {outfit}. Keep the same character, '
          'face, hair, pose and framing, and $_kKeepStyle.',
  // The stance is spelled out: asked only to "change the pose", the model
  // keeps the reference's arms and legs where they are.
  SpritePromptKind.outfitPose:
      'Change the clothing to: {outfit}. Change the body pose to: {pose}. '
          'This is a new pose: do not keep the pose of the reference image. '
          'Keep the same character, face and hair, and $_kKeepStyle.',
};

/// What a sprite prompt says about the backdrop when the background will be
/// removed afterwards: as a sentence (instructions) and as a tag
/// (descriptions).
const String kSpriteWhiteBackgroundSentence = 'Plain solid white background.';
const String kSpriteWhiteBackgroundTag = 'plain white background';

/// The same request for a model that can return real transparency
/// (Qwen-Image 2.1 does): the picture then comes back already cut out,
/// with soft edges no after-the-fact removal can match.
const String kSpriteTransparentSentence =
    'Remove the background, and output a PNG image with a transparent '
    'background.';

/// [prompt] asking for a transparent picture instead of a white backdrop.
/// A prompt that doesn't mention the white backdrop is returned unchanged.
String askForTransparency(String prompt) {
  if (prompt.contains(kSpriteWhiteBackgroundSentence)) {
    return prompt.replaceAll(
        kSpriteWhiteBackgroundSentence, kSpriteTransparentSentence);
  }
  const tag = ', $kSpriteWhiteBackgroundTag';
  if (prompt.endsWith(tag)) {
    final body = prompt.substring(0, prompt.length - tag.length);
    return '$body. $kSpriteTransparentSentence';
  }
  return prompt;
}

/// For an editing model: the accepted small preview made again at full
/// size. Nothing about the picture may change.
String buildSpriteRefinePrompt({bool plainBackground = true}) {
  const text = 'Redraw this exact picture in finer detail. Keep the same '
      'character, face, hair, outfit, pose and framing, and $_kKeepStyle.';
  return plainBackground ? '$text $kSpriteWhiteBackgroundSentence' : text;
}

/// For an editing model: the changes the user asked for in a preview,
/// all in one instruction, with everything else left as it is. They are
/// applied to the outfit's first picture, so the clothes stay the ones the
/// user saw and nothing else in the instruction competes with a change.
String buildSpriteChangePrompt(
  List<String> changes, {
  bool plainBackground = true,
}) {
  final asks = [
    for (final c in changes)
      if (c.trim().isNotEmpty)
        RegExp(r'[.!?]$').hasMatch(c.trim()) ? c.trim() : '${c.trim()}.',
  ];
  final text = 'Make these changes: ${asks.join(' ')} Keep everything else '
      'exactly as in the reference image: the same character, face, hair, '
      'clothing and framing, and $_kKeepStyle.';
  return plainBackground ? '$text $kSpriteWhiteBackgroundSentence' : text;
}

/// For an editing model that reads two pictures: the character of the
/// first one dressed in the clothing of the second. [outfit] is the user's
/// own words about the clothing, when they gave any.
String buildSpriteClothingPicturePrompt({
  String outfit = '',
  String pose = kOutfitPose,
  bool fullBody = false,
  bool plainBackground = true,
}) {
  final words = outfit.trim();
  // The clothing comes first and replaces all of the character's own: at
  // CFG 1 (a distilled model's setting), asked after the pose, the model
  // kept the character's own dress and copied only the shoes. Both
  // pictures' poses are ruled out, or it takes the stance of one of them.
  final text = [
    'Dress the character from the first image in the clothing shown in '
        'the second image${words.isEmpty ? '' : ' ($words)'}, replacing all '
        'the clothing of the first image.',
    'Show the character in a new pose: $pose.',
    'Do not copy the pose of the first image or of the second image.',
    'Keep the character, face and hair of the first image, and the same '
        'visual style as the first image (a photograph stays a realistic '
        'photograph).',
    'Take only the clothing from the second image, not its person, face, '
        'hair or background.',
    if (fullBody) 'Show the full body from head to feet, standing.',
    if (plainBackground) kSpriteWhiteBackgroundSentence,
  ];
  return text.join(' ');
}

/// The template for [kind]: the user's saved one, else the default.
String spritePromptTemplate(
  SpritePromptKind kind,
  Map<String, String> overrides,
) {
  final saved = overrides[kind.key]?.trim() ?? '';
  return saved.isEmpty ? kDefaultSpritePrompts[kind]! : saved;
}

/// Fills a template for one expression. [plainBackground] adds the white
/// backdrop the background remover needs, in the template's own style
/// (a sentence for instructions, a tag for descriptions).
String buildSpritePrompt({
  required SpritePromptKind kind,
  required Map<String, String> overrides,
  required String expression,
  String appearance = '',
  String outfit = '',
  String framing = 'upper body portrait',
  String pose = '',
  bool fullBody = false,
  bool plainBackground = true,
}) {
  var text = spritePromptTemplate(kind, overrides)
      .replaceAll(kSpriteExpressionPlaceholder, expression)
      .replaceAll(kSpriteAppearancePlaceholder, appearance.trim())
      .replaceAll(kSpriteOutfitPlaceholder, outfit.trim())
      .replaceAll(kSpriteFramingPlaceholder, framing.trim())
      .replaceAll(kSpritePosePlaceholder, pose.trim());
  // An empty appearance leaves a stray separator at the start.
  text = text.replaceFirst(RegExp(r'^[\s,]+'), '').trim();
  // A redressed picture keeps its framing unless the whole body is wanted.
  final dressing =
      kind == SpritePromptKind.outfit || kind == SpritePromptKind.outfitPose;
  if (dressing && fullBody) {
    text = '$text Show the full body from head to feet, standing.';
  }
  if (!plainBackground) return text;
  return kind == SpritePromptKind.description
      ? '$text, $kSpriteWhiteBackgroundTag'
      : '$text $kSpriteWhiteBackgroundSentence';
}
