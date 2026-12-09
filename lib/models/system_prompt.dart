import 'package:lm_mini_premium/lm_mini_premium.dart';

import 'param_preset.dart';

/// A set of expression sprites showing a persona in other clothes. The
/// persona's own `expressionSprites` are its default outfit.
class PersonaOutfit {
  final String id;
  final String name;

  /// What the clothing looks like, as given to the image model.
  final String description;

  /// Emotion label → image path relative to the app documents directory.
  final Map<String, String> sprites;

  const PersonaOutfit({
    required this.id,
    required this.name,
    this.description = '',
    this.sprites = const {},
  });

  PersonaOutfit copyWith({
    String? name,
    String? description,
    Map<String, String>? sprites,
  }) =>
      PersonaOutfit(
        id: id,
        name: name ?? this.name,
        description: description ?? this.description,
        sprites: sprites ?? this.sprites,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        if (description.isNotEmpty) 'description': description,
        'sprites': sprites,
      };

  static PersonaOutfit? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final name = raw['name'];
    if (id is! String || id.isEmpty || name is! String) return null;
    final sprites = <String, String>{};
    final rawSprites = raw['sprites'];
    if (rawSprites is Map) {
      for (final e in rawSprites.entries) {
        if (e.key is String && e.value is String) {
          sprites[e.key as String] = e.value as String;
        }
      }
    }
    return PersonaOutfit(
      id: id,
      name: name,
      description: raw['description'] is String
          ? raw['description'] as String
          : '',
      sprites: sprites,
    );
  }
}

/// A saved system prompt that can be reused across chats.
/// When persona fields (avatarPath, color, defaultModelId) are set,
/// it acts as a full "Persona" for group chat use.
class SystemPrompt {
  static const Object _unset = Object();
  final String id;
  final String name;
  final String content;
  final List<String>?
      boundModelIds; // Models this prompt is associated with (null = all models)
  final DateTime createdAt;
  final DateTime updatedAt;

  // Persona fields (optional — upgrades a system prompt into a persona)
  final String? avatarPath; // Custom avatar image path
  /// Face focus for circular bubble avatars (−1…1). Null → slight upper bias.
  final double? avatarFocusX;
  final double? avatarFocusY;

  /// Zoom into face for bubble crop (≥1). Null → 1.0.
  final double? avatarFocusScale;

  /// Framing of expression sprites when they are used as the message avatar
  /// (same meaning as the avatar focus fields). Null → top of the image at
  /// 1× zoom. One framing covers every sprite, since a set shares its pose.
  final double? spriteFocusX;
  final double? spriteFocusY;
  final double? spriteFocusScale;

  /// Appearance prompt (hair, eyes, clothing, art style) last used to
  /// generate this persona's sprites; reused when a missing expression is
  /// created while chatting.
  final String? spriteAppearance;

  /// Scene picture shown behind this persona's one-to-one chats, relative
  /// to the app documents directory. A wallpaper chosen for a single chat
  /// still wins; this replaces only the global wallpaper.
  final String? sceneBackgroundPath;

  /// Cached glass-frame colors from the avatar (ARGB). Avoids re-scanning on open.
  final int? palettePrimary;
  final int? paletteSecondary;
  final int? color; // Accent color for chat bubble border/name (as ARGB int)
  final String?
      defaultModelId; // Preferred model id for this persona (within defaultProviderKind)
  /// Provider this persona prefers. One of:
  ///   - `null`  → not bound; uses the chat's active provider
  ///   - `'lmStudio'`
  ///   - `'onDeviceGguf'`
  ///   - `'onDeviceMlx'`
  ///   - `'cloud'`  (requires [defaultCloudProviderId])
  /// Apple Intelligence is currently unsupported as a persona binding.
  final String? defaultProviderKind;

  /// When [defaultProviderKind] is `'cloud'`, the id of the configured
  /// `CloudApiProvider` to use. Ignored otherwise.
  final String? defaultCloudProviderId;
  final int?
      imageGenSeed; // Per-persona seed for A1111 image gen (-1 = random, null = use global)
  /// ComfyUI saved-workflow path for this persona. Null = use global
  /// [AppSettings.comfyUiWorkflowPath] / JSON / default. Ignored when the
  /// active image provider is not ComfyUI.
  final String? comfyUiWorkflowPath;

  /// Optional ComfyUI API-format workflow JSON for this persona.
  /// Used when [comfyUiWorkflowPath] is null/empty. Null = use global
  /// [AppSettings.comfyUiWorkflowJson] / default.
  final String? comfyUiWorkflowJson;

  /// Kokoro TTS speaker ID (0–10). Null = use the global voice setting.
  final int? kokoroSpeakerId;

  /// Kokoro speech speed (0.5–2.0). Null = use the global speed setting.
  final double? kokoroSpeed;

  /// ElevenLabs `voice_id` from the user's library. Null = global ElevenLabs voice.
  final String? elevenLabsVoiceId;

  /// Grok TTS `voice_id`. Null = global Grok voice.
  final String? grokVoiceId;

  /// When false, memory is neither injected nor extracted while this persona
  /// is active (1:1 and group chat). Defaults to true for existing personas.
  final bool shareMemories;

  /// Memory categories this persona may receive when [shareMemories] is true.
  /// Keys match Memory screen categories: personal, preference, technical,
  /// work, general.
  ///
  /// `null` ⇒ all categories (backward compatible default).
  /// Non-empty ⇒ only those categories are injected.
  /// Empty ⇒ share is on but no categories selected (injects nothing).
  final List<String>? sharedMemoryCategories;

  /// Where memories learned during this persona's chats are filed.
  ///
  /// - [MemoryScope.global] — normal assistant behaviour, facts go to the
  ///   shared pool every chat can see.
  /// - [MemoryScope.private] — facts about the user that only this persona
  ///   should know (a therapist or journal persona).
  /// - [MemoryScope.lore] — roleplay continuity notes about the story, kept
  ///   out of every other chat and never presented as facts about the user.
  final MemoryScope memoryWriteScope;

  /// When true (Pro), [customParams] overlay model/global params whenever
  /// this persona is active. Off keeps the snapshot so toggling back restores it.
  final bool useCustomParams;

  /// Optional full Model Parameters snapshot for this persona.
  final ParamPreset? customParams;

  /// Assistant message posted when a new chat starts with this persona
  /// (SillyTavern `first_mes`). Null = the chat starts empty.
  final String? greeting;

  /// Other opening messages from an imported character card. One is picked
  /// at random alongside [greeting] when a chat starts.
  final List<String>? alternateGreetings;

  /// Expression sprites: emotion label (see `kExpressionLabels`) → image
  /// path relative to the app documents directory.
  final Map<String, String>? expressionSprites;

  /// Other outfits: further sprite sets of the same character in different
  /// clothes. Null or empty = only the default set.
  final List<PersonaOutfit>? outfits;

  /// The outfit the persona is wearing ([PersonaOutfit.id]); null = the
  /// default set.
  final String? activeOutfitId;

  SystemPrompt({
    required this.id,
    required this.name,
    required this.content,
    this.boundModelIds,
    required this.createdAt,
    required this.updatedAt,
    this.avatarPath,
    this.avatarFocusX,
    this.avatarFocusY,
    this.avatarFocusScale,
    this.spriteFocusX,
    this.spriteFocusY,
    this.spriteFocusScale,
    this.spriteAppearance,
    this.sceneBackgroundPath,
    this.palettePrimary,
    this.paletteSecondary,
    this.color,
    this.defaultModelId,
    this.defaultProviderKind,
    this.defaultCloudProviderId,
    this.imageGenSeed,
    this.comfyUiWorkflowPath,
    this.comfyUiWorkflowJson,
    this.kokoroSpeakerId,
    this.kokoroSpeed,
    this.elevenLabsVoiceId,
    this.grokVoiceId,
    this.shareMemories = true,
    this.sharedMemoryCategories,
    this.memoryWriteScope = MemoryScope.global,
    this.useCustomParams = false,
    this.customParams,
    this.greeting,
    this.alternateGreetings,
    this.expressionSprites,
    this.outfits,
    this.activeOutfitId,
  });

  /// The outfit being worn, or null for the default set (also when the
  /// saved id no longer matches an outfit).
  PersonaOutfit? get activeOutfit {
    final id = activeOutfitId;
    if (id == null) return null;
    for (final o in outfits ?? const <PersonaOutfit>[]) {
      if (o.id == id) return o;
    }
    return null;
  }

  /// The sprites shown in chat: the worn outfit's, else the default set.
  Map<String, String>? get activeSprites =>
      activeOutfit?.sprites ?? expressionSprites;

  /// This persona with [sprites] as the set it is wearing.
  SystemPrompt withActiveSprites(Map<String, String> sprites) {
    final worn = activeOutfit;
    if (worn == null) {
      return sprites.isEmpty
          ? copyWith(clearExpressionSprites: true)
          : copyWith(expressionSprites: sprites);
    }
    return copyWith(outfits: [
      for (final o in outfits!)
        o.id == worn.id ? o.copyWith(sprites: sprites) : o,
    ]);
  }

  /// Whether the set being worn has at least one expression sprite.
  bool get hasExpressionSprites => activeSprites?.isNotEmpty ?? false;

  /// Whether this system prompt has persona fields configured
  bool get isPersona =>
      avatarPath != null ||
      color != null ||
      defaultModelId != null ||
      defaultProviderKind != null ||
      kokoroSpeakerId != null ||
      kokoroSpeed != null ||
      elevenLabsVoiceId != null ||
      grokVoiceId != null ||
      greeting != null ||
      hasExpressionSprites;

  SystemPrompt copyWith({
    String? id,
    String? name,
    String? content,
    List<String>? boundModelIds,
    bool clearBoundModels = false,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? avatarPath,
    bool clearAvatar = false,
    double? avatarFocusX,
    double? avatarFocusY,
    double? avatarFocusScale,
    bool clearAvatarFocus = false,
    double? spriteFocusX,
    double? spriteFocusY,
    double? spriteFocusScale,
    bool clearSpriteFocus = false,
    String? spriteAppearance,
    String? sceneBackgroundPath,
    bool clearSceneBackground = false,
    int? palettePrimary,
    int? paletteSecondary,
    bool clearPalette = false,
    int? color,
    bool clearColor = false,
    String? defaultModelId,
    bool clearDefaultModel = false,
    String? defaultProviderKind,
    bool clearDefaultProvider = false,
    String? defaultCloudProviderId,
    bool clearDefaultCloudProvider = false,
    int? imageGenSeed,
    bool clearImageGenSeed = false,
    String? comfyUiWorkflowPath,
    bool clearComfyUiWorkflowPath = false,
    String? comfyUiWorkflowJson,
    bool clearComfyUiWorkflowJson = false,
    int? kokoroSpeakerId,
    bool clearKokoroSpeaker = false,
    double? kokoroSpeed,
    bool clearKokoroSpeed = false,
    String? elevenLabsVoiceId,
    bool clearElevenLabsVoice = false,
    String? grokVoiceId,
    bool clearGrokVoice = false,
    bool? shareMemories,
    List<String>? sharedMemoryCategories,
    bool clearSharedMemoryCategories = false,
    MemoryScope? memoryWriteScope,
    bool? useCustomParams,
    Object? customParams = _unset,
    bool clearCustomParams = false,
    String? greeting,
    bool clearGreeting = false,
    List<String>? alternateGreetings,
    bool clearAlternateGreetings = false,
    Map<String, String>? expressionSprites,
    List<PersonaOutfit>? outfits,
    String? activeOutfitId,
    bool clearActiveOutfit = false,
    bool clearExpressionSprites = false,
  }) {
    return SystemPrompt(
      id: id ?? this.id,
      name: name ?? this.name,
      content: content ?? this.content,
      boundModelIds:
          clearBoundModels ? null : (boundModelIds ?? this.boundModelIds),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      avatarPath: clearAvatar ? null : (avatarPath ?? this.avatarPath),
      avatarFocusX: clearAvatar || clearAvatarFocus
          ? null
          : (avatarFocusX ?? this.avatarFocusX),
      avatarFocusY: clearAvatar || clearAvatarFocus
          ? null
          : (avatarFocusY ?? this.avatarFocusY),
      avatarFocusScale: clearAvatar || clearAvatarFocus
          ? null
          : (avatarFocusScale ?? this.avatarFocusScale),
      spriteFocusX:
          clearSpriteFocus ? null : (spriteFocusX ?? this.spriteFocusX),
      spriteFocusY:
          clearSpriteFocus ? null : (spriteFocusY ?? this.spriteFocusY),
      spriteFocusScale: clearSpriteFocus
          ? null
          : (spriteFocusScale ?? this.spriteFocusScale),
      spriteAppearance: spriteAppearance ?? this.spriteAppearance,
      sceneBackgroundPath: clearSceneBackground
          ? null
          : (sceneBackgroundPath ?? this.sceneBackgroundPath),
      palettePrimary: clearAvatar || clearPalette
          ? null
          : (palettePrimary ?? this.palettePrimary),
      paletteSecondary: clearAvatar || clearPalette
          ? null
          : (paletteSecondary ?? this.paletteSecondary),
      color: clearColor ? null : (color ?? this.color),
      defaultModelId:
          clearDefaultModel ? null : (defaultModelId ?? this.defaultModelId),
      defaultProviderKind: clearDefaultProvider
          ? null
          : (defaultProviderKind ?? this.defaultProviderKind),
      defaultCloudProviderId: clearDefaultCloudProvider
          ? null
          : (defaultCloudProviderId ?? this.defaultCloudProviderId),
      imageGenSeed:
          clearImageGenSeed ? null : (imageGenSeed ?? this.imageGenSeed),
      comfyUiWorkflowPath: clearComfyUiWorkflowPath
          ? null
          : (comfyUiWorkflowPath ?? this.comfyUiWorkflowPath),
      comfyUiWorkflowJson: clearComfyUiWorkflowJson
          ? null
          : (comfyUiWorkflowJson ?? this.comfyUiWorkflowJson),
      kokoroSpeakerId:
          clearKokoroSpeaker ? null : (kokoroSpeakerId ?? this.kokoroSpeakerId),
      kokoroSpeed: clearKokoroSpeed ? null : (kokoroSpeed ?? this.kokoroSpeed),
      elevenLabsVoiceId: clearElevenLabsVoice
          ? null
          : (elevenLabsVoiceId ?? this.elevenLabsVoiceId),
      grokVoiceId: clearGrokVoice ? null : (grokVoiceId ?? this.grokVoiceId),
      shareMemories: shareMemories ?? this.shareMemories,
      sharedMemoryCategories: clearSharedMemoryCategories
          ? null
          : (sharedMemoryCategories ?? this.sharedMemoryCategories),
      memoryWriteScope: memoryWriteScope ?? this.memoryWriteScope,
      useCustomParams: useCustomParams ?? this.useCustomParams,
      customParams: clearCustomParams
          ? null
          : (identical(customParams, _unset)
              ? this.customParams
              : customParams as ParamPreset?),
      greeting: clearGreeting ? null : (greeting ?? this.greeting),
      alternateGreetings: clearAlternateGreetings
          ? null
          : (alternateGreetings ?? this.alternateGreetings),
      expressionSprites: clearExpressionSprites
          ? null
          : (expressionSprites ?? this.expressionSprites),
      outfits: outfits ?? this.outfits,
      activeOutfitId:
          clearActiveOutfit ? null : (activeOutfitId ?? this.activeOutfitId),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'content': content,
        'boundModelIds': boundModelIds,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        if (avatarPath != null) 'avatarPath': avatarPath,
        if (avatarFocusX != null) 'avatarFocusX': avatarFocusX,
        if (avatarFocusY != null) 'avatarFocusY': avatarFocusY,
        if (avatarFocusScale != null) 'avatarFocusScale': avatarFocusScale,
        if (spriteFocusX != null) 'spriteFocusX': spriteFocusX,
        if (spriteFocusY != null) 'spriteFocusY': spriteFocusY,
        if (spriteFocusScale != null) 'spriteFocusScale': spriteFocusScale,
        if (spriteAppearance != null) 'spriteAppearance': spriteAppearance,
        if (sceneBackgroundPath != null)
          'sceneBackgroundPath': sceneBackgroundPath,
        if (palettePrimary != null) 'palettePrimary': palettePrimary,
        if (paletteSecondary != null) 'paletteSecondary': paletteSecondary,
        if (color != null) 'color': color,
        if (defaultModelId != null) 'defaultModelId': defaultModelId,
        if (defaultProviderKind != null)
          'defaultProviderKind': defaultProviderKind,
        if (defaultCloudProviderId != null)
          'defaultCloudProviderId': defaultCloudProviderId,
        if (imageGenSeed != null) 'imageGenSeed': imageGenSeed,
        if (comfyUiWorkflowPath != null && comfyUiWorkflowPath!.isNotEmpty)
          'comfyUiWorkflowPath': comfyUiWorkflowPath,
        if (comfyUiWorkflowJson != null && comfyUiWorkflowJson!.isNotEmpty)
          'comfyUiWorkflowJson': comfyUiWorkflowJson,
        if (kokoroSpeakerId != null) 'kokoroSpeakerId': kokoroSpeakerId,
        if (kokoroSpeed != null) 'kokoroSpeed': kokoroSpeed,
        if (elevenLabsVoiceId != null) 'elevenLabsVoiceId': elevenLabsVoiceId,
        if (grokVoiceId != null) 'grokVoiceId': grokVoiceId,
        'shareMemories': shareMemories,
        if (sharedMemoryCategories != null)
          'sharedMemoryCategories': sharedMemoryCategories,
        'memoryWriteScope': memoryWriteScope.name,
        'useCustomParams': useCustomParams,
        if (customParams != null) 'customParams': customParams!.toJson(),
        if (greeting != null && greeting!.isNotEmpty) 'greeting': greeting,
        if (alternateGreetings != null && alternateGreetings!.isNotEmpty)
          'alternateGreetings': alternateGreetings,
        if (expressionSprites != null && expressionSprites!.isNotEmpty)
          'expressionSprites': expressionSprites,
        if (outfits != null && outfits!.isNotEmpty)
          'outfits': [for (final o in outfits!) o.toJson()],
        if (activeOutfitId != null) 'activeOutfitId': activeOutfitId,
      };

  factory SystemPrompt.fromJson(Map<String, dynamic> json) => SystemPrompt(
        id: json['id'] as String,
        name: json['name'] as String,
        content: json['content'] as String,
        boundModelIds: (json['boundModelIds'] as List?)?.cast<String>(),
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
        avatarPath: json['avatarPath'] as String?,
        avatarFocusX: (json['avatarFocusX'] as num?)?.toDouble(),
        avatarFocusY: (json['avatarFocusY'] as num?)?.toDouble(),
        avatarFocusScale: (json['avatarFocusScale'] as num?)?.toDouble(),
        spriteFocusX: (json['spriteFocusX'] as num?)?.toDouble(),
        spriteFocusY: (json['spriteFocusY'] as num?)?.toDouble(),
        spriteFocusScale: (json['spriteFocusScale'] as num?)?.toDouble(),
        spriteAppearance: json['spriteAppearance'] as String?,
        sceneBackgroundPath: json['sceneBackgroundPath'] as String?,
        palettePrimary: _parseArgb(json['palettePrimary']),
        paletteSecondary: _parseArgb(json['paletteSecondary']),
        color: _parseArgb(json['color']),
        defaultModelId: json['defaultModelId'] as String?,
        defaultProviderKind: json['defaultProviderKind'] as String?,
        defaultCloudProviderId: json['defaultCloudProviderId'] as String?,
        imageGenSeed: (json['imageGenSeed'] as num?)?.toInt(),
        comfyUiWorkflowPath: _nonEmptyString(json['comfyUiWorkflowPath']),
        comfyUiWorkflowJson: _nonEmptyString(json['comfyUiWorkflowJson']),
        kokoroSpeakerId: (json['kokoroSpeakerId'] as num?)?.toInt(),
        kokoroSpeed: (json['kokoroSpeed'] as num?)?.toDouble(),
        elevenLabsVoiceId: _nonEmptyString(json['elevenLabsVoiceId']),
        grokVoiceId: _nonEmptyString(json['grokVoiceId']),
        shareMemories: json['shareMemories'] as bool? ?? true,
        sharedMemoryCategories:
            (json['sharedMemoryCategories'] as List?)?.cast<String>(),
        memoryWriteScope: memoryScopeFromWire(json['memoryWriteScope']),
        useCustomParams: json['useCustomParams'] as bool? ?? false,
        customParams: _parseCustomParams(json['customParams']),
        greeting: _nonEmptyString(json['greeting']),
        alternateGreetings: (json['alternateGreetings'] as List?)
            ?.map((e) => e.toString())
            .where((e) => e.trim().isNotEmpty)
            .toList(),
        expressionSprites: _parseSprites(json['expressionSprites']),
        outfits: json['outfits'] is List
            ? [
                for (final o in json['outfits'] as List)
                  if (PersonaOutfit.fromJson(o) != null)
                    PersonaOutfit.fromJson(o)!,
              ]
            : null,
        activeOutfitId: json['activeOutfitId'] as String?,
      );

  static Map<String, String>? _parseSprites(dynamic raw) {
    if (raw is! Map) return null;
    final out = <String, String>{};
    raw.forEach((k, v) {
      final key = k.toString().trim();
      final path = v?.toString().trim() ?? '';
      if (key.isNotEmpty && path.isNotEmpty) out[key] = path;
    });
    return out.isEmpty ? null : out;
  }

  static ParamPreset? _parseCustomParams(dynamic raw) {
    if (raw is! Map) return null;
    return ParamPreset.fromJson(Map<String, dynamic>.from(raw));
  }

  static int? _parseArgb(dynamic raw) {
    if (raw == null) return null;
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    return int.tryParse(raw.toString());
  }

  static String? _nonEmptyString(dynamic raw) {
    if (raw is! String) return null;
    final trimmed = raw.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Check if this prompt is bound to a specific model
  bool isBoundToModel(String modelId) {
    if (boundModelIds == null || boundModelIds!.isEmpty) {
      return true; // Unbound = available for all
    }
    return boundModelIds!.contains(modelId);
  }

  /// Get display text for bound models
  String get boundModelsDisplay {
    if (boundModelIds == null || boundModelIds!.isEmpty) return 'All models';
    if (boundModelIds!.length == 1) return boundModelIds!.first.split('/').last;
    return '${boundModelIds!.length} models';
  }
}
