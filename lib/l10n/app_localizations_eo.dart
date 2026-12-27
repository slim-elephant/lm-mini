// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Esperanto (`eo`).
class AppLocalizationsEo extends AppLocalizations {
  AppLocalizationsEo([String locale = 'eo']) : super(locale);

  @override
  String get appTitle => 'LM Mini';

  @override
  String get splashTagline => 'loka AI-babilo';

  @override
  String get homeTitle => 'LM Mini';

  @override
  String get homeSearchHint => 'Serĉi konversaciojn...';

  @override
  String get allConversations => 'Ĉiuj konversacioj';

  @override
  String get noFoldersTitle => 'Ankoraŭ neniu dosierujo';

  @override
  String get noFoldersSubtitle => 'Kreu dosierujojn por ordigi viajn babilojn';

  @override
  String get noConversationsTitle => 'Ankoraŭ neniu konversacio';

  @override
  String get noConversationsSubtitle => 'Komencu novan babilon por ekuzi';

  @override
  String get newChat => 'Nova babilo';

  @override
  String conversationCount(int count) {
    return '$count konversacio(j)';
  }

  @override
  String get noModelsAvailable =>
      'Neniu modelo disponeblas. Bonvolu kontroli vian konekton al LM Studio.';

  @override
  String get noVisionModelAvailable =>
      'Neniu modelo kun vidkapablo disponeblas. Bonvolu ŝargi vidmodelon en LM Studio.';

  @override
  String get deleteConversationTitle => 'Forigi konversacion';

  @override
  String get deleteConversationMessage =>
      'Ĉu vi certe volas forigi ĉi tiun konversacion? Ĉi tiu ago ne estas malfarebla.';

  @override
  String get renameConversationTitle => 'Alinomi konversacion';

  @override
  String get conversationTitleLabel => 'Titolo de la konversacio';

  @override
  String get deleteFolderTitle => 'Forigi dosierujon';

  @override
  String get deleteFolderMessage =>
      'Tio ne forigos la konversaciojn en ĉi tiu dosierujo.';

  @override
  String get moveToFolderTitle => 'Movi al dosierujo';

  @override
  String get noFolder => 'Neniu dosierujo';

  @override
  String get cancel => 'Nuligi';

  @override
  String get delete => 'Forigi';

  @override
  String get save => 'Konservi';

  @override
  String get close => 'Fermi';

  @override
  String get ok => 'Bone';

  @override
  String get add => 'Aldoni';

  @override
  String get edit => 'Redakti';

  @override
  String get reset => 'Restarigi';

  @override
  String get retry => 'Reprovi';

  @override
  String get search => 'Serĉi';

  @override
  String get copy => 'Kopii';

  @override
  String get copied => 'Kopiite!';

  @override
  String get copiedToClipboard => 'Kopiite al la tondujo';

  @override
  String get dismiss => 'Fermi';

  @override
  String get configure => 'Agordi';

  @override
  String get rename => 'Alinomi';

  @override
  String get duplicate => 'Duobligi';

  @override
  String get enabled => 'Ŝaltita';

  @override
  String get disabled => 'Malŝaltita';

  @override
  String get active => 'Aktiva';

  @override
  String get none => 'Neniu';

  @override
  String get auto => 'Aŭtomate';

  @override
  String get custom => 'Propra';

  @override
  String get change => 'Ŝanĝi';

  @override
  String get chatDefaultTitle => 'Babilo';

  @override
  String get searchMessagesTooltip => 'Serĉi mesaĝojn';

  @override
  String get chatSettingsMenuItem => 'Agordoj de la babilo';

  @override
  String get appearanceMenuItem => 'Aspekto';

  @override
  String get exportAsPdf => 'Eksporti kiel PDF';

  @override
  String get exportAsTxt => 'Eksporti kiel TXT';

  @override
  String get exportAsMarkdown => 'Eksporti kiel Markdown';

  @override
  String get exportAsJson => 'Eksporti kiel JSON';

  @override
  String get exportAsObsidian => 'Eksporti por Obsidian';

  @override
  String get copyToClipboard => 'Kopii al la tondujo';

  @override
  String get exportAndShare => 'Eksporti kaj kunhavigi';

  @override
  String get freeFormats => 'Normaj';

  @override
  String get premiumFormats => 'Pro-formatoj';

  @override
  String get chatExported => 'Babilo eksportita';

  @override
  String get noModelSelectedTitle => 'Neniu modelo elektita';

  @override
  String get noModelSelectedSubtitle =>
      'Bonvolu elekti modelon en la agordoj por ekbabili';

  @override
  String get openSettings => 'Malfermi la agordojn';

  @override
  String connectionError(String error) {
    return 'Konekta eraro: $error';
  }

  @override
  String get startConversation => 'Saluton! Kiel mi povas helpi vin hodiaŭ?';

  @override
  String get typeMessageToBegin =>
      'Elektu sugeston sube aŭ tajpu mesaĝon por komenci';

  @override
  String get searchMessagesTitle => 'Serĉi mesaĝojn';

  @override
  String get searchQueryHint => 'Enigu serĉvortojn...';

  @override
  String get semanticSearchInfo =>
      'Semantika serĉo uzas AI por trovi rilatajn mesaĝojn laŭ signifo, ne nur laŭ ŝlosilvortoj.';

  @override
  String get noMessagesToSearch => 'Neniu mesaĝo por serĉi';

  @override
  String get searchResults => 'Serĉrezultoj';

  @override
  String searchResultsFor(int count, String query) {
    return '$count trafo(j) por \"$query\"';
  }

  @override
  String get noMessagesFound => 'Neniu mesaĝo trovita';

  @override
  String get tryDifferentSearch => 'Provu aliajn serĉvortojn';

  @override
  String get chatCustomizationSaved => 'Adapto de la babilo konservita';

  @override
  String get noMessagesToExport => 'Neniu mesaĝo por eksporti';

  @override
  String get exportingChat => 'Eksportado de la babilo...';

  @override
  String get chatExportedAsPdf => 'Babilo eksportita kiel PDF';

  @override
  String get chatExportedAsTxt => 'Babilo eksportita kiel TXT';

  @override
  String exportFailed(String error) {
    return 'Eksporto malsukcesis: $error';
  }

  @override
  String get chatSettingsUpdated =>
      'Agordoj de la babilo ĝisdatigitaj (anstataŭ la ĝeneralaj agordoj)';

  @override
  String get chatSettingsReset =>
      'Agordoj de la babilo restarigitaj al la ĝeneralaj defaŭltoj';

  @override
  String get you => 'Vi';

  @override
  String get assistant => 'Asistanto';

  @override
  String get yesterday => 'Hieraŭ';

  @override
  String get showDetails => 'Montri detalojn';

  @override
  String get hideDetails => 'Kaŝi detalojn';

  @override
  String get settingsTitle => 'Agordoj';

  @override
  String get settingsAdvancedMode => 'Altnivelaj';

  @override
  String get settingsAdvancedModeTooltip =>
      'Montri teknikajn opciojn por spertaj uzantoj';

  @override
  String get serverSection => 'SERVILO';

  @override
  String get serverUrlLabel => 'URL de la servilo';

  @override
  String get serverUrlHint => 'http://localhost:1234';

  @override
  String get testConnectionRequired => 'Testi la konekton (deviga)';

  @override
  String get testConnection => 'Testi la konekton';

  @override
  String get modelsSection => 'MODELOJ';

  @override
  String get modelSelection => 'Elekto de modelo';

  @override
  String get noModelSelected => 'Neniu modelo elektita';

  @override
  String get modelParameters => 'Parametroj de la modelo';

  @override
  String get modelParametersSubtitle => 'Temperaturo, ĵetonoj, punoj';

  @override
  String get modelParametersHelpTooltip => 'Kion signifas ĉi tiuj agordoj';

  @override
  String get modelParametersHelpTitle => 'Rapida gvidilo';

  @override
  String get modelParametersHelpIntro =>
      'Simplaj konsiloj por ĉiu agordo. Lasu la defaŭltojn, se vi ne certas — vi ĉiam povos ŝanĝi ilin poste. Kelkaj opcioj aperas nur por via nuna AI-provizanto.';

  @override
  String get topKHelp =>
      'Kiom da vortelektoj la AI konsideras. Malpli = pli sekure kaj antaŭvideble; 0 = sen limo.';

  @override
  String get reasoningHelp =>
      'Ŝaltas aŭ malŝaltas la pensan reĝimon por rezonaj modeloj. Malŝaltita = pli rapidaj respondoj sen pensospuro; Ŝaltita (aŭ nivelo) petas la modelon pensi paŝon post paŝo. Ne ĉiuj rezonaj modeloj subtenas malŝalton de pensado.';

  @override
  String get reasoningHelpShort =>
      'Ŝaltas aŭ malŝaltas pensadon. Ne ĉiuj modeloj subtenas malŝalton.';

  @override
  String get systemPrompts => 'Roluloj kaj sistemaj instrukcioj';

  @override
  String get defaultPrompt => 'Defaŭlta instrukcio';

  @override
  String get appearanceSection => 'ASPEKTO';

  @override
  String get appearance => 'Aspekto';

  @override
  String get appearanceSubtitle => 'Etoso, fonoj, profilbildoj';

  @override
  String get supportSection => 'SUBTENO';

  @override
  String get rateApp => 'Taksi LM Mini';

  @override
  String get rateAppSubtitle =>
      'Ĉu vi ŝatas la apon? Lasu recenzon en la App Store ⭐';

  @override
  String get hfBrowseTitle => 'Elŝuti el Hugging Face';

  @override
  String get hfBrowseSubtitle =>
      'Foliumu GGUF-modelojn — API-ŝlosilo ne necesas';

  @override
  String get hfBrowseTab => 'Foliumi';

  @override
  String get hfPasteTab => 'Alglui ligilon';

  @override
  String get hfSearchHint => 'Serĉi GGUF-modelojn…';

  @override
  String get hfLoadingModels => 'Serĉado en Hugging Face…';

  @override
  String get hfNoModelsFound => 'Neniu modelo trovita';

  @override
  String get hfNoModelsHint =>
      'Provu alian serĉvorton aŭ malŝaltu la filtrilon LM Studio.';

  @override
  String get hfLmStudioFilter => 'Kongrua kun LM Studio';

  @override
  String get hfLmStudioFilterHint =>
      'Nur modeloj, kiujn Hugging Face listigas kiel funkciantajn kun LM Studio';

  @override
  String get hfChatModelsFilter => 'Babilmodeloj';

  @override
  String get hfChatBadge => 'Babilo';

  @override
  String get hfLmStudioBadge => 'LM Studio';

  @override
  String get hfPasteUrlHint => 'https://huggingface.co/owner/repo';

  @override
  String get hfModelInfo => 'Informoj pri la modelo';

  @override
  String hfDownloadsCount(String count) {
    return '$count elŝutoj';
  }

  @override
  String hfLikesCount(String count) {
    return '$count ŝatoj';
  }

  @override
  String hfPipelineTag(String tag) {
    return 'Tasko: $tag';
  }

  @override
  String hfBaseModel(String model) {
    return 'Baza modelo: $model';
  }

  @override
  String hfLicense(String license) {
    return 'Permesilo: $license';
  }

  @override
  String get hfTagsSection => 'Etikedoj';

  @override
  String get hfQuantPickerHint =>
      'Pli malalta kvantumigo = pli malgranda dosiero. Q4_K_M estas bona ekvilibro por plej multaj aparatoj.';

  @override
  String get hfBackToModels => 'Reen al la modeloj';

  @override
  String hfGgufFilesCount(int count) {
    return '$count GGUF-dosiero(j) disponebla(j)';
  }

  @override
  String get hfDownloadInBackground =>
      'Elŝuto komenciĝis — sekvu la progreson per la ŝveba butono. Vi povas plu foliumi aŭ fermi ĉi tiun panelon.';

  @override
  String get hfQuantPickerHintLmStudio =>
      'Kvantumigoj listigitaj de via servilo LM Studio. Elektu unu por elŝuti ĝin al la servilo.';

  @override
  String get hfDownloadDefaultQuant => 'Elŝuti';

  @override
  String hfDownloadFailed(String error) {
    return 'Ne eblis komenci la elŝuton: $error';
  }

  @override
  String get hfPasteInstructions =>
      'Algluu URL-on de deponejo de Hugging Face aŭ tajpu owner/repo. Poste vi elektos kvantumigon.';

  @override
  String get hfPasteInstructionsLmStudio =>
      'Algluu URL-on de Hugging Face, owner/repo aŭ modelidentigilon de LM Studio.';

  @override
  String get hfPasteLabel => 'Deponejo';

  @override
  String get hfInvalidRepo =>
      'Enigu validan URL-on de Hugging Face aŭ owner/repo.';

  @override
  String get hfRecommended => 'Rekomendata';

  @override
  String get reviewPromptTitle => 'Ĉu LM Mini plaĉas al vi?';

  @override
  String get reviewPromptMessage =>
      'Vi jam havis kelkajn bonajn babilojn! Ĉu vi bonvolus lasi rapidan takson en la Play Store?';

  @override
  String get reviewPromptRate => 'Taksi nun';

  @override
  String get reviewPromptLater => 'Eble poste';

  @override
  String get buyMeACoffee => 'Regalu min per kafo';

  @override
  String get buyMeACoffeeSubtitle => 'Helpu teni la AI plena de kafeino! 🤖';

  @override
  String get featureRequests => 'Subteno / Petoj pri funkcioj';

  @override
  String get featureRequestsSubtitle =>
      'Voĉdonu pri funkcioj aŭ sendu viajn ideojn';

  @override
  String get dataSection => 'DATUMOJ';

  @override
  String get exportAllChats => 'Eksporti ĉiujn babilojn';

  @override
  String get exportAllChatsSubtitle =>
      'Elŝuti ĉiujn konversaciojn kiel ZIP-dosieron';

  @override
  String get importChats => 'Importi babilojn';

  @override
  String get importChatsSubtitle =>
      'Importi babilajn eksportojn de LM Studio (.md aŭ .zip)';

  @override
  String importSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count babiloj sukcese importitaj',
      one: '1 babilo sukcese importita',
    );
    return '$_temp0';
  }

  @override
  String get importFailed => 'Importo malsukcesis';

  @override
  String importPartial(int imported, int skipped) {
    return '$imported importitaj, $skipped preterlasitaj';
  }

  @override
  String get importing => 'Importado...';

  @override
  String get advancedSection => 'ALTNIVELAJ FUNKCIOJ';

  @override
  String get showRuntimeInfo => 'Montri rultempajn informojn';

  @override
  String get showRuntimeInfoSubtitle =>
      'Montri la arkitekturon kaj rultempon de la modelo';

  @override
  String get embeddingModel => 'Enkorpiga modelo';

  @override
  String get enableSemanticSearch => 'Ŝalti semantikan serĉon';

  @override
  String get enableSemanticSearchSubtitle =>
      'Trovi rilatajn mesaĝojn per enkorpigoj';

  @override
  String get toolCalling => 'Ilvokado';

  @override
  String get toolCallingEnabled => 'Ilvokado ŝaltita';

  @override
  String get toolCallingDisabled => 'Ilvokado malŝaltita';

  @override
  String get legalSection => 'JURAĴOJ';

  @override
  String get privacyPolicy => 'Privateca politiko';

  @override
  String get privacyPolicySubtitle => 'La babiloj restas sur viaj aparatoj';

  @override
  String get termsOfService => 'Kondiĉoj de uzado';

  @override
  String get termsOfServiceSubtitle => 'Reguloj kaj kondiĉoj';

  @override
  String get appName => 'LM Mini';

  @override
  String get appTagline =>
      'Poŝa AI kaj kunula apo por LM Studio, Ollama kaj oMLX';

  @override
  String get couldNotOpenLink => 'Ne eblis malfermi la ligilon';

  @override
  String get apiToken => 'API-ĵetono kaj USB';

  @override
  String get tokenConfigured => 'Ĵetono agordita';

  @override
  String get optionalAuthentication => 'Nedeviga aŭtentigo';

  @override
  String get apiTokenLabel => 'API-ĵetono';

  @override
  String get apiTokenHint => 'Enigu vian API-ĵetonon de LM Studio';

  @override
  String get apiTokenHelp =>
      'Se via servilo LM Studio postulas aŭtentigon, enigu vian API-ĵetonon ĉi tie. Tio estas nedeviga kaj necesas nur se vi ŝaltis aŭtentigon en la agordoj de LM Studio.';

  @override
  String get apiTokenInfo =>
      'LM Studio 0.4.0+ subtenas API-aŭtentigon. Ŝaltu ĝin en LM Studio > Settings > Security.';

  @override
  String get actionRequired => '- Ago necesas';

  @override
  String get idleTtl => 'Senokupa vivdaŭro (TTL)';

  @override
  String get idleTtlDefault => 'Uzata estas la defaŭlto de LM Studio (60 min)';

  @override
  String idleTtlMinutes(int value) {
    return 'Aŭtomate malŝargi post $value minutoj da senokupo';
  }

  @override
  String idleTtlHoursMinutes(int hours, int mins) {
    return 'Aŭtomate malŝargi post $hours h $mins min da senokupo';
  }

  @override
  String get lmStudioDefault => 'Defaŭlto de LM Studio';

  @override
  String get fiveMinutes => '5 minutoj';

  @override
  String get fifteenMinutes => '15 minutoj';

  @override
  String get thirtyMinutes => '30 minutoj';

  @override
  String get oneHour => '1 horo';

  @override
  String get twoHours => '2 horoj';

  @override
  String connectionSuccess(int count) {
    return 'Konektite! $count modeloj ŝargitaj';
  }

  @override
  String get connectionFailed => 'Konekto malsukcesis';

  @override
  String get troubleshootingSteps => 'Paŝoj por solvi la problemon:';

  @override
  String get troubleshootStep1 => 'Certiĝu, ke LM Studio funkcias';

  @override
  String get troubleshootStep2 =>
      'En LM Studio malfermu la langeton Developer (piktogramo ⚙️)';

  @override
  String get troubleshootStep3 =>
      'Ŝaltu la ŝaltilon \"Serve on Local Network\"';

  @override
  String get troubleshootStep4 =>
      'Kontrolu, ke la servila pordo kongruas (defaŭlte: 1234)';

  @override
  String troubleshootStep5(String ip) {
    return 'Por loka konekto uzu vian IP-adreson, ekz. $ip';
  }

  @override
  String get lmStudioSettings => 'Agordoj de LM Studio';

  @override
  String get serveOnLocalNetworkHelp =>
      'La ŝaltilo \"Serve on Local Network\" devas esti ŝaltita (montrata oranĝe/verde) en la langeto Developer de LM Studio.';

  @override
  String get networkConnections => 'Retaj konektoj:';

  @override
  String get networkConnectionsTips =>
      '• Anstataŭigu \"localhost\" per la IP-adreso de via komputilo\n• Certiĝu, ke ambaŭ aparatoj estas en la sama reto\n• Kontrolu la agordojn de la fajromuro por la pordo 1234';

  @override
  String get noConversationsToExport => 'Neniu konversacio por eksporti';

  @override
  String exportingConversations(int count) {
    return 'Eksportado de $count konversacio(j)...';
  }

  @override
  String exportSuccess(int count) {
    return '$count konversacio(j) sukcese eksportita(j)';
  }

  @override
  String get languageSection => 'LINGVO';

  @override
  String get language => 'Lingvo';

  @override
  String get languageSubtitle => 'Elektu vian preferatan lingvon';

  @override
  String get systemDefault => 'Sistema defaŭlto';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Español';

  @override
  String get german => 'Deutsch';

  @override
  String get french => 'Français';

  @override
  String get russian => 'Русский';

  @override
  String get chinese => '中文';

  @override
  String get toolsCallingTitle => 'Ilvokado';

  @override
  String get toolCallingSection => 'ILVOKADO';

  @override
  String get enableToolCallingAndMcps => 'Ŝalti ilvokadon kaj MCP-ojn';

  @override
  String get enableToolCallingSubtitle =>
      'Permesi al la AI serĉi en la reto kaj voki MCP-ojn';

  @override
  String get builtInToolsSection => 'ENKONSTRUITAJ ILOJ';

  @override
  String get builtInToolsInfo =>
      'Iloj, kiujn la apo rulas loke, kiam la AI petas ilin';

  @override
  String get webSearch => 'Reta serĉo';

  @override
  String get webSearchUsingSearxng => 'Per SearXNG';

  @override
  String get webSearchDisabled =>
      'Malŝaltita (agordu SearXNG aŭ transiru al Pro)';

  @override
  String get integratedMcpsSection => 'INTEGRITAJ MCP-oj';

  @override
  String get integratedMcpsInfo =>
      'Uzu MCP-ojn, kiujn vi jam agordis en LM Studio. Simple aldonu ĉi tie iliajn nomojn el via mcp.json.';

  @override
  String get integratedMcpsAuthRequired =>
      'Integritaj MCP-oj postulas, ke aŭtentigo estu ŝaltita en LM Studio kaj ke API-ĵetono estu agordita en Agordoj → API-ĵetono.';

  @override
  String get requiresApiToken => 'Postulas API-ĵetonon';

  @override
  String get setApiTokenTooltip => 'Agordu API-ĵetonon en la agordoj por ŝalti';

  @override
  String get noIntegratedMcps => 'Neniu integrita MCP agordita';

  @override
  String get addManually => 'Aldoni permane';

  @override
  String get importMcpJson => 'Importi mcp.json';

  @override
  String get ephemeralMcpsSection => 'EFEMERAJ MCP-oj';

  @override
  String get ephemeralMcpsInfo =>
      'HTTP-MCP-serviloj sendataj kun ĉiu peto. Postulas \"Allow per-request MCPs\" en LM Studio.';

  @override
  String get requiresPerRequestMcps =>
      'Postulas: Developer → Server Settings → Allow per-request MCPs';

  @override
  String get noEphemeralMcps => 'Neniu efemera MCP agordita';

  @override
  String get addHttpMcpServer => 'Aldoni HTTP-MCP-servilon';

  @override
  String get browseExampleMcps => 'Foliumi ekzemplajn MCP-servilojn';

  @override
  String get addIntegratedMcpTitle => 'Aldoni MCP';

  @override
  String get editIntegratedMcpTitle => 'Redakti MCP';

  @override
  String get addIntegratedMcpInfo =>
      'Kopiu la nomon el la mcp.json de LM Studio kaj algluu ĝin ĉi tie. Ekzemple, se vi vidas ŝlosilon nomatan playwright, tajpu playwright.';

  @override
  String get mcpNameLabel => 'Nomo el mcp.json';

  @override
  String get mcpNameHint => 'playwright';

  @override
  String get mcpNameHelper =>
      'Nur literoj, ciferoj kaj streketoj — uzu web-search, ne web_search.';

  @override
  String get exampleMcpJsonEntry => '💡 Ekzempla ero de mcp.json:';

  @override
  String get nameIsRequired => 'Nomo estas deviga';

  @override
  String get mcpNameInvalidChars =>
      'Uzu streketojn anstataŭ substrekojn (LM Studio ne akceptas nomojn kiel web_search).';

  @override
  String get mcpNameAlreadyExists => 'Tiu MCP jam estas aldonita';

  @override
  String addedMcp(String name) {
    return '$name aldonita';
  }

  @override
  String updatedMcp(String name) {
    return '$name ĝisdatigita';
  }

  @override
  String get editMcpTooltip => 'Redakti la nomon';

  @override
  String get unlimitedToolCalls => 'Senlimaj ilvokoj';

  @override
  String get unlimitedToolCallsSubtitle =>
      'Forigi la limon de 10 vokoj por integritaj kaj efemeraj MCP-oj (ne influas Pro-serĉon)';

  @override
  String get unlimitedToolCallsOn => 'Neniu limo de iteracioj de MCP-ilvokoj';

  @override
  String get unlimitedToolCallsOff => 'Limigite al 10 iteracioj de ilvokoj';

  @override
  String get structuredOutput => 'Strukturita eligo';

  @override
  String get structuredOutputSubtitle => 'Devigi JSON-formaton de la respondo';

  @override
  String get reasoningMode => 'Rezona reĝimo';

  @override
  String get reasoningOff => 'Malŝaltita';

  @override
  String get reasoningLow => 'Malalta';

  @override
  String get reasoningMedium => 'Meza';

  @override
  String get reasoningHigh => 'Alta';

  @override
  String get reasoningOn => 'Ŝaltita';

  @override
  String get reasoningDescOff => 'Neniuj rezonspuroj';

  @override
  String get reasoningDescLow => 'Minimuma rezonado';

  @override
  String get reasoningDescMedium => 'Ekvilibra rezonado';

  @override
  String get reasoningDescHigh => 'Detala rezonado';

  @override
  String get reasoningDescOn => 'Plenaj rezonspuroj';

  @override
  String get helpSection => 'HELPO';

  @override
  String get toolCallingGuide => 'Gvidilo pri ilvokado';

  @override
  String get toolCallingGuideSubtitle => 'Lernu, kiel funkcias la iloj';

  @override
  String get searxngSetupGuide => 'Gvidilo por starigi SearXNG';

  @override
  String get searxngSetupGuideSubtitle => 'Starigu vian propran serĉservilon';

  @override
  String get webSearchConfig => 'Agordoj de la reta serĉo';

  @override
  String get howWebSearchWorks => '💡 Kiel funkcias la reta serĉo';

  @override
  String get howWebSearchWorksSteps =>
      '1. La AI decidas, ke ĝi bezonas aktualajn informojn\n2. La apo serĉas per Premiuma serĉo aŭ SearXNG\n3. La rezultoj estas resendataj al la AI\n4. La AI kunmetas respondon';

  @override
  String get searchResultsLabel => 'Serĉrezultoj: ';

  @override
  String get webSearchDisabledWarning =>
      'Reta serĉo malŝaltita. Agordu SearXNG aŭ transiru al Pro.';

  @override
  String get searxngUrlOptional => 'URL de SearXNG (nedeviga)';

  @override
  String get searxngUrlLabel => 'URL de SearXNG';

  @override
  String get searxngUrlHint => 'http://localhost:8888';

  @override
  String get quickSetupDocker => '🐳 Rapida starigo per Docker:';

  @override
  String get dockerCommand => 'docker run -d -p 8888:8080 searxng/searxng';

  @override
  String get mcpBadge => 'MCP';

  @override
  String get mcpResultBadge => 'MCP-rezulto';

  @override
  String get webSearchSourcesTitle => 'Fontoj';

  @override
  String get toolBadge => 'Ilo';

  @override
  String get resultBadge => 'Rezulto';

  @override
  String get failedToLoadImage => 'Ne eblis ŝargi la bildon';

  @override
  String get thinking => 'Pensado';

  @override
  String get think => 'Pensi';

  @override
  String thoughtFor(String duration) {
    return 'Pensis dum $duration';
  }

  @override
  String get performanceStats => 'Statistiko pri rendimento';

  @override
  String get regenerate => 'Regeneri';

  @override
  String get editMessage => 'Redakti mesaĝon';

  @override
  String get editMessageHint => 'Redaktu vian mesaĝon...';

  @override
  String get saveAndRegenerate => 'Konservi kaj regeneri';

  @override
  String get deleteMessage => 'Forigi mesaĝon';

  @override
  String get deleteMessageConfirm =>
      'Ĉu vi certe volas forigi ĉi tiun mesaĝon?';

  @override
  String get mcpCallTitle => 'MCP-voko';

  @override
  String get mcpResultTitle => 'MCP-rezulto';

  @override
  String get toolCallTitle => 'Ilvoko';

  @override
  String get toolResultTitle => 'Rezulto de ilo';

  @override
  String get attachFile => 'Alligi dosieron';

  @override
  String get photoLibrary => 'Fotaro';

  @override
  String get attachImagesForVision => 'Alligi bildojn por vida analizo';

  @override
  String get requiresVisionModel => 'Postulas modelon kun vidkapablo';

  @override
  String get takePhoto => 'Foti';

  @override
  String get captureImageWithCamera => 'Fari bildon per la fotilo';

  @override
  String get imageFromFiles => 'Bildo el Dosieroj';

  @override
  String get pickImageFromFilesApp => 'Elekti bildon el la apo Dosieroj';

  @override
  String get attachDocuments => 'Dokumentoj';

  @override
  String get attachDocumentsSubtitle =>
      'PDF, Markdown, Excel (.xlsx), CSV, teksto, kodo kaj pli';

  @override
  String get textFileTxt => 'Teksta dosiero (.txt)';

  @override
  String get attachPlainText => 'Alligi dokumentojn kun plata teksto';

  @override
  String get csvFileCsv => 'CSV-dosiero (.csv)';

  @override
  String get attachSpreadsheetData => 'Alligi datumojn de kalkultabelo';

  @override
  String get pdfDocumentPdf => 'PDF-dokumento (.pdf)';

  @override
  String get attachPdfDocuments => 'Alligi PDF-dokumentojn';

  @override
  String get mcpLabel => 'MCP:';

  @override
  String get typeMessageHint => 'Tajpu mesaĝon...';

  @override
  String get attachFilesTooltip => 'Alligi dosierojn';

  @override
  String get customizeChat => 'Adapti la babilon';

  @override
  String get overrideGlobalAppearance =>
      'Anstataŭigi la ĝeneralajn aspektajn agordojn por ĉi tiu babilo';

  @override
  String get background => 'Fono';

  @override
  String get userAvatar => 'Profilbildo de la uzanto';

  @override
  String get assistantAvatar => 'Profilbildo de la asistanto';

  @override
  String get colorsSection => 'Koloroj';

  @override
  String get userBubble => 'Veziko de la uzanto';

  @override
  String get userText => 'Teksto de la uzanto';

  @override
  String get assistantBubble => 'Veziko de la asistanto';

  @override
  String get assistantText => 'Teksto de la asistanto';

  @override
  String get darkOverlay => 'Malheligi la fonbildon';

  @override
  String get darkOverlayDescription =>
      'Kiom malheligi la fonbildon malantaŭ via babilo';

  @override
  String get usingGlobal => 'Uzata estas la ĝenerala';

  @override
  String get useGlobal => 'Uzi la ĝeneralan';

  @override
  String get setCustom => 'Agordi propran';

  @override
  String get customColor => 'Propra koloro';

  @override
  String get defaultThemeColor => 'Defaŭlta koloro de la etoso';

  @override
  String get resetToDefault => 'Restarigi la defaŭlton';

  @override
  String get pickAColor => 'Elektu koloron';

  @override
  String get chatSettingsTitle => 'Agordoj de la babilo';

  @override
  String get overrideGlobalSettings =>
      'Anstataŭigi la ĝeneralajn agordojn nur por ĉi tiu babilo';

  @override
  String get resetAll => 'Restarigi ĉion';

  @override
  String get modelOverride => 'Modelo';

  @override
  String get noneSelected => 'Neniu elektita';

  @override
  String get systemPromptOverride => 'Rolulo';

  @override
  String get saved => 'Konservitaj';

  @override
  String get noSavedPromptsInfo =>
      'Neniu konservita rolulo. Iru al Agordoj → Roluloj por krei kelkajn.';

  @override
  String get selectSavedPromptHint => 'Elektu rolulon...';

  @override
  String get enterCustomPromptHint => 'Enigu propran instrukcion de rolulo...';

  @override
  String get personaShareMemoriesLabel => 'Kunhavigi memoraĵojn';

  @override
  String get personaShareMemoriesSubtitle =>
      'Kiam malŝaltite, ĉi tiu rolulo nek ricevos nek lernos memoraĵojn en babiloj';

  @override
  String get webSearchOffForThisChat => 'Malŝaltita nur por ĉi tiu babilo';

  @override
  String get reasoningOffForThisChat => 'Malŝaltita nur por ĉi tiu babilo';

  @override
  String get temperatureOverride => 'Temperaturo';

  @override
  String get maxTokensOverride => 'Maks. ĵetonoj';

  @override
  String get topPOverride => 'Top P';

  @override
  String get topKOverride => 'Top K';

  @override
  String get minPOverride => 'Min P';

  @override
  String get repeatPenaltyOverride => 'Puno por ripetado';

  @override
  String get contextLengthOverride => 'Longo de la kunteksto';

  @override
  String get systemPromptsTitle => 'Roluloj kaj sistemaj instrukcioj';

  @override
  String get addSystemPromptTooltip => 'Aldoni instrukcion aŭ rolulon';

  @override
  String get systemPromptsInfoText =>
      'Kreu kaj administru sistemajn instrukciojn. Ligu ilin al specifaj modeloj aŭ uzu ilin ĝenerale. Elektu unu por aktivigi ĝin.';

  @override
  String get savedPromptsSection => 'KONSERVITAJ INSTIGOJ';

  @override
  String get addSystemPrompt => 'Aldoni sisteman instrukcion';

  @override
  String get newPrompt => 'Nova instrukcio aŭ rolulo';

  @override
  String get noPromptSet => 'Neniu instrukcio agordita';

  @override
  String get editSystemPrompt => 'Redakti sisteman instrukcion';

  @override
  String get newSystemPrompt => 'Nova instrukcio aŭ rolulo';

  @override
  String get promptNameLabel => 'Nomo de la instrukcio';

  @override
  String get promptNameHint => 'ekz. Kodasistanto, Krea verkisto...';

  @override
  String get systemPromptLabel => 'Sistema instrukcio';

  @override
  String get systemPromptEditorHint => 'Vi estas helpema asistanto, kiu...';

  @override
  String get bindToModels => 'Ligi al specifaj modeloj';

  @override
  String get bindToModelsSubtitle =>
      'Limigi ĉi tiun instrukcion al certaj modeloj. Sen ligo ĝi disponeblas por ĉiuj modeloj.';

  @override
  String get noModelsLoaded =>
      'Neniu modelo ŝargita. Konektu al LM Studio kaj ŝargu modelojn por ligi ĉi tiun instrukcion.';

  @override
  String get templatesSection => 'ŜABLONOJ';

  @override
  String get pleaseEnterPromptName =>
      'Bonvolu enigi nomon por ĉi tiu instrukcio';

  @override
  String get pleaseEnterPromptContent =>
      'Bonvolu enigi la enhavon de la instrukcio';

  @override
  String get deleteSystemPromptTitle => 'Ĉu forigi la sisteman instrukcion?';

  @override
  String deleteSystemPromptMessage(String name) {
    return 'Ĉu vi certe volas forigi \"$name\"? Tio ne estas malfarebla.';
  }

  @override
  String get templateCodeAssistant => 'Kodasistanto';

  @override
  String get templateCreativeWriter => 'Krea verkisto';

  @override
  String get templateConciseExpert => 'Konciza fakulo';

  @override
  String get templateResearcher => 'Esploristo';

  @override
  String get templateTutor => 'Instruisto';

  @override
  String get templateTechnicalWriter => 'Teknika verkisto';

  @override
  String get downloadProgress => 'Progreso de la elŝuto';

  @override
  String get progressLabel => 'Progreso';

  @override
  String get speedLabel => 'Rapido';

  @override
  String get etaLabel => 'Restanta tempo';

  @override
  String get statusLabel => 'Stato';

  @override
  String get notAvailable => 'N/D';

  @override
  String get calculating => 'Kalkulado...';

  @override
  String get moveToFolderPopup => 'Movi al dosierujo';

  @override
  String contextInfo(String used, String total) {
    return 'Kunteksto: $used / $total';
  }

  @override
  String get hideAvatars => 'Kaŝi profilbildojn';

  @override
  String get hideAvatarsSubtitle => 'Forigi profilbildojn el la babilmesaĝoj';

  @override
  String get autoScroll => 'Aŭtomata rulumo';

  @override
  String get autoScrollSubtitle =>
      'Rulumi malsupren, kiam novaj mesaĝoj alvenas';

  @override
  String get editMcpServer => 'Redakti MCP-servilon';

  @override
  String get addMcpServer => 'Aldoni MCP-servilon';

  @override
  String get serverLabelRequired => 'Etikedo de la servilo *';

  @override
  String get serverLabelHint => 'ekz. huggingface, tiktoken';

  @override
  String get serverLabelHelper => 'Nomo por identigi ĉi tiun servilon';

  @override
  String get serverUrlRequired => 'URL de la servilo *';

  @override
  String get serverUrlMcpHint => 'https://huggingface.co/mcp';

  @override
  String get serverUrlHelper => 'HTTP/HTTPS-URL de la MCP-servilo';

  @override
  String get authorizationOptional => 'API-ŝlosilo (nedeviga)';

  @override
  String get authorizationHint => 'hf_xxxxxxxx aŭ Bearer hf_xxxxxxxx';

  @override
  String get authorizationHelper =>
      'Sendata kiel la kapo Authorization al ĉi tiu MCP. Algluu krudan ĵetonon (Bearer estas aldonata) aŭ plenan kapvaloron.';

  @override
  String get additionalHeaders => 'Aldonaj kapoj';

  @override
  String get additionalHeadersHint => 'X-Custom-Header: value';

  @override
  String get additionalHeadersHelper =>
      'Po unu kapo en ĉiu linio (nomo: valoro).\nAPI-ŝlosilo / Authorization estas agordata supre.';

  @override
  String get labelAndUrlRequired => 'Etikedo kaj URL estas devigaj';

  @override
  String get urlMustStartWithHttp =>
      'La URL devas komenciĝi per http:// aŭ https://';

  @override
  String get mcpServerUpdated => 'MCP-servilo ĝisdatigita';

  @override
  String get mcpServerAdded => 'MCP-servilo aldonita';

  @override
  String get importMcpJsonTitle => 'Importi mcp.json';

  @override
  String get pasteMcpJsonContent => 'Algluu la enhavon de via mcp.json';

  @override
  String get mcpJsonLocation =>
      'Trovu ĝin ĉe: ~/.lmstudio/config/mcp.json\nAŭ en LM Studio: Developer → MCP Settings → Open config';

  @override
  String get mcpJsonContentLabel => 'Enhavo de mcp.json';

  @override
  String get mcpJsonContentHelper =>
      'Algluu la tutan enhavon de la dosiero mcp.json';

  @override
  String get parseJson => 'Analizi JSON';

  @override
  String foundMcpServers(int count) {
    return 'Trovita(j) $count MCP-servilo(j):';
  }

  @override
  String get hasAuthHeaders => 'Havas aŭtentigajn kapojn';

  @override
  String importSelected(int count) {
    return 'Importi $count elektitajn';
  }

  @override
  String get pleasePasteMcpJson => 'Bonvolu alglui la enhavon de via mcp.json';

  @override
  String get noMcpServersFound => 'Neniu mcpServers trovita en la JSON';

  @override
  String get exampleMcpServers => 'Ekzemplaj MCP-serviloj';

  @override
  String get gitMcpInfo =>
      'Ĉi tiuj uzas GitMCP por liveri dokumentaron el GitHub-deponejoj';

  @override
  String get browseMoreGitMcp => 'Foliumu pli ĉe gitmcp.io';

  @override
  String get fileNotFound => 'Dosiero ne trovita';

  @override
  String get openWithExternalApp => 'Malfermi per ekstera apo';

  @override
  String get previewNotAvailable => 'Antaŭrigardo ne disponeblas';

  @override
  String get voiceMode => 'Voĉa reĝimo';

  @override
  String get voiceSettings => 'Voĉaj agordoj';

  @override
  String get voiceSettingsSubtitle =>
      'Parolsintezo, voĉa enigo kaj voĉa reĝimo';

  @override
  String get voiceSection => 'Voĉo';

  @override
  String get voiceStatus => 'Stato';

  @override
  String get voiceTtsEngine => 'Motoro de parolsintezo';

  @override
  String get voiceSttEngine => 'Motoro de parolrekono';

  @override
  String get voiceAvailable => 'Disponebla';

  @override
  String get voiceUnavailable => 'Ne disponebla';

  @override
  String get voiceTtsSettings => 'Parolsintezo';

  @override
  String get voiceSttSettings => 'Parolrekono';

  @override
  String get voiceSttProvider => 'Provizanto de parolrekono';

  @override
  String get voiceSttProviderSystem => 'Sistema parolrekono';

  @override
  String get voiceSttProviderSystemSubtitle =>
      'Apple Speech en iOS, Google Speech en Android';

  @override
  String get voiceSttProviderWhisper => 'Whisper sur la aparato';

  @override
  String get voiceSttProviderWhisperSubtitle =>
      'Senreta sherpa-onnx Whisper — pli preciza, funkcias same sur ĉiuj platformoj';

  @override
  String get voiceWhisperModelNotDownloaded => 'Whisper-modelo ne elŝutita';

  @override
  String get voiceWhisperModelReady => 'Whisper-modelo preta';

  @override
  String get voiceWhisperModelSize =>
      'Elektu grandon — pli grandaj modeloj transskribas pli precize';

  @override
  String get voiceWhisperDownloadButton => 'Elŝuti';

  @override
  String get voiceWhisperDownloading => 'Elŝutado de la Whisper-modelo…';

  @override
  String get voiceWhisperDownloadStarting => 'Komencado de la elŝuto…';

  @override
  String get voiceWhisperDownloadFailed => 'Elŝuto malsukcesis';

  @override
  String get voiceWhisperDeleteModel => 'Forigi la elektitan Whisper-modelon';

  @override
  String get voiceWhisperDeleteTitle => 'Ĉu forigi la Whisper-modelon?';

  @override
  String get voiceWhisperDeleteMessage =>
      'Tio forigas la elektitan modelon el la memoro de la aparato. Parolrekono sur la aparato uzos la sisteman parolrekonon, ĝis vi denove elŝutos Whisper-modelon.';

  @override
  String get voiceWhisperDeleteConfirm => 'Forigi';

  @override
  String get voiceWhisperFallback =>
      'Uzas la sisteman parolrekonon, se la modelo ne estas elŝutita';

  @override
  String get voiceWhisperBiggerBetterTitle => 'Kial pli grandaj modeloj?';

  @override
  String get voiceWhisperBiggerBetterBody =>
      'Pli grandaj Whisper-modeloj kutime donas pli precizajn transskribojn — precipe ĉe akĉentoj, mallaŭta sono, fona bruo kaj maloftaj vortoj. Ili ankaŭ bezonas pli da memoro kaj funkcias pli malrapide sur via aparato.\n\nTiny sufiĉas por mallonga, klara parolo. Base aŭ Small pli taŭgas por pli longaj dosieroj. Large v3 Turbo estas la plej rapida/malgranda el la grandaj modeloj (stucita Large v3). La plena Large v3 estas la plej preciza, sed ankaŭ la plej peza.';

  @override
  String get voiceWhisperUseModel => 'Uzi';

  @override
  String get voiceWhisperSelected => 'Elektita';

  @override
  String get voiceWhisperDownloaded => 'Elŝutita';

  @override
  String get audioSetupTitle => 'Agordi voĉon kaj sonon';

  @override
  String get audioSetupMessage =>
      'Voĉa babilo bezonas, ke la asistanto parolu laŭte. Elŝutu voĉon por la plej natura sono, aŭ uzu la enkonstruitajn voĉojn de via telefono — elŝuto ne necesas.';

  @override
  String get audioSetupWhisperStatus => 'Parolrekono Whisper';

  @override
  String get audioSetupKokoroStatus => 'Neŭrona voĉo Kokoro';

  @override
  String get audioSetupStatusReady => 'Preta';

  @override
  String get audioSetupStatusMissing => 'Ne elŝutita';

  @override
  String get audioSetupOnDeviceButton => 'Elŝuti la voĉon Kokoro';

  @override
  String get audioSetupOnDeviceSubtitle =>
      'Neŭrona parolsintezo Kokoro · ĉirkaŭ 300 MB · funkcias senrete';

  @override
  String get audioSetupSystemButton => 'Uzi la sisteman voĉon';

  @override
  String get audioSetupSystemSubtitle =>
      'Enkonstruitaj parolrekono kaj parolsintezo — elŝuto ne necesas';

  @override
  String get audioSetupConfigureButton => 'Voĉaj agordoj';

  @override
  String get audioSetupNotNow => 'Ne nun';

  @override
  String get audioSetupDownloadingWhisper => 'Elŝutado de Whisper…';

  @override
  String get audioSetupDownloadingKokoro => 'Elŝutado de Kokoro…';

  @override
  String get audioSetupDownloadComplete => 'Modeloj pretaj';

  @override
  String get audioSetupContinueButton => 'Daŭrigi';

  @override
  String get voiceModeSettings => 'Voĉa reĝimo';

  @override
  String get voiceAutoRead => 'Aŭtomate laŭtlegi respondojn';

  @override
  String get voiceAutoReadSubtitle =>
      'Aŭtomate laŭtlegi novajn mesaĝojn de la asistanto';

  @override
  String get voiceSpeechRate => 'Parolrapido';

  @override
  String get voicePitch => 'Tonalto';

  @override
  String get voiceLanguage => 'Lingvo de la voĉo';

  @override
  String get voiceLanguageSubtitle =>
      'Lingvo por parolataj respondoj (parolsintezo)';

  @override
  String get voiceSttLanguage => 'Lingvo de rekono';

  @override
  String get voiceSttLanguageSubtitle =>
      'Uzata por la teksta mikrofono kaj Voĉvoko. Povas malsami de la lingvo de la parolataj respondoj.';

  @override
  String get voiceSelection => 'Elekto de voĉo';

  @override
  String get voiceDefault => 'Defaŭlta';

  @override
  String get voiceTestVoice => 'Testi la voĉon';

  @override
  String get voiceTestVoiceSubtitle =>
      'Ludi specimenon por aŭdi la nunajn voĉajn agordojn';

  @override
  String get voiceTestPhrase => 'Saluton! Tiel mi nun sonas.';

  @override
  String get voiceTestProgressInitializing =>
      'Startigado de la parolsinteza motoro…';

  @override
  String get voiceTestProgressGenerating => 'Generado de parolo…';

  @override
  String get voiceTestProgressPreparing => 'Preparado de la ludado…';

  @override
  String get voiceTestProgressPlaying => 'Ludado de la specimeno…';

  @override
  String get voiceTestProgressConnecting => 'Konektado al fora voĉo…';

  @override
  String get voiceTestProgressComplete => 'Farite';

  @override
  String get voiceKokoroEngineReady =>
      'Motoro preta — la testo devus komenciĝi rapide';

  @override
  String get voiceKokoroEngineWarming =>
      'Varmigado de la motoro sur la aparato…';

  @override
  String get voiceAutoSend => 'Aŭtomate sendi post parolo';

  @override
  String get voiceAutoSendSubtitle =>
      'Aŭtomate sendi la mesaĝon, kiam la parolrekono finiĝas';

  @override
  String get voiceSttPauseFor => 'Silento antaŭ sendo';

  @override
  String get voiceSttPauseForSubtitle =>
      'Sekundoj da silento post kiam vi ĉesas paroli, antaŭ ol via mesaĝo estas sendata. Tio estas aparta de la limoj de mikrofonaj seancoj en iOS (pecoj de ~15 s, traktataj aŭtomate).';

  @override
  String get voiceSttListenFor => 'Maksimuma aŭskulttempo';

  @override
  String get voiceSttListenForSubtitle =>
      'Firma limo por ĉiu mikrofona seanco, antaŭ ol la apo remalfermas la mikrofonon. En iOS Apple ankaŭ ŝanĝas seancojn proksimume ĉiujn 15 sekundojn dum longa parolo.';

  @override
  String voiceSttSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get voiceContinuousConversation => 'Senĉesa konversacio';

  @override
  String get voiceContinuousConversationSubtitle =>
      'Aŭtomate ekaŭskulti post kiam la respondo estas laŭtlegita';

  @override
  String get voiceTapToSpeak => 'Tuŝetu por paroli';

  @override
  String get voiceListening => 'Aŭskultado…';

  @override
  String get voiceThinking => 'Unu momenton…';

  @override
  String get voiceResponding => 'Respondado…';

  @override
  String get voiceSpeaking => 'Parolado…';

  @override
  String get voiceConvoHintIdle => 'Tuŝetu la cirklon por ekparoli';

  @override
  String get voiceConvoHintListening => 'Mi aŭskultas — ne rapidu';

  @override
  String get voiceConvoHintStarting => 'Preparado de la mikrofono…';

  @override
  String get voiceConvoHintProcessing => 'Pensado…';

  @override
  String get voiceConvoHintSpeaking => '';

  @override
  String get voiceNotAvailable =>
      'Parolrekono ne disponeblas sur ĉi tiu aparato';

  @override
  String get voiceStartRecording => 'Komenci voĉan enigon';

  @override
  String get voiceStopRecording => 'Ĉesigi la registradon';

  @override
  String get voiceDiscardRecording => 'Forĵeti';

  @override
  String get voiceSelectLanguage => 'Elekti lingvon';

  @override
  String get voiceSelectVoice => 'Elekti voĉon';

  @override
  String get voiceNoVoicesAvailable =>
      'Neniu voĉo disponeblas por ĉi tiu lingvo';

  @override
  String get voiceAboutTitle => 'Pri la voĉa reĝimo';

  @override
  String get voiceAboutDescription =>
      'La voĉa reĝimo povas uzi la enkonstruitajn voĉojn de via telefono aŭ voĉon elŝutitan al ĉi tiu aparato. Aŭskultado povas uzi la enkonstruitan rekonon aŭ senretan modelon, kiun vi elŝutas. La parolo restas sur ĉi tiu aparato — nenio estas sendata al eksteraj serviloj.';

  @override
  String get voiceExitMode => 'Ŝanĝi al klavaro';

  @override
  String get voiceTtsProvider => 'Provizanto de parolsintezo';

  @override
  String get voiceTtsProviderNative => 'Aparato (denaska)';

  @override
  String get voiceTtsProviderNativeSubtitle =>
      'Uzas enkonstruitajn sistemajn voĉojn — funkcias senrete';

  @override
  String get voiceTtsProviderKokoro => 'Elŝutita voĉo';

  @override
  String get voiceTtsProviderKokoroSubtitle =>
      'Naturaj voĉoj, kiuj funkcias sur ĉi tiu aparato';

  @override
  String get voiceTtsProviderKokoroRemote => 'Kokoro (komputilo)';

  @override
  String get voiceTtsProviderKokoroRemoteSubtitle =>
      'Rulu Kokoro sur via komputilo por pli rapida kaj pli altkvalita parolo';

  @override
  String get voiceTtsProviderElevenLabs => 'ElevenLabs';

  @override
  String get voiceTtsProviderElevenLabsSubtitle =>
      'Pro · via API-ŝlosilo · nubaj voĉoj';

  @override
  String get voiceTtsElevenLabs => 'ElevenLabs';

  @override
  String get voiceTtsElevenLabsHint =>
      'Via ŝlosilo · voĉoj el via ElevenLabs-biblioteko';

  @override
  String get voiceElevenLabsApiKey => 'API-ŝlosilo de ElevenLabs';

  @override
  String get voiceElevenLabsApiKeyHint =>
      'Algluu vian xi-api-key el elevenlabs.io';

  @override
  String get voiceElevenLabsTestKey => 'Kontroli la ŝlosilon';

  @override
  String get voiceElevenLabsKeyInvalid =>
      'Tiu ŝlosilo ne estis akceptita. Kontrolu ĝin ĉe elevenlabs.io.';

  @override
  String get voiceElevenLabsKeyNetwork =>
      'Ne eblis atingi ElevenLabs. Kontrolu vian konekton.';

  @override
  String get voiceElevenLabsKeyQuota =>
      'La kvoto de ĉi tiu ŝlosilo estas elĉerpita.';

  @override
  String get voiceElevenLabsKeyUnknown =>
      'Ne eblis kontroli ĉi tiun ŝlosilon. Reprovu.';

  @override
  String get voiceElevenLabsPrivacy =>
      'La teksto de la respondoj estas sendata al ElevenLabs kun via ŝlosilo. LM Mini konservas la ŝlosilon nur sur ĉi tiu aparato.';

  @override
  String get voiceElevenLabsModel => 'Modelo de ElevenLabs';

  @override
  String get voiceElevenLabsVoice => 'Voĉo de ElevenLabs';

  @override
  String get voiceElevenLabsNoVoices =>
      'Neniu voĉo en ĉi tiu konto. Unue aldonu voĉojn en la ElevenLabs-biblioteko.';

  @override
  String get voiceElevenLabsChangeKey => 'Ŝanĝi la ŝlosilon';

  @override
  String get voiceElevenLabsRemoveKey => 'Forigi la ŝlosilon';

  @override
  String get voiceElevenLabsReady => 'Konektite al ElevenLabs';

  @override
  String get voiceElevenLabsNoKey => 'Aldonu vian API-ŝlosilon de ElevenLabs';

  @override
  String get personaElevenLabsVoiceLabel => 'Voĉo de ElevenLabs';

  @override
  String get personaElevenLabsVoiceGlobal =>
      'Uzi la ĝeneralan voĉon de ElevenLabs';

  @override
  String get personaElevenLabsVoicePickerTitle => 'Voĉo de ElevenLabs';

  @override
  String get personaElevenLabsVoiceAddKey =>
      'Aldonu API-ŝlosilon en la voĉaj agordoj por elekti voĉon de ElevenLabs';

  @override
  String get premiumElevenLabsTts => 'Voĉoj de ElevenLabs';

  @override
  String get premiumElevenLabsTtsTagline =>
      'Neŭrona parolsintezo kun propra ŝlosilo';

  @override
  String get premiumElevenLabsTtsDescription =>
      'Uzu vian propran API-ŝlosilon de ElevenLabs kaj asignu studiajn voĉojn al roluloj. Voĉa babilo, aŭtomata laŭtlego kaj laŭtlegado uzas la saman motoron.';

  @override
  String get voiceTtsProviderGrok => 'Grok';

  @override
  String get voiceTtsProviderGrokSubtitle =>
      'Pro · via API-ŝlosilo de xAI · nubaj voĉoj';

  @override
  String get voiceTtsGrok => 'Grok';

  @override
  String get voiceTtsGrokHint => 'Via ŝlosilo · Grok-voĉoj de xAI';

  @override
  String get voiceGrokApiKey => 'API-ŝlosilo de xAI';

  @override
  String get voiceGrokApiKeyHint => 'Algluu vian API-ŝlosilon el console.x.ai';

  @override
  String get voiceGrokTestKey => 'Kontroli la ŝlosilon';

  @override
  String get voiceGrokKeyInvalid =>
      'Tiu ŝlosilo ne estis akceptita. Kontrolu ĝin ĉe console.x.ai.';

  @override
  String get voiceGrokKeyNetwork =>
      'Ne eblis atingi xAI. Kontrolu vian konekton.';

  @override
  String get voiceGrokKeyQuota => 'La kvoto de ĉi tiu ŝlosilo estas elĉerpita.';

  @override
  String get voiceGrokKeyUnknown =>
      'Ne eblis kontroli ĉi tiun ŝlosilon. Reprovu.';

  @override
  String get voiceGrokPrivacy =>
      'La teksto de la respondoj estas sendata al xAI kun via ŝlosilo. LM Mini konservas la ŝlosilon nur sur ĉi tiu aparato.';

  @override
  String get voiceGrokVoice => 'Voĉo de Grok';

  @override
  String get voiceGrokNoVoices =>
      'Neniu Grok-voĉo disponeblas. Reprovu post kontrolo de via ŝlosilo.';

  @override
  String get voiceGrokChangeKey => 'Ŝanĝi la ŝlosilon';

  @override
  String get voiceGrokRemoveKey => 'Forigi la ŝlosilon';

  @override
  String get voiceGrokReady => 'Konektite al Grok';

  @override
  String get voiceGrokNoKey => 'Aldonu vian API-ŝlosilon de xAI';

  @override
  String get personaGrokVoiceLabel => 'Voĉo de Grok';

  @override
  String get personaGrokVoiceGlobal => 'Uzi la ĝeneralan voĉon de Grok';

  @override
  String get personaGrokVoicePickerTitle => 'Voĉo de Grok';

  @override
  String get personaGrokVoiceAddKey =>
      'Aldonu API-ŝlosilon en la voĉaj agordoj por elekti voĉon de Grok';

  @override
  String get personaVoiceSection => 'Voĉo';

  @override
  String get personaVoiceProviderLabel => 'Provizanto';

  @override
  String get personaVoiceProviderKokoro => 'Kokoro';

  @override
  String get personaVoiceProviderGlobal => 'Uzi la ĝeneralajn voĉajn agordojn';

  @override
  String get personaVoiceConfigureInSettings => 'Agordu en Agordoj → Voĉo';

  @override
  String get premiumGrokTts => 'Voĉoj de Grok';

  @override
  String get premiumGrokTtsTagline => 'Neŭrona parolsintezo kun propra ŝlosilo';

  @override
  String get premiumGrokTtsDescription =>
      'Uzu vian propran API-ŝlosilon de xAI kaj asignu Grok-voĉojn al roluloj. Voĉa babilo, aŭtomata laŭtlego kaj laŭtlegado uzas la saman motoron.';

  @override
  String get voiceRemoteKokoroConnected =>
      'Konektite al Kokoro sur la komputilo';

  @override
  String get voiceRemoteKokoroNotFound =>
      'Kokoro TTS ne trovita sur la komputilo';

  @override
  String get voiceRemoteKokoroRequiresConnect =>
      'Postulas «Kunhavigi kun telefono» sur via Mac (aŭ LM Mini Connect en Windows/Linux)';

  @override
  String get voiceKokoroVoice => 'Voĉo de Kokoro';

  @override
  String get voiceKokoroSpeed => 'Parolrapido';

  @override
  String get voiceKokoroModelReady => 'Kokoro-modelo preta';

  @override
  String get voiceKokoroModelReadySubtitle => 'La elŝutita voĉo estas preta';

  @override
  String get voiceKokoroModelNotDownloaded => 'Kokoro-modelo ne elŝutita';

  @override
  String get voiceKokoroModelSize => 'Elŝuto necesas (komuna pako de ~400 MB)';

  @override
  String get voiceKokoroDownloading => 'Elŝutado de la Kokoro-modelo…';

  @override
  String get voiceKokoroDownloadStarting => 'Komencado de la elŝuto…';

  @override
  String get voiceKokoroDownloadButton => 'Elŝuti';

  @override
  String get voiceKokoroDownloadFailed =>
      'Elŝuto malsukcesis. Tuŝetu por reprovi.';

  @override
  String get voiceKokoroFallback =>
      'La denaska voĉo estos uzata, se la Kokoro-modelo ne estas elŝutita';

  @override
  String get voiceKokoroDeleteModel => 'Forigi la Kokoro-modelon';

  @override
  String get voiceKokoroDeleteTitle => 'Ĉu forigi la Kokoro-modelon?';

  @override
  String get voiceKokoroDeleteMessage =>
      'Tio forigos ĉiujn elŝutitajn lingvopakojn de parolsintezo. Vi povos reelŝuti ilin poste.';

  @override
  String get voiceKokoroDeleteConfirm => 'Forigi';

  @override
  String get voiceTtsLanguagePacksHint =>
      'La angla, hispana, franca kaj ĉina uzas unu komunan Kokoro-elŝuton (~400 MB). La germana kaj rusa uzas pli malgrandajn Piper-voĉojn (po ~34 MB).';

  @override
  String get voiceTtsLanguagePacks => 'Voĉpakoj';

  @override
  String get voiceTtsLanguagePacksSubtitleNone =>
      'Elŝutu lingvon por paroli sur ĉi tiu aparato';

  @override
  String voiceTtsLanguagePacksSubtitleReady(int ready, int total) {
    return '$ready el $total lingvoj pretaj';
  }

  @override
  String voiceTtsLanguagePacksSubtitleDownloading(String name) {
    return 'Elŝutado de $name…';
  }

  @override
  String voiceTtsSharedPackSize(int size) {
    return 'Kokoro · komuna elŝuto · ~$size MB';
  }

  @override
  String voiceTtsPiperPackSize(int size) {
    return 'Piper-voĉo · pli malgranda elŝuto · ~$size MB';
  }

  @override
  String get voiceTtsSharedPackDeleteMessage =>
      'Tio forigas la komunan elŝuton uzatan de la angla, hispana, franca kaj ĉina. Vi povos elŝuti ĝin denove poste.';

  @override
  String get connecting => 'Konektado...';

  @override
  String get saveAndTestConnection => 'Konservi kaj testi la konekton';

  @override
  String connectedTo(String provider) {
    return '✅ Konektite al $provider';
  }

  @override
  String connectionToFailed(String provider) {
    return '❌ Konekto al $provider malsukcesis — kontrolu vian API-ŝlosilon';
  }

  @override
  String errorGeneric(String error) {
    return '❌ Eraro: $error';
  }

  @override
  String get provider => 'Provizanto';

  @override
  String cloudApiKeyLabel(String provider) {
    return 'API-ŝlosilo de $provider';
  }

  @override
  String get enterApiKeyHint => 'Enigu vian API-ŝlosilon…';

  @override
  String getApiKey(String provider) {
    return 'Akiri API-ŝlosilon de $provider';
  }

  @override
  String get baseUrl => 'Baza URL';

  @override
  String get customBaseUrlOptional => 'Propra baza URL (nedeviga)';

  @override
  String get accountSection => 'KONTO';

  @override
  String get signIn => 'Ensaluti';

  @override
  String get signInSubtitle => 'Ensalutu por ŝalti la nuban sekurkopion';

  @override
  String get cloudServicesUnavailable => 'Nubaj servoj ne disponeblas';

  @override
  String signedInVia(String method) {
    return 'Ensalutinta per $method';
  }

  @override
  String get lmMiniProSection => 'LM MINI PRO';

  @override
  String get proActive => 'Pro aktiva';

  @override
  String get allPremiumUnlocked => 'Ĉiuj premiumaj funkcioj malŝlositaj';

  @override
  String get upgradeToPro => 'Transiri al Pro';

  @override
  String get unlockPremiumFeatures =>
      'Malŝlosu ĉiujn ĉi-subajn premiumajn funkciojn';

  @override
  String get proBadge => 'PRO';

  @override
  String get proFeatureTag => 'Pro-funkcio';

  @override
  String get betaBadge => 'BETA';

  @override
  String get imageGeneration => 'Bildgenerado';

  @override
  String get generatedImagesLibrary => 'Generitaj bildoj';

  @override
  String get generatedImagesGallery => 'Galerio';

  @override
  String get generatedImagesShowInChat => 'Montri en la babilo';

  @override
  String get generatedImagesLibrarySubtitle =>
      'Rigardi, malfermi en babilo aŭ forigi';

  @override
  String get generatedImagesLibraryEmpty => 'Ankoraŭ neniu generita bildo';

  @override
  String get generatedImagesLibraryEmptyHint =>
      'Bildoj, kiujn vi generas en babilo, estas konservataj ĉi tie.';

  @override
  String get generatedImagesSelect => 'Elekti';

  @override
  String get generatedImagesCancelSelect => 'Finite';

  @override
  String generatedImagesDeleteN(int count) {
    return 'Forigi $count';
  }

  @override
  String get generatedImagesDeleteConfirmTitle => 'Ĉu forigi la bildojn?';

  @override
  String generatedImagesDeleteConfirmBody(int count) {
    return '$count bildo(j) estos forigita(j) el ĉi tiu aparato. La babilmesaĝoj restos.';
  }

  @override
  String get generatedImagesOpenChat => 'Malfermi en babilo';

  @override
  String get saveToPhotos => 'Konservi en Fotoj';

  @override
  String get savedToPhotos => 'Konservite en Fotoj';

  @override
  String get couldNotSaveToPhotos => 'Ne eblis konservi ĉi tiun dosieron.';

  @override
  String get share => 'Kunhavigi';

  @override
  String get generatedImagesMissingFile => 'Dosiero mankas';

  @override
  String get generatedImagesOrphan => 'Ne ligita al babilo';

  @override
  String get generatedImagesPrompt => 'Instrukcio';

  @override
  String get generatedImagesNegativePrompt => 'Negativa instrukcio';

  @override
  String get generatedImagesDetails => 'Detaloj de la generado';

  @override
  String get generatedImagesNoPrompt => 'Neniu instrukcio konservita';

  @override
  String get generatedImagesChatUnavailable =>
      'Ĉi tiu babilo ne plu disponeblas';

  @override
  String get generatedImagesVideo => 'Video';

  @override
  String imageGenEnabled(String url) {
    return 'Ŝaltita — $url';
  }

  @override
  String get imageGenNotConfigured => 'Ŝaltita — ne agordita';

  @override
  String get cloudBackup => 'Nuba sekurkopio';

  @override
  String get encryptedBackupRestore => 'Ĉifrita sekurkopio kaj restaŭro';

  @override
  String get e2eBanner =>
      'Ĉifrita de fino al fino — via pasfrazo neniam forlasas ĉi tiun aparaton';

  @override
  String get analytics => 'Analizo';

  @override
  String get analyticsSubtitle => 'Uzstatistiko, ĵetonoj kaj scioj pri modeloj';

  @override
  String get memory => 'Memoraĵoj';

  @override
  String memoryItemCount(int count) {
    return '$count eroj • Konserviĝas inter babiloj';
  }

  @override
  String get premiumWebSearch => 'Premiuma reta serĉo';

  @override
  String get premiumWebSearchSubtitle => 'Tuja serĉo — SearXNG ne necesas';

  @override
  String get urlReader => 'URL-legilo';

  @override
  String get urlReaderSubtitle => 'Legi kaj resumi ajnan retpaĝon';

  @override
  String get conversationBranching => 'Disbranĉigo de konversacioj';

  @override
  String get conversationBranchingSubtitle =>
      'Disbranĉigi konversaciojn de ajna mesaĝo';

  @override
  String get cloudBackupPro => 'Nuba sekurkopio';

  @override
  String get cloudBackupProSubtitle =>
      'Ĉifrita sekurkopio kaj restaŭro en la nubo';

  @override
  String get analyticsDashboard => 'Analiza panelo';

  @override
  String get analyticsDashboardSubtitle =>
      'Uzstatistiko, ĵetonoj kaj scioj pri modeloj';

  @override
  String get cloudApiProviders => 'Nubaj API-provizantoj';

  @override
  String get cloudApiProvidersSubtitle => 'Mistral, DeepSeek kaj pli';

  @override
  String get addProviderLabel => 'Aldoni provizanton';

  @override
  String get noCloudProvidersTitle => 'Neniu nuba provizanto';

  @override
  String get noCloudProvidersSubtitle =>
      'Tuŝetu + por aldoni nuban API-provizanton.\nUzu viajn proprajn API-ŝlosilojn por Groq, DeepSeek kaj pli.';

  @override
  String get editProviderTitle => 'Redakti provizanton';

  @override
  String get addCloudProviderTitle => 'Aldoni nuban provizanton';

  @override
  String get providerLabel => 'Provizanto';

  @override
  String get apiKeyLabel => 'API-ŝlosilo';

  @override
  String get pasteLabel => 'Alglui';

  @override
  String get baseUrlRequiredLabel => 'Baza URL (deviga)';

  @override
  String get customBaseUrlOptionalLabel => 'Propra baza URL (nedeviga)';

  @override
  String get advancedLabel => 'Altnivelaj';

  @override
  String get fetchingLabel => 'Akirado...';

  @override
  String get fetchAvailableModelsLabel => 'Akiri disponeblajn modelojn';

  @override
  String get availableModelsLabel => 'Disponeblaj modeloj:';

  @override
  String get suggestedModelsLabel => 'Sugestataj modeloj:';

  @override
  String get modelIdLabel => 'Modelidentigilo';

  @override
  String get disableCloudProviderSubtitle =>
      'Malŝaltu por konservi la agordojn sen uzi ilin';

  @override
  String get setAsActiveProviderLabel => 'Igi aktiva provizanto';

  @override
  String get deactivateLabel => 'Malaktivigi';

  @override
  String get switchedBackToLocalLmStudio => 'Reŝanĝite al loka LM Studio';

  @override
  String get saveChangesLabel => 'Konservi ŝanĝojn';

  @override
  String get enterDisplayNameError => 'Bonvolu enigi montratan nomon';

  @override
  String get enterApiKeyError => 'Bonvolu enigi API-ŝlosilon';

  @override
  String get enterBaseUrlError =>
      'Bonvolu enigi bazan URL-on por la propra provizanto';

  @override
  String get enterApiKeyFirst => 'Unue enigu API-ŝlosilon';

  @override
  String failedToFetchModels(String error) {
    return 'Ne eblis akiri la modelojn: $error';
  }

  @override
  String get deleteProviderTitle => 'Ĉu forigi la provizanton?';

  @override
  String deleteProviderMessage(String name) {
    return 'Ĉu forigi \"$name\" kaj ĝian API-ŝlosilon?';
  }

  @override
  String deleteFirstPartyOpenAiServerMessage(String name) {
    return 'Ĉu forigi \"$name\" el ĉi tiu aparato?\n\nVi ne plu povos aldoni ĉi tiun servilon el la listo. Por rekonekti, aldonu AI-kongruan API-on kaj agordu la bazan URL-on al https://api.openai.com.';
  }

  @override
  String activeProviderSet(String name) {
    return '$name estas nun la aktiva provizanto';
  }

  @override
  String get memoryPro => 'Memoraĵoj';

  @override
  String get memoryProSubtitle => 'Daŭraj memoraĵoj inter konversacioj';

  @override
  String get richExportShare => 'Riĉa eksporto kaj kunhavigo';

  @override
  String get richExportShareSubtitle =>
      'Eksporti al Obsidian, Notes, Notion kaj pli';

  @override
  String autoUnloadAfter(String value) {
    return 'Aŭtomate malŝargi post $value';
  }

  @override
  String get subscriptionRestore => 'Restaŭri';

  @override
  String get subscriptionTerms => 'Kondiĉoj';

  @override
  String get subscriptionPrivacy => 'Privateco';

  @override
  String get secureYourAccount => 'Sekurigu vian konton';

  @override
  String get signInWithApple => 'Ensaluti per Apple';

  @override
  String get signInWithGoogle => 'Ensaluti per Google';

  @override
  String get subscriptionSecured => 'Via abono estas sekurigita';

  @override
  String get packagesNotAvailable => 'Pakoj ankoraŭ ne disponeblas.';

  @override
  String get welcomeToPro => '🎉 Bonvenon al LM Mini Pro!';

  @override
  String get subscriptionRestored => '✅ Abono restaŭrita!';

  @override
  String get noActiveSubscription => 'Neniu aktiva abono trovita.';

  @override
  String get accountLinked => '✅ Konto ligita!';

  @override
  String get account => 'Konto';

  @override
  String get createAccount => 'Krei konton';

  @override
  String get emailLabel => 'Retpoŝto';

  @override
  String get passwordLabel => 'Pasvorto';

  @override
  String get forgotPassword => 'Ĉu vi forgesis la pasvorton?';

  @override
  String get forgotPasswordNeedEmail =>
      'Unue enigu vian retpoŝtadreson, poste tuŝetu «Ĉu vi forgesis la pasvorton?».';

  @override
  String get forgotPasswordSent =>
      'Se konto ekzistas por tiu retpoŝtadreso, ni sendis ligilon por restarigo. Kontrolu vian poŝtkeston.';

  @override
  String get forgotPasswordFailed =>
      'Ne eblis sendi la retmesaĝon por restarigo. Bonvolu reprovi.';

  @override
  String get verificationEmailSent => 'Konfirma retmesaĝo sendita!';

  @override
  String failedToSend(String error) {
    return 'Sendo malsukcesis: $error';
  }

  @override
  String get cloudBackupEnabled =>
      'Ŝaltita — via konto subtenas ĉifritajn sekurkopiojn';

  @override
  String get endToEndEncryption => 'Ĉifrado de fino al fino';

  @override
  String get e2eSubtitle =>
      'Sekurkopioj ĉifritaj per via pasfrazo — ni ne povas legi ilin';

  @override
  String get upgradeForCloudBackup =>
      'Transiru al Pro por ŝalti ĉifritajn nubajn sekurkopiojn';

  @override
  String get signOut => 'Elsaluti';

  @override
  String get signOutConfirm => 'Ĉu elsaluti?';

  @override
  String get signedOut => 'Elsalutite.';

  @override
  String get goToAccount => 'Iri al la konto';

  @override
  String get firebaseNotConfigured => 'Firebase ne estas agordita.';

  @override
  String get refresh => 'Aktualigi';

  @override
  String get createBackup => 'Krei sekurkopion';

  @override
  String get encryptBackupSubtitle =>
      'Ĉifri kaj sekurkopii ĉiujn konversaciojn';

  @override
  String get backUpNow => 'Sekurkopii nun';

  @override
  String get yourBackups => 'VIAJ SEKURKOPIOJ';

  @override
  String get e2eBackupBanner => 'Ĉifrita de fino al fino. ';

  @override
  String get e2eBackupDetail =>
      'Viaj sekurkopioj estas ĉifrataj per via pasfrazo, antaŭ ol ili forlasas ĉi tiun aparaton. Ni ne povas legi viajn datumojn.';

  @override
  String get exportingData => 'Eksportado de datumoj...';

  @override
  String get preparing => 'Preparado...';

  @override
  String get encrypting => 'Ĉifrado...';

  @override
  String get uploading => 'Alŝutado...';

  @override
  String get savingMetadata => 'Konservado de metadatumoj...';

  @override
  String get done => 'Farite!';

  @override
  String get noBackupsYet => 'Ankoraŭ neniu sekurkopio';

  @override
  String get createFirstBackup => 'Kreu vian unuan ĉifritan sekurkopion supre';

  @override
  String get encrypted => 'Ĉifrita';

  @override
  String get restore => 'Restaŭri';

  @override
  String get encryptionPassphraseLabel => 'Ĉifra pasfrazo';

  @override
  String get enterStrongPassphrase => 'Enigu fortan pasfrazon';

  @override
  String get confirmPassphraseLabel => 'Konfirmu la pasfrazon';

  @override
  String get passphraseRememberWarning =>
      'Memoru ĉi tiun pasfrazon! Se vi perdos ĝin, viaj sekurkopioj ne estos restaŭreblaj. Ni konservas ĝin nenie.';

  @override
  String get passphraseRestoreHint =>
      'Enigu la saman pasfrazon, kiun vi uzis por krei ĉi tiun sekurkopion.';

  @override
  String get minCharsRequired => 'Necesas almenaŭ 4 signoj.';

  @override
  String get passphrasesDoNotMatch => 'La pasfrazoj ne kongruas.';

  @override
  String get encryptAndBackUp => 'Ĉifri kaj sekurkopii';

  @override
  String get decryptAndRestore => 'Malĉifri kaj restaŭri';

  @override
  String get encryptionPassphrase => 'Ĉifra pasfrazo';

  @override
  String get savedPassphrasePrompt =>
      'Vi havas konservitan pasfrazon de antaŭa sekurkopio. Ĉu vi volas uzi la saman aŭ agordi novan pasfrazon?';

  @override
  String get newPassphrase => 'Nova pasfrazo';

  @override
  String get useSame => 'Uzi la saman';

  @override
  String get setEncryptionPassphrase => 'Agordi ĉifran pasfrazon';

  @override
  String get choosePassphraseBackup =>
      'Elektu pasfrazon por ĉifri ĉi tiun sekurkopion. Vi bezonos ĝin por restaŭri sur ajna aparato.';

  @override
  String get choosePassphraseDetail =>
      'Elektu pasfrazon por ĉifri vian sekurkopion. Ĉi tiu pasfrazo restas sur via aparato — ni neniam vidas ĝin. Vi bezonos ĝin por restaŭri.';

  @override
  String backupFailed(String error) {
    return 'Sekurkopiado malsukcesis: $error';
  }

  @override
  String get restoreBackupConfirm => 'Ĉu restaŭri la sekurkopion?';

  @override
  String get restoreWarning =>
      'Tio ANSTATAŬIGOS ĉiujn viajn nunajn konversaciojn, mesaĝojn kaj dosierujojn per la datumoj el ĉi tiu sekurkopio.\n\nTio ne estas malfarebla.';

  @override
  String get continueAction => 'Daŭrigi';

  @override
  String get enterPassphrase => 'Enigu la pasfrazon';

  @override
  String get passphraseDecryptHint =>
      'Ĉi tiu sekurkopio estas ĉifrita de fino al fino. Enigu la pasfrazon, kiun vi uzis por krei ĝin.';

  @override
  String get wrongPassphrase => 'Malĝusta pasfrazo aŭ difektita sekurkopio.';

  @override
  String restoreFailed(String error) {
    return 'Restaŭro malsukcesis: $error';
  }

  @override
  String get deleteBackupConfirm => 'Ĉu forigi la sekurkopion?';

  @override
  String get deleteBackupWarning =>
      'Tio porĉiame forigos ĉi tiun ĉifritan nuban sekurkopion. Tio ne estas malfarebla.';

  @override
  String get backupDeleted => 'Sekurkopio forigita.';

  @override
  String deleteFailed(String error) {
    return 'Forigo malsukcesis: $error';
  }

  @override
  String get overview => 'SUPERRIGARDO';

  @override
  String get messages => 'Mesaĝoj';

  @override
  String get conversations => 'Konversacioj';

  @override
  String get totalTokens => 'Ĵetonoj entute';

  @override
  String get avgResponse => 'Meza respondo';

  @override
  String get modelUsage => 'UZO DE MODELOJ';

  @override
  String get noModelUsageData =>
      'Ankoraŭ neniuj datumoj pri uzo de modeloj.\nEkbabilu por vidi statistikon ĉi tie.';

  @override
  String get analyticsSync =>
      'La analizo estas sinkronigata kun via konto kaj nuliĝas, se vi elsalutas.';

  @override
  String get clearAllMemories => 'Forviŝi ĉiujn memoraĵojn';

  @override
  String get memoryOn => 'Ŝaltita';

  @override
  String get memoryOff => 'Malŝaltita';

  @override
  String get memoryInfoText =>
      'Memoraĵoj estas enmetataj en la sisteman instrukcion, por ke la lingvomodelo memoru vin inter konversacioj.';

  @override
  String get noMemoriesYet => 'Ankoraŭ neniu memoro';

  @override
  String noMemoriesInCategory(String category) {
    return 'Neniu memoro en «$category»';
  }

  @override
  String get memoryTapToAdd =>
      'Tuŝetu + por aldoni novan memoron aŭ elektu alian kategorion.';

  @override
  String get memoryAddHint =>
      'Aldonu faktojn pri vi, kiujn la AI memoru en ĉiuj konversacioj.';

  @override
  String get addMemory => 'Aldoni memoron';

  @override
  String get category => 'Kategorio';

  @override
  String get editMemory => 'Redakti memoron';

  @override
  String get deleteMemory => 'Forigi memoron';

  @override
  String removeMemoryConfirm(String content) {
    return 'Ĉu forigi ĉi tiun memoron?\n\n\"$content\"';
  }

  @override
  String get clearAllMemoriesTitle => 'Forviŝi ĉiujn memoraĵojn';

  @override
  String clearAllMemoriesConfirm(int count) {
    return 'Tio porĉiame forigos ĉiujn $count memoraĵojn. Tio ne estas malfarebla.';
  }

  @override
  String get clearAll => 'Forviŝi ĉion';

  @override
  String get justNow => 'ĵus';

  @override
  String get categoryPersonal => 'Personaj';

  @override
  String get categoryPreferences => 'Preferoj';

  @override
  String get categoryLifestyle => 'Vivstilo';

  @override
  String get categoryEmotional => 'Emociaj';

  @override
  String get categoryTechnical => 'Teknikaj';

  @override
  String get categoryWork => 'Laboro';

  @override
  String get categoryGeneral => 'Ĝeneralaj';

  @override
  String get categoryAll => 'Ĉiuj';

  @override
  String get modelManagement => 'Administrado de modeloj';

  @override
  String get downloadNewModel => 'Elŝuti novan modelon';

  @override
  String get refreshModels => 'Aktualigi la modelojn';

  @override
  String get tapToSelect => 'Tuŝetu por elekti';

  @override
  String modelSelected(String name) {
    return 'Elektita: $name';
  }

  @override
  String get unloadModelTooltip => 'Malŝargi la modelon el la memoro';

  @override
  String get modelInfoTooltip => 'Informoj pri la modelo';

  @override
  String get loadedBadge => 'ŜARGITA';

  @override
  String get visionBadge => 'Vido';

  @override
  String get toolsBadge => 'Iloj';

  @override
  String get selectedModel => 'Elektita modelo';

  @override
  String get unloading => 'Malŝargado...';

  @override
  String get unload => 'Malŝargi';

  @override
  String get loaded => 'Ŝargita';

  @override
  String get loadModel => 'Ŝargi modelon';

  @override
  String get enterModelIdOrUrl =>
      'Enigu modelidentigilon aŭ URL-on de HuggingFace:';

  @override
  String get modelIdHint => 'microsoft/phi-4';

  @override
  String get modelIdHelper => 'Modelidentigilo aŭ https://huggingface.co/...';

  @override
  String get huggingFaceDetected =>
      'URL de HuggingFace rekonita - vi elektos kvantumigon';

  @override
  String get starting => 'Komencado...';

  @override
  String get download => 'Elŝuti';

  @override
  String get selectQuantization => 'Elekti kvantumigon';

  @override
  String get loadingQuantizations => 'Ŝargado de kvantumigoj...';

  @override
  String get error => 'Eraro';

  @override
  String fetchQuantizationsFailed(String error) {
    return 'Ne eblis akiri la kvantumigojn: $error';
  }

  @override
  String get checkLmStudioRunning => 'Kontrolu, ĉu LM Studio funkcias';

  @override
  String get couldNotReachLmStudio => 'LM Mini ne povis atingi vian servilon.';

  @override
  String get couldNotLoadQuantizations => 'Ne eblis ŝargi la kvantumigojn.';

  @override
  String get couldNotStartDownload => 'Ne eblis komenci la elŝuton.';

  @override
  String get noQuantizations => 'Neniu kvantumigo';

  @override
  String get noGgufFiles => 'Neniu GGUF-dosiero trovita en ĉi tiu deponejo';

  @override
  String foundQuantizations(int count) {
    return 'Trovita(j) $count GGUF-kvantumigo(j)';
  }

  @override
  String get unknown => 'nekonata';

  @override
  String downloadingModel(String quantization) {
    return 'Elŝutado de la modelo kun la kvantumigo $quantization...';
  }

  @override
  String get modelAlreadyDownloaded => 'Modelo jam elŝutita';

  @override
  String downloadFailed(String error) {
    return 'Elŝuto malsukcesis: $error';
  }

  @override
  String get enterModelIdentifier => 'Bonvolu enigi modelidentigilon aŭ URL-on';

  @override
  String get modelAlreadyLoaded => 'Modelo jam ŝargita';

  @override
  String get currentlyLoaded => 'Nun ŝargitaj:';

  @override
  String loadAlongsideWarning(String name) {
    return 'Ŝargi \"$name\" apud la jam ŝargita(j) modelo(j) uzos aldonan memoron.';
  }

  @override
  String get unloadAllAndLoad => 'Malŝargi ĉiujn kaj ŝargi';

  @override
  String get swap => 'Interŝanĝi';

  @override
  String get loadAlongside => 'Ŝargi apude';

  @override
  String get loadParamsConflictTitle => 'Ŝargaj agordoj malsamas';

  @override
  String loadParamsConflictBody(String name) {
    return '\"$name\" jam estas ŝargita en LM Studio kun agordoj aliaj ol la agordoj de modelŝargado en LM Mini. Reŝargado povas daŭri minuton kaj uzi aldonan memoron.';
  }

  @override
  String get loadParamsConflictTableHeader => 'Malsamaj parametroj:';

  @override
  String get loadParamsLmStudio => 'LM Studio';

  @override
  String get loadParamsLmMini => 'LM Mini';

  @override
  String get loadParamsConflictHint =>
      'Uzi la ŝargitajn agordojn de LM Studio evitas reŝargon. Malŝargo kaj reŝargo aplikas viajn agordojn de LM Mini. Ŝargi apude tenas ambaŭ instancojn en la memoro.';

  @override
  String get loadParamsUseExisting => 'Uzi la agordojn de LM Studio';

  @override
  String get loadParamsReloadWithMini =>
      'Malŝargi kaj ŝargi kun la agordoj de LM Mini';

  @override
  String get loadParamsLoadParallel =>
      'Ŝargi kun la agordoj de LM Mini (paralele)';

  @override
  String get reloadModelForContextTitle => 'Ĉu reŝargi la modelon?';

  @override
  String reloadModelForContextBody(String name, String loaded, String desired) {
    return 'La longo de la kunteksto estas aplikata, kiam la modelo ŝargiĝas. \"$name\" estas ŝargita kun $loaded. Ĉu reŝargi ĝin kun $desired?';
  }

  @override
  String get reloadModelForContextNow => 'Reŝargi';

  @override
  String get reloadModelForContextLater => 'Ne nun';

  @override
  String loadModelConfirm(String name) {
    return 'Ĉu ŝargi \"$name\" en la memoron?';
  }

  @override
  String get unloadModelTip =>
      'Vi povas malŝargi modelojn per la elĵeta butono aŭ el ĉi tiu ekrano post la ŝargo.';

  @override
  String get modelLoadedSuccess => 'Modelo sukcese ŝargita';

  @override
  String get failedToLoadModel => 'Ne eblis ŝargi la modelon';

  @override
  String get modelInfo => 'Informoj pri la modelo';

  @override
  String get infoName => 'Nomo';

  @override
  String get infoType => 'Tipo';

  @override
  String get infoArchitecture => 'Arkitekturo';

  @override
  String get infoPublisher => 'Eldonanto';

  @override
  String get infoQuantization => 'Kvantumigo';

  @override
  String get infoParameters => 'Parametroj';

  @override
  String get infoSize => 'Grando';

  @override
  String get infoMaxContext => 'Maks. kunteksto';

  @override
  String get infoLoadedContext => 'Ŝargita kunteksto';

  @override
  String get infoStatus => 'Stato';

  @override
  String get available => 'Disponebla';

  @override
  String get capabilities => 'Kapabloj';

  @override
  String get standardTextGeneration => 'Norma tekstgenerado';

  @override
  String get unloadModelTitle => 'Malŝargi modelon';

  @override
  String unloadModelConfirm(String name) {
    return 'Ĉu malŝargi \"$name\" el la memoro?';
  }

  @override
  String get freeResourcesTip => 'Tio liberigos rimedojn de GPU/RAM.';

  @override
  String get modelUnloadedSuccess => 'Modelo sukcese malŝargita';

  @override
  String get failedToUnloadModel => 'Ne eblis malŝargi la modelon';

  @override
  String get enableImageGeneration => 'Ŝalti bildgeneradon';

  @override
  String get showImageButtons => 'Montri bildbutonojn ĉe babilmesaĝoj';

  @override
  String get serverConnection => 'Konekto al la servilo';

  @override
  String get serverUrl => 'URL de la servilo';

  @override
  String get test => 'Testi';

  @override
  String get connected => 'Konektita';

  @override
  String get model => 'Modelo';

  @override
  String get checkpoint => 'Kontrolpunkto';

  @override
  String get generationParameters => 'Parametroj de generado';

  @override
  String get negativePrompt => 'Negativa instrukcio';

  @override
  String get steps => 'Paŝoj';

  @override
  String get cfgScale => 'CFG-skalo';

  @override
  String get width => 'Larĝo';

  @override
  String get height => 'Alto';

  @override
  String get sampler => 'Specimenilo';

  @override
  String get scheduler => 'Planilo';

  @override
  String get automatic => 'Aŭtomata';

  @override
  String get seedLabel => 'Semo (-1 = hazarda)';

  @override
  String get batchSize => 'Grando de la aro';

  @override
  String get options => 'Opcioj';

  @override
  String get restoreFaces => 'Ripari vizaĝojn';

  @override
  String get restoreFacesSubtitle => 'Korekti vizaĝojn en generitaj bildoj';

  @override
  String get tiling => 'Kaheligo';

  @override
  String get tilingSubtitle => 'Generi senjuntajn kaheligeblajn teksturojn';

  @override
  String get promptOptions => 'Opcioj de la instrukcio';

  @override
  String get reviewPromptBeforeSending =>
      'Kontroli la instrukcion antaŭ la sendo';

  @override
  String get reviewPromptSubtitle =>
      'Redakti la bildinstigon antaŭ la generado';

  @override
  String get autoGenerateImage => 'Aŭtomate generi bildon';

  @override
  String get autoGenerateSubtitle =>
      'Aŭtomate generi bildon, kiam la AI donas instrukcion';

  @override
  String get resetToDefaults => 'Restarigi la defaŭltojn';

  @override
  String get featureRequestsTitle => 'Petoj pri funkcioj';

  @override
  String get featureRequestsUnavailable => 'Petoj pri funkcioj ne disponeblas';

  @override
  String get featureRequestsUnavailableDetail =>
      'Ĉi tiu funkcio postulas retkonekton. Bonvolu kontroli vian konekton kaj reprovi poste.';

  @override
  String get tryAgain => 'Reprovi';

  @override
  String get votesLeft => 'restas';

  @override
  String get popular => 'Popularaj';

  @override
  String get myRequests => 'Miaj petoj';

  @override
  String get completed => 'Plenumitaj';

  @override
  String get submitIdea => 'Sendi ideon';

  @override
  String get noFeatureRequests => 'Ankoraŭ neniu peto pri funkcio';

  @override
  String get beFirstToSubmit => 'Estu la unua, kiu sendas ideon!';

  @override
  String get noRequestsSubmitted => 'Neniu peto sendita';

  @override
  String get tapToSubmitFirst =>
      'Tuŝetu la suban butonon por sendi vian unuan ideon!';

  @override
  String get noCompletedRequests => 'Neniu plenumita peto';

  @override
  String get completedRequestsAppear =>
      'Plenumitaj kaj malakceptitaj petoj aperos ĉi tie.';

  @override
  String get adminReplied => 'La administranto respondis';

  @override
  String get submitFeatureRequest => 'Sendi peton pri funkcio';

  @override
  String get titleRequired => 'Titolo *';

  @override
  String get titleHint => 'Mallonga resumo de via ideo';

  @override
  String get descriptionRequired => 'Priskribo *';

  @override
  String get descriptionHint => 'Priskribu detale vian peton pri funkcio';

  @override
  String get yourNameOptional => 'Via nomo (nedeviga)';

  @override
  String get leaveBlankAnonymous => 'Lasu malplena por sendi anonime';

  @override
  String get fillTitleAndDescription =>
      'Bonvolu plenigi la titolon kaj la priskribon';

  @override
  String get featureRequestSubmitted => 'Peto pri funkcio sendita!';

  @override
  String get submit => 'Sendi';

  @override
  String get featureRequest => 'Peto pri funkcio';

  @override
  String get votedTooltip => 'Voĉdonite';

  @override
  String get voteForThis => 'Voĉdoni por ĉi tio';

  @override
  String get adminControls => 'Administraj regiloj';

  @override
  String get changeStatus => 'Ŝanĝi la staton';

  @override
  String get officialReply => 'Oficiala respondo';

  @override
  String get deleteRequest => 'Forigi la peton';

  @override
  String get unableToLoadComments => 'Ne eblas ŝargi la komentojn';

  @override
  String commentsCount(int count) {
    return 'Komentoj ($count)';
  }

  @override
  String get readMore => 'Legi pli';

  @override
  String get showLess => 'Montri malpli';

  @override
  String get deleteYourRequest => 'Forigi vian peton';

  @override
  String get anonymous => 'Anonimulo';

  @override
  String get officialResponse => 'Oficiala respondo';

  @override
  String get noCommentsYet => 'Ankoraŭ neniu komento';

  @override
  String get beFirstToComment => 'Estu la unua, kiu esprimas sian opinion!';

  @override
  String get adminBadge => 'ADMIN';

  @override
  String get moderatorBadge => 'MOD';

  @override
  String get experiencedUserBadge => 'SPERT';

  @override
  String get adminManageSubmitter => 'Administri la sendinton';

  @override
  String get adminManageUserTitle => 'Administri la uzanton';

  @override
  String get adminUserUpdated => 'Uzanto ĝisdatigita';

  @override
  String get adminCommunityRoles => 'Komunumaj roloj';

  @override
  String get adminModeratorRole => 'Kontrolanto';

  @override
  String get adminModeratorRoleSubtitle =>
      'Povas preteriri la limojn kontraŭ komenta trudado kaj montras la insignon Mod';

  @override
  String get adminExperiencedUserRole => 'Sperta uzanto';

  @override
  String get adminExperiencedUserRoleSubtitle =>
      'Montras la insignon «Sperta» ĉe komentoj pri petoj pri funkcioj';

  @override
  String get adminGrantPremiumTitle => 'Donaci senpagan Pro';

  @override
  String get adminGrantPremiumSubtitle =>
      'Doni al ĉi tiu uzanto senpagan LM Mini Pro por limigita tempo';

  @override
  String get adminGrantPremiumAmountLabel => 'Daŭro';

  @override
  String get adminGrantPremiumAmountHint => 'Enigu kvanton';

  @override
  String get adminGrantPremiumUnitDays => 'Tagoj';

  @override
  String get adminGrantPremiumUnitWeeks => 'Semajnoj';

  @override
  String get adminGrantPremiumUnitMonths => 'Monatoj';

  @override
  String get adminGrantPremiumGrantButton => 'Donaci Pro';

  @override
  String get adminGrantPremiumInvalidAmount => 'Enigu pozitivan nombron';

  @override
  String get adminGrantPremiumReasonLabel => 'Kialo';

  @override
  String get adminGrantPremiumReasonHint =>
      'Nedeviga — montrata al la uzanto (ekz. Pardonu la ĝenon)';

  @override
  String adminGrantPremiumDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tagoj',
      one: '1 tago',
    );
    return '$_temp0';
  }

  @override
  String adminGrantPremiumDurationWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semajnoj',
      one: '1 semajno',
    );
    return '$_temp0';
  }

  @override
  String adminGrantPremiumDurationMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monatoj',
      one: '1 monato',
    );
    return '$_temp0';
  }

  @override
  String get adminRevokePremiumTitle => 'Nuligi la senpagan Pro';

  @override
  String get adminRevokePremiumMessage =>
      'Ĉu forigi la aktivan Pro-aliron, kiun administranto donacis al ĉi tiu uzanto?';

  @override
  String get adminRevokePremiumConfirm => 'Nuligi la donacon';

  @override
  String get premiumGrantBannerTitle => 'Vi ricevis senpagan Pro';

  @override
  String premiumGrantBannerBody(String duration) {
    return 'Senpaga LM Mini Pro dum $duration. Ĝuu la premiumajn funkciojn, dum ĝi daŭras.';
  }

  @override
  String premiumGrantBannerReason(String reason) {
    return 'Kialo: $reason';
  }

  @override
  String get premiumGrantDialogTitle => 'Senpaga Pro malŝlosita';

  @override
  String premiumGrantDialogBody(String duration) {
    return 'Administranto donacis al vi senpagan LM Mini Pro dum $duration. Nuba sekurkopio, memoraĵoj, analizo kaj pli nun disponeblas.';
  }

  @override
  String premiumGrantDialogReason(String reason) {
    return 'Kialo: $reason';
  }

  @override
  String get premiumGrantDialogButton => 'Bonege';

  @override
  String get youBadge => 'VI';

  @override
  String get deleteComment => 'Ĉu vi certe volas forigi ĉi tiun komenton?';

  @override
  String maxCommentsReached(int max) {
    return 'Vi afiŝis $max komentojn sinsekve. Atendu, ĝis alia uzanto respondos.';
  }

  @override
  String get addYourName => 'Aldonu vian nomon';

  @override
  String get replyAsAdmin => 'Respondi kiel administranto...';

  @override
  String get writeComment => 'Skribu komenton...';

  @override
  String get errorTryAgain => 'Eraro: bonvolu reprovi.';

  @override
  String statusUpdated(String status) {
    return 'Stato ŝanĝita al $status';
  }

  @override
  String get addOfficialResponse => 'Aldonu oficialan respondon...';

  @override
  String get replySaved => 'Respondo konservita';

  @override
  String get deleteRequestConfirm =>
      'Ĉu vi certe volas forigi ĉi tiun peton pri funkcio? Tio ne estas malfarebla.';

  @override
  String get requestDeleted => 'Peto forigita';

  @override
  String get deleteCommentTitle => 'Forigi komenton';

  @override
  String get deleteCommentConfirm =>
      'Ĉu vi certe volas forigi ĉi tiun komenton?';

  @override
  String get commentDeleted => 'Komento forigita';

  @override
  String get generationParametersSection => 'PARAMETROJ DE GENERADO';

  @override
  String get temperature => 'Temperaturo';

  @override
  String get temperatureSubtitle =>
      'Kiom kreaj aŭ koncentritaj estas la respondoj. Malpli = pli zorgeme; pli = pli varie.';

  @override
  String get topP => 'Top P';

  @override
  String get topPSubtitle =>
      'Kiom larĝan gamon da vortelektoj permesi. Malpli = pli koncentritaj respondoj.';

  @override
  String get minP => 'Min P';

  @override
  String get minPSubtitle =>
      'Ignoras tre malverŝajnajn vortelektojn. Pli = pli sekura, pli antaŭvidebla teksto.';

  @override
  String get repeatPenalty => 'Puno por ripetado';

  @override
  String get repeatPenaltySubtitle =>
      'Malinstigas la AI ripeti la samajn frazojn. 1.0 = malŝaltita.';

  @override
  String get frequencyPenalty => 'Puno por ofteco';

  @override
  String get frequencyPenaltySubtitle =>
      'Malpliigas vortojn, kiujn la AI uzas tro ofte.';

  @override
  String get presencePenalty => 'Puno por ĉeesto';

  @override
  String get presencePenaltySubtitle =>
      'Instigas la AI enkonduki novajn temojn anstataŭ reuzi malnovajn.';

  @override
  String get tokenLimits => 'LIMOJ DE ĴETONOJ';

  @override
  String get maxOutputTokens => 'Maks. eligaj ĵetonoj';

  @override
  String get maxOutputTokensSubtitle =>
      'Kiom longa povas esti unu respondo. Pli = pli longaj respondoj (kaj pli da atendo).';

  @override
  String maxTokensOverContextWarning(String context) {
    return 'Pli ol la kunteksto de $context, kiun ĉi tiu modelo povas uzi. Via mesaĝo kaj la respondo devas kune enteniĝi, do tenu ĉi tion multe sub $context.';
  }

  @override
  String loadedContextDiffers(String loaded) {
    return 'LM Studio ŝargis ĉi tiun modelon kun $loaded. Reŝargu ĝin por uzi ĉi tiun agordon.';
  }

  @override
  String get contextWindow => 'Kunteksta fenestro';

  @override
  String get contextWindowSubtitle =>
      'Kiom el la babilo la AI povas memori samtempe. Pli alta valoro uzas pli da memoro.';

  @override
  String get modelLoadingConfig => 'AGORDOJ DE MODELŜARGADO';

  @override
  String get loadContextLength => 'Longo de la kunteksto';

  @override
  String get loadContextSubtitle =>
      'Kiom da kunteksto la modelo povas uzi por babilo kaj kiam ŝargita en LM Studio. Pli alta valoro uzas pli da memoro / VRAM.';

  @override
  String get contextFitTitle => 'Kiam la kunteksto estas plena';

  @override
  String get contextFitSubtitle =>
      'Babilu plu, enigante la historion en 90% de la ŝargita kunteksto. Densigo verkas resumon, kiun vi povas reuzi, se la servila seanco perdiĝas.';

  @override
  String get contextFitOff => 'Halti';

  @override
  String get contextFitRoll => 'Ruli';

  @override
  String get contextFitCutMiddle => 'Tranĉi la mezon';

  @override
  String get contextFitOffHelp =>
      'Montri eraron, kiam la instrukcio estas pli granda ol la kunteksto de la modelo.';

  @override
  String get contextFitRollHelp =>
      'Forĵeti la plej malnovajn mesaĝojn kaj konservi la lastajn.';

  @override
  String get contextFitCutMiddleHelp =>
      'Konservi la komencon de la babilo kaj la lastajn vicojn; forĵeti la mezon.';

  @override
  String get compactChat => 'Densigi';

  @override
  String get compactingChat => 'Densigado…';

  @override
  String get compactChatHint =>
      'Resumi pli malnovajn mesaĝojn, por ke vi povu plu babili en ĉi tiu kunteksta fenestro.';

  @override
  String get compactChatDone =>
      'Babilo densigita. La sekva sendo uzos la resumon kaj la novajn mesaĝojn.';

  @override
  String get compactChatFailed => 'Ne eblis densigi ĉi tiun babilon. Reprovu.';

  @override
  String get compactChatNeedModel => 'Elektu modelon antaŭ ol densigi.';

  @override
  String get evalBatchSize => 'Grando de la taksa aro';

  @override
  String get evalBatchSubtitle =>
      'Kiom da teksto estas traktata samtempe dum la ŝargo. Pli alta valoro povas esti pli rapida, sed uzas pli da memoro.';

  @override
  String get numExperts => 'Nombro de spertuloj';

  @override
  String get numExpertsSubtitle =>
      'Nur por modeloj de la tipo “mixture of experts”. Lasu malplena, krom se vi scias, ke vi bezonas ĝin.';

  @override
  String get flashAttention => 'Flash Attention';

  @override
  String get flashAttentionSubtitle =>
      'Rapidigas la modelon kaj povas uzi malpli da memoro. Lasu ŝaltita, krom se io paneas.';

  @override
  String get offloadKvCache => 'Transloki la KV-kaŝmemoron al la GPU';

  @override
  String get offloadKvCacheSubtitle =>
      'Uzas la GPU por pli efike memori la babilon. Lasu ŝaltita, se vi havas GPU.';

  @override
  String get keepThinkingInContext => 'Konservi pensadon en la kunteksto';

  @override
  String get keepThinkingInContextSubtitle =>
      'Kiam malŝaltite, LM Studio ricevas nur la antaŭajn respondojn, do longa pensado ne plenigas la kuntekston. La respondoj eble komenciĝos iom pli malrapide.';

  @override
  String get resizeImageForPhysicalBatch =>
      'Regrandigi bildojn laŭ la fizika aro';

  @override
  String get resizeImageForPhysicalBatchSubtitle =>
      'Malgrandigi foton, kiam ĝi uzus pli da ĵetonoj ol la fizika aro de la loka servilo, por ke la modelo ne kolapsu.';

  @override
  String get resizeImageForPhysicalBatchHelp =>
      'LM Studio, Ollama, Jan, Unsloth, oMLX kaj modeloj sur la aparato tenas fizikan aron de 512 ĵetonoj. Plengranda foto povas okupi 560 aŭ pli da vidaj ĵetonoj. Tiam la servilo ĉesigas la peton kaj la modelo malŝargiĝas. Kiam ĉi tio estas ŝaltita, Mini mezuras la foton kaj malgrandigas ĝin, por ke ĝi restu sub tiu aro. Malŝaltu por sendi la originalan bildon.';

  @override
  String get chainOfThoughtSubtitle =>
      'Montri la paŝon-post-paŝan pensadon de la AI, kiam ĝi disponeblas.';

  @override
  String get reasoningUnsupportedToast =>
      'Ĉi tiu modelo ne subtenas rezonadon en LM Studio. Rezonado estis malŝaltita.';

  @override
  String get reasoningNotExposedChatHint =>
      'LM Studio ne subtenas malŝalton de rezonado por ĉi tiu modelo. Provu alian modelon.';

  @override
  String get premiumSearchActive => 'Premiuma serĉo aktiva';

  @override
  String get premiumSearchPlusSearxng => ' + SearXNG';

  @override
  String get webSearchDisabledAll => 'Reta serĉo malŝaltita por ĉiuj babiloj';

  @override
  String get configureSearch => 'Agordi la serĉon';

  @override
  String get advancedFeaturesSection => 'ALTNIVELAJ FUNKCIOJ';

  @override
  String get howToolCallingWorks => 'Kiel funkcias ilvokado';

  @override
  String get stepAskQuestion => 'Vi faras demandon';

  @override
  String get stepAskExample => 'ekz. \"Kia estas la vetero en Tokio?\"';

  @override
  String get stepAiRequestsTool => 'La AI petas ilon';

  @override
  String get stepAiRequestsExample =>
      'La modelo decidas, ke ĝi bezonas retan serĉon';

  @override
  String get stepAppExecutes => 'La apo rulas la ilon';

  @override
  String get stepAppExecutesExample => 'Serĉas per Premiuma serĉo aŭ SearXNG';

  @override
  String get stepResultsSent => 'La rezultoj estas sendataj al la AI';

  @override
  String get stepResultsExample =>
      'La serĉrezultoj estas aldonataj al la konversacio';

  @override
  String get stepAiAnswers => 'La AI generas respondon';

  @override
  String get stepAiAnswersExample => 'La modelo kunmetas utilan respondon';

  @override
  String get toolCallingModelNote => 'kiel Qwen, Llama 3.1+ aŭ Mistral.';

  @override
  String get searxngSetup => 'Starigo de SearXNG';

  @override
  String get searxngDescription =>
      'SearXNG estas libera metaserĉilo, kiu respektas privatecon kaj kiun vi povas gastigi mem.';

  @override
  String get dockerRecommended => 'Opcio 1: Docker (rekomendata)';

  @override
  String get publicInstance => 'Opcio 2: Uzi publikan instancon';

  @override
  String get findPublicInstances => 'Trovu publikajn instancojn ĉe:';

  @override
  String get selfHostRecommended =>
      'Memgastigado estas rekomendata por fidindeco.';

  @override
  String get clipboardEmpty =>
      'La tondujo estas malplena. Unue kopiu la enhavon de via mcp.json.';

  @override
  String get clipboardAccessFailed =>
      'Ne eblis aliri la tondujon. Bonvolu alglui permane en la suban kampon.';

  @override
  String get pasteFromClipboard => 'Alglui el la tondujo';

  @override
  String get httpServersImportNote =>
      'HTTP-serviloj → Efemeraj MCP-oj (sendataj al LM Studio kun ĉiu peto)';

  @override
  String get localMcpsImportNote =>
      'Lokaj MCP-oj → Integritaj MCP-oj (uzas la formaton \"mcp/name\")';

  @override
  String get noValidMcpServers => 'Neniu valida MCP-servilo trovita';

  @override
  String get serverAlreadyAdded => 'Ĉi tiu servilo jam estas aldonita';

  @override
  String get themeSection => 'ETOSO';

  @override
  String get themeLabel => 'Etoso';

  @override
  String get glassEffectsLabel => 'Vitraj efektoj';

  @override
  String get glassEffectsSubtitle =>
      'Matvitra malklarigo ĉe kapoj kaj menuoj. Malŝaltu por malpli varmigi la aparaton kaj ŝpari baterion.';

  @override
  String get lowBatteryModeLabel => 'Bateriŝpara reĝimo';

  @override
  String get lowBatteryModeSubtitle =>
      'Malŝaltas la vitron, montras simplan tekston dum la respondo fluas, kaj sinkronigas Home/iCloud nur post la fino de la mesaĝo. La ekrano restas ŝaltita ĝis la respondo finiĝas, por ke la fluo ne interrompiĝu.';

  @override
  String get backgroundSection => 'FONO';

  @override
  String get chatBackground => 'Fonbildo';

  @override
  String get chatBackgroundSubtitle => 'Foto malantaŭ ĉiu babilo';

  @override
  String get avatarsSection => 'BILDOJ';

  @override
  String get chatHeaderAvatarLabel => 'Vizaĝo supre';

  @override
  String get chatHeaderAvatarSubtitle =>
      'Montri malgrandan bildon en la kapo de la babilo';

  @override
  String get avatarAboveMessageLabel => 'Bildo super la mesaĝoj';

  @override
  String get avatarAboveMessageSubtitle => 'Meti la vizaĝon super la vezikon';

  @override
  String get fullWidthAssistantLabel => 'Plenlarĝaj respondoj';

  @override
  String get fullWidthAssistantSubtitle =>
      'Viaj mesaĝoj restas en veziko. La teksto de la asistanto uzas la tutan vicon';

  @override
  String get tryFullWidthTitle => 'Provu la novan plenlarĝan vidon';

  @override
  String get tryFullWidthBody =>
      'La respondoj de la asistanto uzas la tutan vicon, sen veziko malantaŭ la teksto. Vi povas iam ajn reŝanĝi en Aspekto.';

  @override
  String get tryFullWidthOpenAppearance => 'Malfermi Aspekton';

  @override
  String get tryFullWidthNotNow => 'Ne nun';

  @override
  String get streamingPhaseLoadingModel => 'Ŝargado de la modelo';

  @override
  String get streamingPhaseProcessingPrompt => 'Traktado de la instrukcio';

  @override
  String get streamingPhaseThinking => 'Pensado';

  @override
  String get streamingPhaseWriting => 'Verkado de la respondo';

  @override
  String get streamingPhaseSearching => 'Serĉado';

  @override
  String get streamingPhaseUsingTools => 'Uzado de iloj';

  @override
  String get streamingPhaseReadingPicture => 'Legado de la bildo';

  @override
  String get streamingPhaseDownloadingVisionFile =>
      'Elŝutado de la vida dosiero';

  @override
  String streamingPhaseConnecting(String provider) {
    return 'Konektado al $provider…';
  }

  @override
  String get networkOfflineTitle => 'Vi estas senreta';

  @override
  String get networkOfflineBody =>
      'Konektu al Wi-Fi aŭ poŝtelefona reto kaj reprovu.';

  @override
  String networkNeedsWifiTitle(String provider) {
    return 'Per poŝtelefona reto — $provider bezonas Wi-Fi';
  }

  @override
  String networkNeedsWifiBody(String provider, String host) {
    return '$provider sur via komputilo ($host) estas atingebla nur en la sama Wi-Fi-reto kiel via komputilo. Konektu al tiu Wi-Fi, aŭ ŝaltu Foran aliron por uzi ĝin de ie ajn.';
  }

  @override
  String networkLostWifiTitle(String provider) {
    return 'Konekto al $provider perdita';
  }

  @override
  String get networkLostWifiBody =>
      'Via telefono forlasis la Wi-Fi-reton. Rekonektu al la sama Wi-Fi kiel via komputilo, aŭ ŝaltu Foran aliron por plu babili de ie ajn.';

  @override
  String get networkUseRemoteAccess => 'Uzi Foran aliron';

  @override
  String get networkSwitchProvider => 'Ŝanĝi provizanton';

  @override
  String get messageNotDelivered => 'Ne liverita · Tuŝetu por reprovi';

  @override
  String get messageRetrying => 'Sendado…';

  @override
  String get messageNotDeliveredA11y =>
      'Mesaĝo ne liverita. Tuŝetu por reprovi.';

  @override
  String get previewUserMessage => 'Kiu estas la ingo sur ĉi tiu plato?';

  @override
  String get bubbleAvatarSizeLabel => 'Grando de la bildo';

  @override
  String bubbleAvatarRadiusValue(int value) {
    return 'Grando $value';
  }

  @override
  String get userAvatarLabel => 'Vi';

  @override
  String get yourProfilePicture => 'Kiel vi aspektas en babiloj';

  @override
  String get assistantAvatarLabel => 'AI';

  @override
  String get aiAssistantPicture => 'Defaŭlta aspekto de la AI';

  @override
  String get chatBehaviorSection => 'BABILA TEKSTO';

  @override
  String get fontSizeLabel => 'Grando de la teksto';

  @override
  String get iconSizeLabel => 'Grando de la butonoj';

  @override
  String pointsValue(int value) {
    return '$value';
  }

  @override
  String get previewLabel => 'Antaŭrigardo';

  @override
  String get previewAssistantMessage =>
      'Saluton! Mi estas via AI-asistanto. Kiel mi povas helpi vin hodiaŭ? Jen **grasa** vorto kaj iom da `enlinia kodo`.';

  @override
  String get readAloud => 'Laŭtlegi';

  @override
  String appearanceActionTapped(String label) {
    return '$label tuŝetita';
  }

  @override
  String get autoScrollStreaming => 'Sekvi novajn respondojn';

  @override
  String get autoScrollStreamingSubtitle =>
      'Teni la babilon ĉe la plej novaj vortoj, dum ili aperas';

  @override
  String get showChatStarters => 'Sugestoj por nova babilo';

  @override
  String get showChatStartersSubtitle =>
      'Montri rulumantajn instigajn butonetojn en malplenaj babiloj';

  @override
  String get useLegacyComposer => 'Malnova mesaĝkampo';

  @override
  String get useLegacyComposerSubtitle =>
      'Uzi la klasikan kompaktan mesaĝkampon anstataŭ la novan brilan';

  @override
  String get hideAvatarsLabel => 'Kaŝi bildojn';

  @override
  String get moreSpaceForContent => 'Donas iom pli da spaco al la mesaĝoj';

  @override
  String get enterKeyBehaviorLabel => 'Enen-klavo';

  @override
  String get enterKeyAutoDescription =>
      'Sendi per komputila klavaro, nova linio en telefono';

  @override
  String get enterKeySendDescription =>
      'Enter sendas · Shift+Enter por nova linio';

  @override
  String get enterKeyNewlineDescription => 'Enter ĉiam komencas novan linion';

  @override
  String get sendLabel => 'Sendi';

  @override
  String get newLineLabel => 'Nova linio';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Hela';

  @override
  String get themeDark => 'Malhela';

  @override
  String get backLabel => 'Reen';

  @override
  String get nextLabel => 'Sekva';

  @override
  String get getStartedLabel => 'Ekuzi';

  @override
  String get connectionSuccessful => 'Sukcese konektite!';

  @override
  String get connectionFailedMessage => 'Konekto malsukcesis';

  @override
  String get lmStudioServerFoundNeedsKey =>
      'Servilo trovita! Aldonu vian API-ŝlosilon supre, poste tuŝetu «Testi la konekton».';

  @override
  String get lmStudioScanServerNeedsKey =>
      'Trovita — aldonu API-ŝlosilon por konekti';

  @override
  String lmStudioUsingServerNeedsKey(String url) {
    return 'Uzata estas $url. Aldonu vian API-ŝlosilon sube, poste testu la konekton.';
  }

  @override
  String get lmStudioAuthDialogTitle => 'Servilo trovita';

  @override
  String get lmStudioAuthDialogMessage =>
      'Ĉi tiu servilo postulas API-ŝlosilon. Algluu vian ĵetonon de LM Studio sube por konekti.';

  @override
  String get lmStudioAuthHelpHint =>
      'En LM Studio malfermu Developer mode → Server settings → Manage tokens por krei aŭ kopii vian API-ŝlosilon.';

  @override
  String get welcomeWizardThemeTitle => 'Elektu vian etoson';

  @override
  String get welcomeWizardAppearanceTitle => 'Adaptu la aspekton';

  @override
  String get welcomeWizardAppearancePreviewMessage =>
      'Saluton! Tiel aspektos viaj babilmesaĝoj.';

  @override
  String get apiTokenOptionalLabel => 'API-ĵetono (nedeviga)';

  @override
  String get welcomeWizardExperienceTitle => 'Kiel vi uzas AI?';

  @override
  String get welcomeWizardExperienceSubtitle =>
      'Ni adaptos la rekomendojn. Vi povos ŝanĝi ĉion poste.';

  @override
  String get welcomeWizardBeginnerTitle => 'Komencanto';

  @override
  String get welcomeWizardBeginnerSubtitle =>
      'Simple — pli klaraj Agordoj, kaj ni sugestos bonan modelon por via telefono.';

  @override
  String get welcomeWizardPowerTitle => 'Sperta uzanto';

  @override
  String get welcomeWizardPowerSubtitle =>
      'Plenaj Agordoj kaj elektoj — modeloj sur la aparato kaj komputilaj serviloj kiel LM Studio.';

  @override
  String get welcomeWizardSetupTitleBeginner => 'Elektu modelon';

  @override
  String get welcomeWizardSetupTitlePower => 'Elektu vian aranĝon';

  @override
  String get welcomeWizardSetupSubtitleBeginner =>
      'Tuŝetu modelon por elŝuti ĝin. Aŭ konektu komputilon en via Wi‑Fi.';

  @override
  String get welcomeWizardSetupSubtitlePower =>
      'Elektu modelon aŭ konektu komputilan servilon.';

  @override
  String get welcomeWizardModelFasterBlurb =>
      'Rapidaj respondoj. Bonega por ĉiutaga babilo.';

  @override
  String get welcomeWizardModelBalancedBlurb =>
      'Bona ekvilibro inter rapido kaj kvalito.';

  @override
  String get welcomeWizardModelBestBlurb =>
      'La plej alta kvalito, kiu taŭgas por via aparato.';

  @override
  String get welcomeWizardNameTitle => 'Kiel la AI nomu vin?';

  @override
  String get welcomeWizardNameSubtitle =>
      'Persona nomo aŭ kromnomo tute sufiĉas. Vi povas preterpasi ĉi tion.';

  @override
  String get welcomeWizardNameHint => 'ekz. Alex';

  @override
  String get welcomeWizardFinish => 'Fini';

  @override
  String get welcomeWizardContinue => 'Daŭrigi';

  @override
  String get welcomeWizardSkip => 'Preterpasi';

  @override
  String get welcomeWizardConnectLmStudio => 'Konekti LM Studio';

  @override
  String get pickColor => 'Elekti koloron';

  @override
  String get hueLabel => 'Kolortono';

  @override
  String get saturationLabel => 'Satureco';

  @override
  String get lightnessLabel => 'Heleco';

  @override
  String get alphaLabel => 'Alfo';

  @override
  String get hexLabel => 'Hex';

  @override
  String get personaModeLabel => 'Rolula reĝimo';

  @override
  String get personaModeSubtitle =>
      'Aldoni profilbildon, akcentan koloron, voĉon kaj preferatan modelon por grupaj babiloj';

  @override
  String get avatarLabel => 'Profilbildo';

  @override
  String get customAvatarSet => 'Propra profilbildo agordita';

  @override
  String get noAvatar => 'Neniu profilbildo';

  @override
  String get accentColorLabel => 'Akcenta koloro';

  @override
  String get defaultLabel => 'Defaŭlta';

  @override
  String get preferredModelLabel => 'Preferata modelo';

  @override
  String get preferredModelAny => 'Neniu (uzi iun ajn)';

  @override
  String get personaChooseProviderTitle => 'Elekti provizanton';

  @override
  String get personaChooseProviderSubtitle =>
      'Viaj agorditaj provizantoj. Aldonu pliajn en Agordoj.';

  @override
  String get personaCloudProvidersSection => 'Nubaj provizantoj';

  @override
  String get personaKokoroVoiceLabel => 'Voĉo de Kokoro';

  @override
  String get personaKokoroVoiceSubtitle =>
      'Voĉo uzata, kiam ĉi tiu rolulo parolas (voĉa babilo / laŭtlegado)';

  @override
  String get personaKokoroVoiceGlobal => 'Uzi la ĝeneralan voĉan agordon';

  @override
  String get personaKokoroVoicePickerTitle => 'Voĉo de la rolulo';

  @override
  String get personaKokoroSpeedLabel => 'Parolrapido';

  @override
  String get personaKokoroSpeedGlobal => 'Uzi la ĝeneralan rapidon';

  @override
  String personaKokoroSpeedValue(String speed) {
    return '${speed}x';
  }

  @override
  String get voiceWhisperModelLabel => 'Modelo Whisper';

  @override
  String get voiceWhisperModelTapToChoose =>
      'Tuŝu por elekti grandon kaj elŝuti';

  @override
  String get imageGenSeedLabel => 'Semo de bildgenerado';

  @override
  String imageGenSeedFixed(int seed) {
    return 'Fiksa semo: $seed';
  }

  @override
  String get imageGenSeedRandomGlobal => 'Hazarda (uzi la ĝeneralan agordon)';

  @override
  String get personaComfyWorkflowLabel => 'Laborfluo de ComfyUI';

  @override
  String get personaComfyWorkflowUseGlobal => 'Uzi la ĝeneralan agordon';

  @override
  String personaComfyWorkflowUnavailable(String path) {
    return '$path (nun ne disponebla)';
  }

  @override
  String get personaComfyWorkflowHelper =>
      'Uzata, kiam la provizanto de bildgenerado estas ComfyUI. Lasu ĝenerala por uzi Agordoj → Bildgenerado.';

  @override
  String get personaComfyWorkflowNotComfy =>
      'Ĉi tiu asigno validas nur, kiam ComfyUI estas la aktiva bildprovizanto.';

  @override
  String get personaComfyWorkflowRefresh => 'Aktualigi laborfluojn';

  @override
  String get personaComfyWorkflowJsonLabel =>
      'Propra laborflua JSON (nedeviga)';

  @override
  String get personaComfyWorkflowJsonHint =>
      'Lasu malplena por uzi la ĝeneralan / enkonstruitan laborfluon';

  @override
  String get personaComfyWorkflowJsonHelper =>
      'Algluu laborfluon en API-formato. Subtenas %PROMPT%, %LORA%, %LORA_WEIGHT% kaj aliajn lokokupilojn.';

  @override
  String get personaComfyWorkflowJsonIgnored =>
      'Ignorata, dum konservita laborfluo estas elektita';

  @override
  String personaComfyWorkflowJsonActive(int count) {
    return 'Propra laborfluo uzata ($count signoj)';
  }

  @override
  String get personaComfyWorkflowJsonClear =>
      'Viŝi (uzi ĝeneralan / defaŭltan)';

  @override
  String get comfyUiDetails => 'Detaloj de ComfyUI';

  @override
  String get comfyUiDetailsTitle => 'Peto al ComfyUI';

  @override
  String get comfyUiDetailsCopy => 'Kopii JSON';

  @override
  String get comfyUiDetailsCopied => 'Kopiita al la tondujo';

  @override
  String get resetToGlobal => 'Restarigi al ĝenerala';

  @override
  String get setSeed => 'Agordi semon';

  @override
  String get pickAccentColor => 'Elekti akcentan koloron';

  @override
  String get imageGenSeedDialogDescription =>
      'Agordu fiksan semon, por ke ĉi tiu rolulo ĉiam generu koherajn bildojn. Lasu malplena por hazarda.';

  @override
  String get seedValueLabel => 'Valoro de la semo';

  @override
  String get seedValueHint => 'ekz. 42 (malplena = hazarda)';

  @override
  String get setLabel => 'Agordi';

  @override
  String get selectPreferredModelTitle => 'Elekti preferatan modelon';

  @override
  String get branchCreated => '🔀 Branĉo kreita';

  @override
  String get yamlFrontmatter => 'YAML-kapo';

  @override
  String get markdownFormat => 'Markdown';

  @override
  String get localNetworkBlocked => 'Aliro al la loka reto eble estas blokita';

  @override
  String get localNetworkFix =>
      'Iru al Agordoj → LM Mini → Loka reto kaj ŝaltu ĝin.';

  @override
  String get openAppSettings => 'Malfermi agordojn de la apo';

  @override
  String get memorySaved => 'Memoraĵo konservita';

  @override
  String get proSearch => 'Pro-serĉo';

  @override
  String get webSearchLabel => 'Reta serĉo';

  @override
  String get readUrl => 'Legi URL';

  @override
  String get code => 'kodo';

  @override
  String couldNotOpenFile(String error) {
    return 'Ne eblis malfermi la dosieron: $error';
  }

  @override
  String get tapOpenExternal =>
      'Tuŝu «Malfermi per ekstera apo» por vidi ĉi tiun dosieron';

  @override
  String get proSearchEnabled => 'Pro-serĉo ŝaltita';

  @override
  String get proSearchDisabled => 'Pro-serĉo malŝaltita';

  @override
  String get thinkingEnabled => 'Pensado ŝaltita por ĉi tiu babilo';

  @override
  String get thinkingDisabled => 'Pensado malŝaltita por ĉi tiu babilo';

  @override
  String get codeSandbox => 'Kod-sablujo';

  @override
  String get codeSandboxSubtitle =>
      'Ruli Python aŭ JavaScript en sekura sablujo';

  @override
  String get codeSandboxEnabled => 'Kod-sablujo ŝaltita';

  @override
  String get codeSandboxDisabled => 'Kod-sablujo malŝaltita';

  @override
  String get searxngNotConfigured => 'Aldonu URL de SearXNG por ŝalti';

  @override
  String get searxngConfiguredOff =>
      'Agordita — tuŝu por uzi anstataŭ Pro-serĉo';

  @override
  String get searxngConfigureFirst => 'Agordu URL de SearXNG antaŭ ol ŝalti';

  @override
  String get editSearxng => 'Redakti SearXNG';

  @override
  String get toolCallingLabel => 'Ilvokado';

  @override
  String get on => 'Ŝaltita';

  @override
  String get off => 'Malŝaltita';

  @override
  String get aiCanUseTools => 'La AI povas uzi ilojn en ĉi tiu babilo';

  @override
  String get toolsDisabledChat => 'Iloj malŝaltitaj por ĉi tiu babilo';

  @override
  String get webSearchChat => 'Reta serĉo';

  @override
  String get aiCanSearchWeb => 'La AI povas serĉi en la reto en ĉi tiu babilo';

  @override
  String get webSearchDisabledChat => 'Reta serĉo malŝaltita por ĉi tiu babilo';

  @override
  String get disableMemory => 'Malŝalti memoraĵojn';

  @override
  String memoryItemsActive(int count) {
    return '$count aktivaj memoraĵoj';
  }

  @override
  String get memoryDisabledChat =>
      'Memoraĵoj estas malŝaltitaj por ĉi tiu babilo. La AI ne vidos viajn konservitajn erojn.';

  @override
  String get lmStudioLocal => 'LM Studio (loka)';

  @override
  String get modelNoLongerAvailable =>
      'La antaŭe elektita modelo ne plu disponeblas. Bonvolu elekti novan modelon.';

  @override
  String get noModelsForProvider =>
      'Neniu modelo trovita por ĉi tiu provizanto. Kontrolu la API-ŝlosilon.';

  @override
  String get noModelsCheckConnection =>
      'Neniu modelo trovita. Kontrolu la konekton al LM Studio.';

  @override
  String get selectModel => 'Elekti modelon';

  @override
  String get goToModels => 'Iri al modeloj';

  @override
  String get reviewImagePrompt => 'Kontroli bildinstrukcion';

  @override
  String get editImagePromptHint => 'Redaktu la bildinstrukcion...';

  @override
  String get generate => 'Generi';

  @override
  String get imageNotFound => 'Bildo ne trovita';

  @override
  String get cameraPermissionNeeded => 'Necesas permeso por la fotilo';

  @override
  String get cameraPermissionExplain =>
      'Bonvolu permesi aliron al la fotilo por fari fotojn por bildanalizo.';

  @override
  String get photosPermissionNeeded => 'Necesas permeso por la fotoj';

  @override
  String get photosPermissionExplain =>
      'Bonvolu permesi aliron al viaj bildoj por bildanalizo.';

  @override
  String couldNotOpenFilePicker(String error) {
    return 'Ne eblis malfermi la dosierelektilon: $error';
  }

  @override
  String get filePickerCouldNotCopy =>
      'Ne eblis kopii tiun dosieron. Konservu ĝin en ĉi tiu telefono (ne en Drive aŭ Lastatempaj) kaj elektu ĝin denove.';

  @override
  String get signInToUseCloudBackup => 'Ensalutu por uzi nuban sekurkopion';

  @override
  String get cloudBackupRequiresAccount =>
      'Nuba sekurkopio postulas konton, por ke viaj ĉifritaj sekurkopioj estu sekure konservataj sub via identeco.';

  @override
  String get arguments => 'Argumentoj';

  @override
  String get selectLanguage => 'Elekti lingvon';

  @override
  String get connectionPopupTitle => 'Elektu provizanton';

  @override
  String get connectionPopupBody =>
      'Konektu LM Studio, elektu modelon sur la aparato aŭ ensalutu ĉe nuba provizanto en Agordoj.';

  @override
  String get connectionPopupDismiss => 'Poste';

  @override
  String get connectionPopupGoToSettings => 'Iri al Agordoj';

  @override
  String get remoteAccess => 'Fora aliro';

  @override
  String get scanQrCode => 'Skani QR-kodon';

  @override
  String get connectedViaLmConnect => 'Konektita per LM Connect';

  @override
  String get disconnectRemoteToChangeSettings =>
      'Fora LM Studio estas parigita per LM Connect';

  @override
  String get disconnect => 'Malkonekti';

  @override
  String get unpair => 'Malparigi';

  @override
  String get useRemoteConnection => 'Babili kun ĉi tiu Mac';

  @override
  String get useRemoteConnectionOffSubtitle =>
      'Malŝaltita — ĉi tiu telefono uzas siajn proprajn modelojn. Ŝaltu por uzi modelojn en LM Mini Home.';

  @override
  String get connectedViaLmStudio => 'Konektita per LM Studio';

  @override
  String get usingLocalServer => 'Loka servilo uzata';

  @override
  String get testing => 'Testado...';

  @override
  String connectedLatency(int ms) {
    return 'Konektita — ${ms}ms';
  }

  @override
  String get notConnected => 'Ne konektita';

  @override
  String get scanQrDescription =>
      'Skanu QR-kodon el LM Mini en Mac (Kunhavigi kun telefono) — aŭ el la malnova LM Mini Connect — por atingi viajn labortablajn modelojn de ie ajn.';

  @override
  String get remotePaired => 'Fora aparato parigita';

  @override
  String lastConnected(String time) {
    return 'Laste konektita: $time';
  }

  @override
  String get reScanQrCode => 'Reskani QR-kodon';

  @override
  String get qrRequiresPro => 'Skanado de QR-kodoj postulas LM Mini Pro';

  @override
  String get enterUrlManually => 'Enigi URL permane';

  @override
  String get enterUrlManuallySubtitle =>
      'Algluu parigan ligilon, se la fotilo ne disponeblas';

  @override
  String get relayUrlHint => 'https://relay.lmmini.com/s/…';

  @override
  String get connectWithUrl => 'Konekti per URL';

  @override
  String get invalidRelayUrl =>
      'Tio ne estas valida pariga ligilo de LM Mini. Kopiu ĝin el «Kunhavigi kun telefono» en via Mac.';

  @override
  String get invalidQrCode =>
      'Nevalida QR-kodo. Malfermu «Kunhavigi kun telefono» en LM Mini en Mac (aŭ la malnovan Connect) por generi novan.';

  @override
  String get pointCameraAtQr =>
      'Direktu vian fotilon al la QR-kodo montrata en LM Mini en Mac (Kunhavigi kun telefono)';

  @override
  String get connectedToRemoteLmStudio => 'Konektita al fora LM Studio!';

  @override
  String get failedToConnect =>
      'Konekto malsukcesis. Certigu, ke «Kunhavigi kun telefono» estas ŝaltita en LM Mini en Mac (aŭ ke la malnova Connect funkcias).';

  @override
  String get unpairRemote => 'Malparigi foran aparaton';

  @override
  String get unpairRemoteDescription =>
      'Tio forigos la konservitan foran konekton. Vi povos reparigi per skanado de nova QR-kodo.';

  @override
  String get setupGuide => 'Agorda gvidilo';

  @override
  String get downloadLmMiniConnect => 'Akiri LM Mini Home';

  @override
  String get availableForPlatforms =>
      'Rekta elŝuto por Mac · Connect por Vindozo kaj Linukso';

  @override
  String get setupStep1Title => 'Elŝuti LM Mini Home';

  @override
  String get setupStep1Desc =>
      'Akiru LM Mini Home por Mac ĉe lmmini.com. En Vindozo kaj Linukso vi ankoraŭ povas uzi LM Mini Connect.';

  @override
  String get setupStep2Title => 'Kunhavigi kun telefono';

  @override
  String get setupStep2Desc =>
      'En LM Mini Home en via Mac malfermu «Kunhavigi kun telefono» kaj ŝaltu ĝin. Ĝi tuj konektiĝas al la relajso.';

  @override
  String get setupStep3Title => 'Skani QR-kodon';

  @override
  String get setupStep3Desc =>
      'Skanu la QR-kodon montratan en via Mac. Jen ĉio!';

  @override
  String minutesAgo(int count) {
    return 'antaŭ $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'antaŭ $count h';
  }

  @override
  String daysAgo(int count) {
    return 'antaŭ $count t';
  }

  @override
  String get selectAll => 'Elekti ĉion';

  @override
  String get moveToFolder => 'Movi al dosierujo';

  @override
  String get select => 'Elekti';

  @override
  String get dismissAction => 'Fermi';

  @override
  String get createNewFolder => 'Krei novan dosierujon';

  @override
  String deleteConversations(int count) {
    return 'Ĉu forigi $count konversacio(j)n? Tio ne estas malfarebla.';
  }

  @override
  String get averages => 'MEZUMOJ';

  @override
  String get tokensPerChat => 'Ĵetonoj / babilo';

  @override
  String get msgsPerChat => 'Mesaĝoj / babilo';

  @override
  String get tokensPerMsg => 'Ĵetonoj / mesaĝo';

  @override
  String get topModel => 'Ĉefa modelo';

  @override
  String get liveActivityTitle => 'Viva aktivaĵo';

  @override
  String get liveActivityTitleAndroid => 'Fona generado';

  @override
  String get liveActivityDescription =>
      'Prilabori vian AI-peton eĉ kiam vi forlasas la apon aŭ ŝlosas ĝin';

  @override
  String get liveActivityDescriptionAndroid =>
      'Daŭrigu la generadon, kiam vi forlasas la apon — modeloj sur la aparato, LM Studio kaj nubaj provizantoj. Montras silentan daŭran sciigon kun progreso kaj tenas la HTTP-fluon viva en Android.';

  @override
  String get liveActivityAndroidOnDeviceOnly =>
      'Ŝanĝu al GGUF- aŭ MLX-modelo sur la aparato por uzi fonan generadon en Android.';

  @override
  String get liveActivityNotificationDenied =>
      'Permeso por sciigoj necesas por fona generado en Android.';

  @override
  String get premiumRemoteAccess => 'Fora aliro';

  @override
  String get premiumRemoteAccessTagline => 'LM Studio de ie ajn';

  @override
  String get premiumRemoteAccessDescription =>
      'Aliru la modelojn de via Mac aŭ komputilo de ie ajn. En Mac uzu LM Mini → Kunhavigi kun telefono. Sen pordo-plusendado aŭ VPN — skanu QR-kodon por ĉifrita relajso.';

  @override
  String get premiumLiveActivity => 'Viva aktivaĵo';

  @override
  String get premiumLiveActivityTagline => 'La AI laboras en la fono';

  @override
  String get premiumLiveActivityDescription =>
      'Prilaboru vian AI-peton eĉ kiam vi forlasas la apon aŭ ŝlosas la telefonon. Vidu la realtempan progreson de la generado sur via ŝlosekrano kaj en Dynamic Island — rigardu la kreskantan nombron de ĵetonoj kaj la generrapidon sen reiri al la apo.';

  @override
  String get premiumWebSearchTagline => 'Neniu servila agordo necesas';

  @override
  String get premiumWebSearchDescription =>
      'Tuj serĉu en la reto dum konversacioj. Funkcias per nubaj serĉ-API-oj — ne necesas mem gastigi SearXNG aŭ ion ajn agordi. Simple demandu, kaj via modelo ricevos freŝajn, realtempajn informojn el la interreto.';

  @override
  String get premiumCloudBackup => 'Ĉifrita nuba sekurkopio';

  @override
  String get premiumCloudBackupTagline => 'Ĉifrado AES-256-GCM';

  @override
  String get premiumCloudBackupDescription =>
      'Sekurkopiu ĉiujn konversaciojn al la nubo kun ĉifrado de armea nivelo. Via pasfrazo neniam forlasas vian aparaton — eĉ ni ne povas legi viajn datumojn. Restarigu en iu ajn aparato per unu tuŝo.';

  @override
  String get premiumUrlReader => 'URL-legilo';

  @override
  String get premiumUrlReaderTagline => 'Analizu iun ajn retpaĝon';

  @override
  String get premiumUrlReaderDescription =>
      'Algluu iun ajn URL, kaj via modelo legos la tutan enhavon de la paĝo. Resumu artikolojn, analizu dokumentaron, eltiru datumojn el tabeloj — ĉio sen forlasi la konversacion.';

  @override
  String get premiumBranching => 'Branĉigo de konversacioj';

  @override
  String get premiumBranchingTagline => 'Esploru alternativajn vojojn';

  @override
  String get premiumBranchingDescription =>
      'Disbranĉigu iun ajn konversacion ekde iu ajn mesaĝo por esplori «kio se»-scenarojn. Komparu malsamajn instrukciojn, provu diversajn alirojn kaj konservu viajn plej bonajn fadenojn — ĉio sen perdi la originalon.';

  @override
  String get premiumMemory => 'Memoraĵoj';

  @override
  String get premiumMemoryTagline => 'Memoras vin tra babiloj';

  @override
  String get premiumMemoryDescription =>
      'Konservu faktojn, preferojn kaj kuntekston, kiuj daŭras tra ĉiuj konversacioj. Via modelo konos vian nomon, kodstilon, preferatan lingvon kaj ĉion alian, kion vi instruas al ĝi — ĉiufoje, kiam vi komencas novan babilon.';

  @override
  String get premiumAnalytics => 'Analiza panelo';

  @override
  String get premiumAnalyticsTagline => 'Konu vian uzadon';

  @override
  String get premiumAnalyticsDescription =>
      'Sekvu uzitajn ĵetonojn, senditajn mesaĝojn, uzadon laŭ modeloj kaj mezajn respondotempojn. Komprenu viajn kutimojn de AI-uzado kaj optimumigu vian laborfluon per belaj diagramoj.';

  @override
  String get premiumCloudApi => 'Nubaj API-provizantoj';

  @override
  String get premiumCloudApiTagline => 'Mistral, Anthropic kaj pli';

  @override
  String get premiumCloudApiDescription =>
      'Konektu al nubaj LLM-provizantoj apud viaj lokaj modeloj. Uzu Claude, Gemini kaj Mistral, kiam vi bezonas pintan rendimenton — senĝene ŝanĝu inter loka kaj nuba.';

  @override
  String get premiumExport => 'Riĉa eksporto kaj kunhavigo';

  @override
  String get premiumExportTagline => 'Obsidian, Notes, Notion kaj pli';

  @override
  String get premiumExportDescription =>
      'Eksportu konversaciojn kiel bele formatitan Markdown, PDF aŭ platan tekston. Kunhavigu rekte al Obsidian, Apple Notes, Notion aŭ iu ajn apo. Perfekte por konservi esplorojn kaj ekkomprenojn.';

  @override
  String get premiumCompactContext => 'Densigi kuntekston';

  @override
  String get premiumCompactContextTagline =>
      'Daŭrigu la babilon, kiam la fenestro estas plena';

  @override
  String get premiumCompactContextDescription =>
      'Forŝovu pli malnovajn mesaĝojn, eltondu la mezon aŭ densigu longan babilon en resumon per la sama ŝargita modelo, por ke plena kunteksta fenestro ne haltigu la konversacion.';

  @override
  String get premiumParamPresets => 'Parametraj antaŭagordoj';

  @override
  String get premiumParamPresetsTagline =>
      'Generaj agordoj laŭ modelo kaj rolulo';

  @override
  String get premiumParamPresetsDescription =>
      'Konservu agordojn de specimenado kaj ŝargado por ĉiu modelo, kaj nedevigajn proprajn parametrojn por rolulo. La senpaga versio restas ĉe la ĝeneralaj defaŭltoj liverataj kun la apo.';

  @override
  String get paramPresetSetFor => 'Agordi parametrojn por';

  @override
  String get paramPresetGlobalTab => 'Ĝenerala';

  @override
  String get paramPresetScopeHelpTitle => 'Kiel parametroj validas';

  @override
  String get paramPresetScopeHelpIntro =>
      'La plej specifa ŝaltita tavolo venkas. Anstataŭigoj je la nivelo de babilo (se vi agordis ilin en konversacio) tamen restas super ĉio.';

  @override
  String get paramPresetScopeHelpGlobal =>
      'Defaŭltoj por ĉiu modelo, kiu ne havas propran antaŭagordon. Tion la apo liveras.';

  @override
  String get paramPresetScopeHelpModel =>
      'Ŝanĝo de regiloj en la langeto de la elektita modelo konservas antaŭagordon nur por tiu modelo. «Uzi ĝeneralajn parametrojn» forigas ĝin, por ke la modelo denove sekvu la ĝeneralajn.';

  @override
  String get paramPresetScopeHelpPersonaTitle => 'Rolulo';

  @override
  String get paramPresetScopeHelpPersona =>
      'Se rolulo havas preferatan modelon, ŝaltu «Uzi proprajn parametrojn» por anstataŭigi la antaŭagordon de tiu modelo (aŭ la ĝeneralan), dum la rolulo estas aktiva.';

  @override
  String get paramPresetSelectedModelTab => 'Elektita modelo';

  @override
  String get paramPresetNoModel =>
      'Elektu modelon por konservi antaŭagordon por ĝi.';

  @override
  String get paramPresetUsingGlobal =>
      'Ĉi tiu modelo uzas la ĝeneralajn parametrojn.';

  @override
  String get paramPresetUsingCustom =>
      'Ĉi tiu modelo havas propran antaŭagordon.';

  @override
  String get paramPresetUseGlobal => 'Uzi ĝeneralajn parametrojn';

  @override
  String get paramPresetUseGlobalSubtitle =>
      'Forigi la antaŭagordon de ĉi tiu modelo kaj reveni al la ĝenerala.';

  @override
  String get paramPresetModelLocked =>
      'Modelaj antaŭagordoj estas Pro. La ĝeneralaj parametroj plu validas por ĉiu modelo.';

  @override
  String get personaUseCustomParams => 'Uzi proprajn parametrojn';

  @override
  String get personaUseCustomParamsSubtitle =>
      'Anstataŭigi la parametrojn de ĉi tiu modelo, dum la rolulo estas aktiva';

  @override
  String get personaAdjustParams => 'Alĝustigi parametrojn';

  @override
  String get personaAdjustParamsSubtitle =>
      'Temperaturo, kunteksto kaj aliaj generaj agordoj';

  @override
  String get premiumOnDeviceLlm => 'Sur la aparato Pro';

  @override
  String get premiumOnDeviceLlmTagline =>
      'Pli grandaj katalogaj modeloj kaj HF-importoj';

  @override
  String get premiumOnDeviceLlmDescription =>
      'Babilo sur la aparato estas senpaga kun elektitaj komencaj modeloj. Pro malŝlosas katalogajn elŝutojn super 3B parametroj kaj importadon de viaj propraj GGUF- aŭ MLX-modeloj el Hugging Face — foliumu, elektu kvantigon kaj rulu tute senrete.';

  @override
  String get premiumHfBrowse => 'Importo el Hugging Face';

  @override
  String get premiumHfBrowseTagline => 'Alportu iun ajn GGUF-modelon';

  @override
  String get premiumHfBrowseDescription =>
      'Serĉu en Hugging Face, elŝutu GGUF-modelojn al via aparato aŭ LM Studio-servilo kaj rulu ilin en LM Mini. Filtru laŭ kongrueco, sekvu fonajn elŝutojn kaj iru preter la senpaga katalogo — neniu API-ŝlosilo necesas.';

  @override
  String get onDeviceProviderLabel => 'Sur la aparato';

  @override
  String get onDeviceManageModels => 'Administri modelojn sur la aparato';

  @override
  String get onDeviceGeneratingHint => 'Generado sur la aparato…';

  @override
  String get onDeviceEngineUnavailable =>
      'Motoro sur la aparato ne disponeblas';

  @override
  String get onDeviceOpenBrowser => 'Malfermi modelojn sur la aparato';

  @override
  String get onDeviceManagedHere =>
      'Modeloj sur la aparato estas administrataj en aparta foliumilo, kie vi povas elŝuti, forigi kaj aktivigi ilin.';

  @override
  String get onDeviceRemoteImageOnly =>
      'AI sur la aparato estas elektita — fora aliro servas nur por bildgenerado kaj Kokoro-voĉo (se agordita). La babilo restas en ĉi tiu aparato.';

  @override
  String get onDeviceProOnly => 'Nur Pro';

  @override
  String get onDeviceInstalled => 'Instalita';

  @override
  String get onDeviceUseModel => 'Uzi';

  @override
  String get onDeviceRemoveModel => 'Forigi';

  @override
  String get onDeviceDownloadAnyway => 'Tamen elŝuti';

  @override
  String onDeviceNowUsing(String name) {
    return 'Nun uzata: $name sur la aparato';
  }

  @override
  String get onDeviceEngineFllamaLabel => 'fllama (GGUF)';

  @override
  String onDeviceEngineSwitched(String engine) {
    return 'Ŝanĝita al $engine. La antaŭa modelo estis malŝargita.';
  }

  @override
  String onDeviceEngineSwitchedCleared(String engine) {
    return 'Ŝanĝita al $engine. Via antaŭa modelo ne kongruas kun ĉi tiu motoro kaj estis malelektita — elektu alian en Modeloj sur la aparato.';
  }

  @override
  String get onDeviceImportedLabel => 'Importita';

  @override
  String get onDeviceFreeLabel => 'Senpaga';

  @override
  String get onDeviceProLabel => 'Pro';

  @override
  String get onDeviceMayCrashLabel => 'Povas kolapsi';

  @override
  String get onDeviceModelMayCrashTitle => 'Ĉi tiu modelo povas kolapsi';

  @override
  String onDeviceModelMayCrashMessage(
      String name, String runtimeGb, String deviceRamGb) {
    return '$name bezonas proksimume $runtimeGb GB da memoro dum rulado. Via aparato havas ĉirkaŭ $deviceRamGb GB disponeblaj por apoj. Ŝargi ĝin malgraŭe povas frostigi aŭ kolapsigi la apon.';
  }

  @override
  String get onDeviceContinueLoading => 'Daŭrigi la ŝargadon';

  @override
  String get yearly => 'Jare';

  @override
  String get monthly => 'Monate';

  @override
  String get lifetime => 'Dumvive';

  @override
  String get subscriptionLifetimeBadge => 'Pagu unufoje';

  @override
  String get subscriptionLifetimeDisclaimer =>
      'Unufoja aĉeto. Pro-funkcioj en via konto, dum LM Mini estas ofertata kaj prizorgata. Ne inkluzivas kotizojn de eksteraj API-oj kaj eble ne inkluzivas aparte gastigatajn servojn — vidu la Kondiĉojn.';

  @override
  String subscriptionLifetimeUpgradeDisclaimer(String store) {
    return 'Dumviva estas aparta unufoja aĉeto. Via nuna abono ne estos aŭtomate nuligita, kaj ni ne povas repagi pasintajn abonkotizojn. Post la aĉeto nuligu vian abonon en $store.';
  }

  @override
  String get subscriptionUpgradeToLifetime => 'Altgradigi al Dumviva';

  @override
  String subscriptionUpgradeToLifetimeSubtitle(String price) {
    return 'Pagu unufoje — $price';
  }

  @override
  String get duplicateSubscriptionDialogTitle => 'Nuligu vian abonon';

  @override
  String duplicateSubscriptionDialogBody(String store) {
    return 'Vi havas Dumvivan Pro kaj aktivan abonon. Dumviva ne aŭtomate anstataŭas vian abonon, kaj ni ne povas repagi abonkotizojn. Bonvolu nuligi vian abonon en $store por eviti pliajn fakturojn.';
  }

  @override
  String duplicateSubscriptionDialogManage(String store) {
    return 'Malfermi $store';
  }

  @override
  String get duplicateSubscriptionDialogDismiss => 'Komprenite';

  @override
  String get duplicateSubscriptionNoManageUrl =>
      'Malfermu la abonagordojn de via aparato por nuligi.';

  @override
  String supportLifetime(String price) {
    return 'Malŝlosi por ĉiam — $price';
  }

  @override
  String get encryptionKey => 'Ĉifroŝlosilo';

  @override
  String get encryptionEnabled => 'Ĉifrado: ŝaltita';

  @override
  String get encryptionDisabled => 'Ĉifrado: malŝaltita';

  @override
  String get encryptionKeyDescription =>
      'Fin-al-fina ĉifroŝlosilo por fora aliro. Devas kongrui kun la ŝlosilo en LM Mini Home en via Mac.';

  @override
  String get editEncryptionKey => 'Redakti ĉifroŝlosilon';

  @override
  String get enterEncryptionKey => 'Enigu ĉifroŝlosilon';

  @override
  String get encryptionKeyUpdated => 'Ĉifroŝlosilo ĝisdatigita';

  @override
  String get thankYouSupport => 'Dankon pro via subteno!';

  @override
  String get helpingKeepAlive => 'Vi helpas teni LM Mini viva';

  @override
  String get linkSignInMethod =>
      'Ligu ensalutmetodon por konservi vian abonon, se vi ŝanĝos aparaton.';

  @override
  String get paywallLinkAccountBody =>
      'Vi uzas anoniman konton. Ligu Apple aŭ Google antaŭ ol aĉeti, por ke Pro sinkroniĝu inter aparatoj kaj travivu reinstalon.';

  @override
  String get continueAnonymously => 'Daŭrigi anonime';

  @override
  String signedInViaMethod(String method) {
    return 'Ensalutinta per $method';
  }

  @override
  String get yourSubscriptionSecured => 'Via abono estas sekurigita';

  @override
  String subscriptionManagedThrough(String store) {
    return 'Abono administrata per $store.';
  }

  @override
  String get subscriptionsComingSoon => 'Abonoj venos baldaŭ';

  @override
  String get premiumPreview =>
      'Premium-funkcioj estas finpretigataj.\nVi povas ŝalti la programistan reĝimon sube por antaŭrigardi ilin.';

  @override
  String get enableDeveloperPremium => 'Ŝalti programistan Premium';

  @override
  String get disableDeveloperPremium => 'Malŝalti programistan Premium';

  @override
  String get premiumEnabled => 'Premium ŝaltita (programista anstataŭigo)';

  @override
  String get premiumDisabled => 'Premium malŝaltita';

  @override
  String get welcomeToLmMiniPro => 'Bonvenon al LM Mini Pro!';

  @override
  String get connectedRemotely => 'Konektita fore';

  @override
  String get pairedNotActive => 'Parigita — ne aktiva';

  @override
  String get accessLmStudioAnywhere => 'Aliru LM Studio de ie ajn';

  @override
  String get appStore => 'App Store';

  @override
  String get googlePlayStore => 'Google Play Store';

  @override
  String get starterAttach => 'Alkroĉi';

  @override
  String get starterImages => 'Bildoj';

  @override
  String get starterMode => 'Reĝimo';

  @override
  String get newGroupChat => 'Nova grupa babilo';

  @override
  String get groupChat => 'Grupa babilo';

  @override
  String get groupChatMultipleModels => 'Babilu kun pluraj modeloj';

  @override
  String get groupChatParticipants => 'Partoprenantoj';

  @override
  String get groupChatTurnMode => 'Vica reĝimo';

  @override
  String get groupChatRoundRobin => 'Laŭvice';

  @override
  String get groupChatManual => 'Permane';

  @override
  String get groupChatParallelStreaming => 'Paralela elsendfluo';

  @override
  String get groupChatAutoLoadUnload => 'Aŭtomata ŝargo/malŝargo';

  @override
  String get groupChatStreamAllSimultaneously =>
      'Fluigi ĉiujn partoprenantojn samtempe';

  @override
  String get groupChatAutoLoadModels => 'Aŭtomate ŝargi modelojn laŭbezone';

  @override
  String get groupChatAsk => 'Demandi:';

  @override
  String get groupChatTapToReplyNudge => 'Tuŝu tiun, kiu respondu';

  @override
  String get groupChatTrialBannerTitle => 'Grupa babilo — senpage dum 7 tagoj!';

  @override
  String get groupChatTrialBannerBody =>
      'Provu Grupan babilon senpage dum 7 tagoj kun ĝis 2 AI-roluloj. Altgradigu al LM Mini Pro por senlimaj partoprenantoj kaj daŭra aliro.';

  @override
  String groupChatTrialDaysLeft(int days) {
    return '$days tagoj restas en via provperiodo';
  }

  @override
  String get groupChatTrialExpired =>
      'Via 7-taga provperiodo de Grupa babilo finiĝis. Altgradigu al Pro por daŭrigi.';

  @override
  String get groupChatTrialGetPro => 'Akiri Pro';

  @override
  String get groupChatTrialDismiss => 'Komprenite';

  @override
  String get groupChatBetaTitle => 'Grupa babilo';

  @override
  String get groupChatBetaSubtitle => 'Unu konversacio. Pluraj AI-mensoj.';

  @override
  String get groupChatBetaPremiumNote =>
      'Grupa babilo nun estas en beta-fazo kaj disponeblas al ĉiuj kiel senpaga antaŭrigardo';

  @override
  String get groupChatBetaBugReport =>
      'Ĉu vi trovis cimon? Iru al Agordoj → Funkciopetoj kaj subteno por raporti ĝin kaj ricevi prioritatan helpon.';

  @override
  String get groupChatBetaFreeNote =>
      'Vi havas 7 tagojn da senpaga aliro kun ĝis 2 roluloj. Altgradigu al Pro por senlimaj roluloj kaj daŭra aliro.';

  @override
  String get groupChatBetaFeaturePersona =>
      'Ĉiu rolulo funkcias per sia propra modelo';

  @override
  String get groupChatBetaFeatureSystem =>
      'Unika personeco laŭ sistema instrukcio';

  @override
  String get groupChatBetaFeatureConvo => 'Ĉio en unu komuna konversacio';

  @override
  String get groupChatBetaStartFree => 'Komenci senpagan provon';

  @override
  String get groupChatBetaStartPremium => 'Provi Grupan babilon';

  @override
  String get groupChatBetaLearnMore => 'Akiri Pro';

  @override
  String get premiumGroupChat => 'Grupa babilo';

  @override
  String get premiumGroupChatTagline => 'Konversacioj kun pluraj roluloj';

  @override
  String get premiumGroupChatDescription =>
      'Babilu kun pluraj AI-roluloj en unu fadeno — ĉiu kun propra modelo, avataro kaj personeco. Agordu libere; sendi mesaĝojn postulas LM Mini Pro.';

  @override
  String get groupChatProRequiredTitle => 'Grupa babilo postulas Pro';

  @override
  String get groupChatProRequiredBody =>
      'Vi povas agordi Grupan babilon senpage. Altgradigu al LM Mini Pro por komenci la babilon kaj sendi mesaĝojn kun pluraj AI-roluloj.';

  @override
  String get groupChatProRequiredUpgrade => 'Altgradigi al Pro';

  @override
  String get groupChatLockedBanner =>
      'Grupa babilo estas nurlega sen Pro. Altgradigu por sendi novajn mesaĝojn.';

  @override
  String get premiumArena => 'Arena Pro';

  @override
  String get premiumArenaTagline =>
      'Propraj konkursoj, nubaj modeloj kaj historio';

  @override
  String get premiumArenaDescription =>
      'Trovi vian modelon estas senpage. Pro malŝlosas konkursojn kun propraj instrukcioj, nubajn modelojn en Arena kaj privatan konkurshistorion kun diagramoj.';

  @override
  String get startLabel => 'Komenci';

  @override
  String groupChatInviteUpTo(int count) {
    return 'Invitu ĝis $count AI-modelojn por babili kune. Ĉiu povas havi propran rolulon, avataron kaj sisteman instrukcion.';
  }

  @override
  String get groupChatPremiumParticipantsNote =>
      'Premium permesas ĝis 5 partoprenantojn en ĉiu grupa babilo.';

  @override
  String get groupChatUserNameHint => 'Kiel la AI-oj alparolos vin (ekz. Alex)';

  @override
  String get groupChatScenarioLabel => 'Scenaro / pri vi (nedeviga)';

  @override
  String get groupChatScenarioHint =>
      'ekz. «Ni estas kolegoj en teĥnologia noventrepreno. Mi estas produktestro, kiu petas konsilon de la teamo.»';

  @override
  String get groupChatTurnModeRoundRobinDescription =>
      'Laŭvice — ĉiuj modeloj respondas laŭ ordo';

  @override
  String get groupChatTurnModeManualDescription =>
      'Permane — tajpu @Nomo por elekti, kiu respondu';

  @override
  String get groupChatReplyToUserOnlyLabel => 'Respondi nur al vi';

  @override
  String get groupChatReplyToUserOnlySubtitle =>
      'Ĉiu AI ignoras la aliajn AI-ojn — plej bone por pli malgrandaj modeloj';

  @override
  String get groupChatWhosInChat => 'Kiu estas en la babilo?';

  @override
  String get groupChatTapToInvite => 'Tuŝu personojn sube por inviti ilin';

  @override
  String get groupChatAddPeople => 'Aldoni personojn';

  @override
  String get groupChatInTheRoom => 'En la ĉambro';

  @override
  String get groupChatNeedTwo => 'Aldonu almenaŭ 2 por komenci';

  @override
  String get groupChatTakeTurnsTitle => 'Laŭvice';

  @override
  String get groupChatTakeTurnsSubtitle =>
      'Ĉiuj respondas laŭ ordo, unu post alia';

  @override
  String get groupChatTalkMentionedTitle => 'Paroli, kiam menciita';

  @override
  String get groupChatTalkMentionedSubtitle =>
      'Se unu AI nomas alian, tiu persono povas aliĝi';

  @override
  String get groupChatIChooseTitle => 'Mi elektas, kiu parolas';

  @override
  String get groupChatIChooseSubtitle =>
      'Nur la persono, kiun vi @mencias, respondas';

  @override
  String get groupChatHowTheyTalk => 'Kiel ili parolas';

  @override
  String get groupChatAboutYou => 'Pri vi';

  @override
  String get groupChatSceneLabel => 'Sceno (nedeviga)';

  @override
  String get groupChatSceneHint =>
      'ekz. Ni estas kunlaborantoj, kiuj cerbumas pri produkta ideo';

  @override
  String get groupChatAutoLoadTitle => 'Ŝpari memoron ĉe lokaj modeloj';

  @override
  String get groupChatAutoLoadSubtitle =>
      'Malŝargi unu modelon antaŭ ol ŝargi la sekvan — utile, kiam personoj uzas malsamajn modelojn de LM Studio, Ollama aŭ sur la aparato';

  @override
  String get groupChatMoreOptions => 'Pliaj opcioj';

  @override
  String get groupChatHelpTooltip => 'Kiel funkcias Grupa babilo';

  @override
  String get groupChatHelpTitle => 'Kiel funkcias Grupa babilo';

  @override
  String get groupChatHelpIntro =>
      'Invitu almenaŭ du AI-personojn en unu konversacion. Ĉiu povas uzi malsaman modelon kaj personecon.';

  @override
  String get groupChatHelpTakeTurns =>
      'Laŭvice: ĉiu AI respondas vian mesaĝon laŭ ordo.';

  @override
  String get groupChatHelpMentioned =>
      'Paroli, kiam menciita: post ies respondo alia AI povas daŭrigi, se ĝi estis nomita.';

  @override
  String get groupChatHelpManual =>
      'Mi elektas, kiu parolas: uzu @Nomo, por ke nur tiu persono respondu.';

  @override
  String get groupChatHelpMemory =>
      'Ŝpari memoron: ĉe lokaj modeloj malŝargu la antaŭan modelon antaŭ ol ŝargi la sekvan, por ke telefonoj kaj komputiloj kun malpli da RAM tamen povu ruli grupon.';

  @override
  String get groupChatHelpProvider =>
      'Tuŝu personon en la ĉambro por iam ajn ŝanĝi ĝiajn provizanton kaj modelon.';

  @override
  String get groupChatStartProGate => 'Pro necesas por komenci';

  @override
  String get groupChatFixBeforeStart =>
      'Korektu la emfazitajn personojn antaŭ ol komenci.';

  @override
  String get groupChatEditPerson => 'Redakti personon';

  @override
  String get groupChatProviderAndModel => 'Provizanto kaj modelo';

  @override
  String get groupChatChooseProviderModel => 'Elekti provizanton kaj modelon';

  @override
  String get groupChatParallelEasy => 'Respondi samtempe';

  @override
  String get groupChatParallelEasySubtitle =>
      'Kiam pli ol unu AI devas respondi, fluigi ilin kune';

  @override
  String get noModelsAvailableConnectLmStudio =>
      'Neniu modelo disponeblas. Unue konektu al LM Studio.';

  @override
  String get addModelLabel => 'Aldoni modelon';

  @override
  String modelNumber(int number) {
    return 'Modelo $number';
  }

  @override
  String groupChatParticipantInfo(String name, String model) {
    return '$name\nModelo: $model';
  }

  @override
  String get customPromptSet => 'Propra instrukcio agordita';

  @override
  String get removeLabel => 'Forigi';

  @override
  String get displayNameLabel => 'Montrata nomo';

  @override
  String get displayNameHint => 'ekz. Profesoro, Programisto, Artisto';

  @override
  String get customRequestHeaders => 'Propraj petkapoj';

  @override
  String get customRequestHeadersSubtitle =>
      'Nedevigaj kapoj aldonataj al ĉiu peto al LM Studio';

  @override
  String get customRequestHeadersHelp =>
      'Uzu ĉi tion por inversaj prokuriloj aŭ aŭtentigaj kluzoj, kiuj postulas kromajn kapojn (ekz. servoĵetonojn de Cloudflare Access, internan ĵetonon sub propra kapnomo ktp.). La kapoj estas sendataj kun ĉiu peto al via LM Studio-servilo.';

  @override
  String get cloudflareAccessSection => 'Cloudflare Access (servoĵetono)';

  @override
  String get cloudflareAccessHelp =>
      'Se via LM Studio estas malantaŭ regularo de Cloudflare Access, algluu ĉi tie la Client ID kaj Secret de la servoĵetono. Ili estas sendataj kiel CF-Access-Client-Id kaj CF-Access-Client-Secret kun ĉiu peto, por ke la apo povu aŭtentiĝi sen interaga SSO-ensaluto en retumilo.';

  @override
  String get cfAccessClientIdLabel => 'CF-Access-Client-Id';

  @override
  String get cfAccessClientSecretLabel => 'CF-Access-Client-Secret';

  @override
  String get addHeader => 'Aldoni kapon';

  @override
  String get removeHeader => 'Forigi kapon';

  @override
  String get headerNameLabel => 'Nomo de la kapo';

  @override
  String get headerValueLabel => 'Valoro de la kapo';

  @override
  String headersConfigured(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapoj agorditaj',
      one: '1 kapo agordita',
    );
    return '$_temp0';
  }

  @override
  String get noCustomHeaders => 'Neniuj propraj kapoj';

  @override
  String get comfyUiUseNegativePromptTitle => 'Uzi negativan instrukcion';

  @override
  String get comfyUiUseNegativePromptSubtitle =>
      'Defaŭlte malŝaltita por ComfyUI. Kiam malŝaltita, neniu negativa instrukcio estas sendata al la laborfluo.';

  @override
  String get documentationTitle => 'Dokumentaro';

  @override
  String get documentationSubtitle =>
      'Agordaj gvidiloj por Grupa babilo, ComfyUI, klavara konduto kaj pli';

  @override
  String get changelogTitle => 'Ŝanĝoprotokolo';

  @override
  String get changelogSubtitle => 'Versia historio kaj ĝisdatigoj';

  @override
  String get enableCustomHeaders => 'Ŝalti proprajn kapojn';

  @override
  String get enableCustomHeadersSubtitle =>
      'Aldoni kromajn HTTP-kapojn al ĉiu peto al LM Studio';

  @override
  String deleteMemoriesCount(int count) {
    return 'Ĉu forigi $count memoraĵojn?';
  }

  @override
  String get deleteMemoriesConfirm =>
      'Ĉi tiuj memoraĵoj estos forigitaj por ĉiam.';

  @override
  String get moveToCategory => 'Movi al kategorio';

  @override
  String nSelected(int count) {
    return '$count elektitaj';
  }

  @override
  String movedToCategory(String category) {
    return 'Movita al $category';
  }

  @override
  String get moveCategoryTooltip => 'Movi kategorion';

  @override
  String get memoryScreenSubtitle =>
      'Faktoj pri vi, kiujn la AI memoras tra babiloj.';

  @override
  String get rememberMe => 'Memori min';

  @override
  String get rememberMeSubtitle =>
      'Uzi konservitajn notojn en estontaj konversacioj';

  @override
  String get memoryPerPersona => 'Teni privatajn notojn apartaj';

  @override
  String get memoryPerPersonaSubtitle =>
      'Notoj markitaj kiel privataj restas ĉe sia rolulo. Rolnotoj ĉiam estas tenataj apartaj.';

  @override
  String get memoryOnDeviceExtraction => 'Lerni memoraĵojn sur la aparato';

  @override
  String get memoryOnDeviceExtractionSubtitle =>
      'Lasi ankaŭ la lokan modelon eltiri faktojn. Uzas pli da baterio.';

  @override
  String get memoryScopeGlobal => 'Ĉiuj';

  @override
  String get memoryScopeGlobalSubtitle => 'Disponebla en ĉiu babilo';

  @override
  String get memoryScopePrivate => 'Privata por rolulo';

  @override
  String get memoryScopePrivateSubtitle =>
      'Faktoj pri vi, kiujn vidas nur ĉi tiu rolulo. Ĝi ne vidos viajn komunajn memoraĵojn';

  @override
  String get memoryScopeLore => 'Rolnotoj';

  @override
  String get memoryScopeLoreSubtitle =>
      'Rolludaj detaloj por ĉi tiu rolulo, neniam traktataj kiel faktoj pri vi. Ĝi ne vidos viajn komunajn memoraĵojn';

  @override
  String get memoryVisibility => 'Videbleco';

  @override
  String get memoryChangeVisibility => 'Ŝanĝi videblecon';

  @override
  String get memoryScopeFilterAll => 'Ĉiuj';

  @override
  String get memoryOrphaned => 'Orfigitaj';

  @override
  String get memoryOrphanedHint =>
      'Ĉi tiuj notoj apartenas al rolulo, kiu ne plu ekzistas, do neniu babilo povas vidi ilin. Riparu ilin por revenigi ilin.';

  @override
  String get memoryMakeGlobal => 'Disponebligi al ĉiuj';

  @override
  String get memorySearchHint => 'Serĉi notojn';

  @override
  String memoryNoSearchResults(String query) {
    return 'Neniu noto kongruas kun «$query»';
  }

  @override
  String get memoryPickPersona => 'Elektu rolulon';

  @override
  String memoryMovedToScope(String scope) {
    return 'Movita al $scope';
  }

  @override
  String memoryCountForPersona(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count memoraĵoj',
      one: '1 memoraĵo',
      zero: 'Neniu memoraĵo',
    );
    return '$_temp0';
  }

  @override
  String get personaMemoryWriteScope => 'Konservi novajn memoraĵojn kiel';

  @override
  String get personaMemoryWriteScopeSubtitle =>
      'Kien estas ordigataj faktoj lernitaj en la babiloj de ĉi tiu rolulo';

  @override
  String get memoryBrowseSection => 'Foliumi';

  @override
  String get memoryMultiSelectTip =>
      'Konsileto: longe premu noton por elekti plurajn.';

  @override
  String get memoryEmptyFilteredHint =>
      'Aldonu noton aŭ elektu alian kategorion.';

  @override
  String get memoryEmptyHint =>
      'Konservu kelkajn aferojn pri vi — nomon, preferojn, projektojn — por ke babiloj sentiĝu personaj.';

  @override
  String get memoryShareWith => 'Kunhavigi kun';

  @override
  String get memoryEveryone => 'Ĉiuj';

  @override
  String get memoryEveryoneSubtitle => 'Disponebla en ĉiu babilo';

  @override
  String get memoryNoPersonasHint =>
      'Ankoraŭ neniu rolulo. Kreu unu en Agordoj → Roluloj.';

  @override
  String get memoryNewNote => 'Nova noto';

  @override
  String get memoryNoteHint =>
      'ekz. Mi preferas mallongajn respondojn kaj loĝas en Berlino';

  @override
  String get memoryEditNote => 'Redakti noton';

  @override
  String monthsAgo(int count) {
    return 'antaŭ $count mon';
  }

  @override
  String get moreTooltip => 'Pli';

  @override
  String get closeSearch => 'Fermi serĉon';

  @override
  String get moveTooltip => 'Movi';

  @override
  String get chatsTab => 'Babiloj';

  @override
  String get groupsTab => 'Grupoj';

  @override
  String get foldersTooltip => 'Dosierujoj';

  @override
  String get newFolder => 'Nova dosierujo';

  @override
  String get tapToReturnToCall => 'Tuŝu por reveni al la voko';

  @override
  String get selectConversation => 'Elektu konversacion';

  @override
  String get selectConversationHint =>
      'Elektu unu el la listo aŭ komencu novan babilon.';

  @override
  String get noGroupChatsYet => 'Ankoraŭ neniu grupa babilo';

  @override
  String get noGroupChatsSubtitle =>
      'Komencu konversacion kun pluraj roluloj por babili kun pluraj AI-oj kune.';

  @override
  String get newPersonaShort => 'Nova';

  @override
  String get downloadOnDeviceModelTitle => 'Elŝuti modelon sur la aparaton';

  @override
  String get downloadOnDeviceModelBody =>
      'Elŝutu modelon por babili sen komputilo, aŭ konektu LM Studio / Ollama.';

  @override
  String get browseModels => 'Foliumi modelojn';

  @override
  String get waitingForMac => 'Atendante Mac';

  @override
  String get waitingForMacBody =>
      'Konektu vian iPhone al via Mac per USB-kablo, poste malfermu LM Mini en Mac kaj ŝaltu «Kunhavigi kun telefono» (USB-ponto).';

  @override
  String get arenaMode => 'Arena-reĝimo';

  @override
  String get voiceWhisperSizeInfoTitle => 'Pli grandaj modeloj aŭdas pli bone';

  @override
  String get voiceWhisperSizeInfoBody =>
      'Pli grandaj aŭskultmodeloj kutime estas pli precizaj, precipe ĉe akĉentoj kaj fona bruo. Ili ankaŭ uzas pli da konservejo kaj eble ŝargiĝas iom pli malrapide.';

  @override
  String get voiceRemoveListeningModelTitle => 'Ĉu forigi la aŭskultmodelon?';

  @override
  String get voiceRemoveListeningModelBody =>
      'Tio liberigas konservejon. Voĉvoko kaj la mikrofono denove bezonos la modelon, antaŭ ol senreta aŭskultado funkcios.';

  @override
  String get voiceTtsOnDeviceNeural => 'Elŝutita voĉo';

  @override
  String get voiceTtsPcVoice => 'Komputila voĉo';

  @override
  String get voiceTtsSystemVoice => 'Sistema voĉo';

  @override
  String get voiceTtsOnDeviceHint =>
      'Naturaj voĉoj, kiujn vi elŝutas. Funkcias sen interreto.';

  @override
  String get voiceTtsPcHint =>
      'Uzi voĉmodelon en via komputilo per «Kunhavigi kun telefono»';

  @override
  String get voiceTtsSystemHint => 'La voĉoj de via telefono — tuj pretaj';

  @override
  String get voiceSttOnDevice => 'Sur ĉi tiu aparato';

  @override
  String get voiceSttWhisperHint => 'Senreta modelo — kutime pli preciza';

  @override
  String get voiceSttSystemHint => 'Enkonstruita rekono — rapida kaj simpla';

  @override
  String get voiceSttSystemUnavailableOnMac => 'Elŝuto necesas';

  @override
  String get voiceSttMacosRequiresWhisper =>
      'Versioj el App Store uzas Whisper sur la aparato por aŭskultado. Elŝutu modelon por ŝalti ĝin.';

  @override
  String get voiceSttMacosSystemOptionSubtitle =>
      'Elŝutu Whisper por ŝalti aŭskultadon';

  @override
  String get voiceSttMacosDownloadWhisper =>
      'Elŝutu Whisper por ŝalti aŭskultadon';

  @override
  String get voiceSettingsIntro =>
      'Kiel respondoj estas parolataj, kaj kiel via voĉo estas komprenata.';

  @override
  String get voiceSectionReady => 'Preta';

  @override
  String get voiceSectionSpeaking => 'Parolado';

  @override
  String get voiceSectionListening => 'Aŭskultado';

  @override
  String get voiceSectionConversation => 'Konversacio';

  @override
  String get voiceStatusSpeaking => 'Parolas';

  @override
  String get voiceStatusListening => 'Aŭskultas';

  @override
  String get voiceHowISpeak => 'Kiel mi parolas';

  @override
  String get voiceImportPack => 'Importi voĉpakon';

  @override
  String get voiceImportPackSubtitle => 'Algluu GitHub-URL al voĉpako';

  @override
  String get voiceHowIHearYou => 'Kiel mi aŭdas vin';

  @override
  String get voiceHowIHearYouSubtitle =>
      'Elektu, kiel via parolo estas igata teksto.';

  @override
  String get voiceListeningModel => 'Aŭskultmodelo';

  @override
  String get voiceAboutModelSizes => 'Pri modelgrandoj';

  @override
  String get voicePauseBeforeSend => 'Paŭzo antaŭ sendo';

  @override
  String get voicePauseBeforeSendSubtitle =>
      'Kiom longe atendi, post kiam vi ĉesas paroli';

  @override
  String get voiceListeningLimit => 'Aŭskultlimo';

  @override
  String get voiceListeningLimitSubtitle =>
      'Plej longa daŭro, antaŭ ol la mikrofono restartas';

  @override
  String get voiceQuickTip => 'Rapida konsileto';

  @override
  String get voiceQuickTipBody =>
      'Por pli natura voĉo elŝutu lingvon sub Voĉpakoj. La sistema voĉo funkcias tuj.';

  @override
  String get voiceTestSampleHint =>
      'Aŭdu mallongan specimenon kun viaj nunaj agordoj';

  @override
  String get voiceTestNoPackReady =>
      'Elŝutu lingvon sub Voĉpakoj, poste provu «Testi voĉon».';

  @override
  String get voiceChooseListeningModel => 'Tuŝu por elekti aŭskultmodelon';

  @override
  String get voiceModelReady => 'Preta';

  @override
  String get voiceNeedsDownload => 'Elŝuto necesas';

  @override
  String get voiceDownloaded => 'Elŝutita';

  @override
  String get voiceDownloadFailed => 'Elŝuto malsukcesis';

  @override
  String get voiceFinishingSetup => 'Finante la agordon…';

  @override
  String get voiceDownloadingListeningModel => 'Elŝutante aŭskultmodelon…';

  @override
  String get voiceDownloadingVoice => 'Elŝutante voĉon…';

  @override
  String get voiceStartingDownload => 'Komencante elŝuton…';

  @override
  String get voiceReady => 'Voĉo preta';

  @override
  String get voiceWarmingUp => 'Varmiĝante…';

  @override
  String get voiceReadyToSpeak => 'Preta por paroli';

  @override
  String get voiceDownloadOnDevice => 'Elŝuti voĉon sur la aparaton';

  @override
  String get voiceDownloadFailedRetry =>
      'Elŝuto malsukcesis — tuŝu por reprovi';

  @override
  String get voiceSpokenReplyLanguage => 'Lingvo de parolataj respondoj';

  @override
  String get voiceSpokenReplyLanguageSubtitle =>
      'Lingvo uzata, kiam la asistanto voĉlegas mesaĝojn.';

  @override
  String get voiceRecognitionLanguage => 'Lingvo de rekono';

  @override
  String get voiceRecognitionLanguageSubtitle =>
      'Uzata por la teksta mikrofono kaj Voĉvoko — povas malsami de la parolataj respondoj.';

  @override
  String get voiceEngineTitle => 'Parolvoĉo';

  @override
  String get voiceEngineSubtitle => 'Elektu, de kie venas la parolata voĉo.';

  @override
  String get voiceChooseAVoice => 'Elektu voĉon';

  @override
  String get voiceChooseAVoiceSubtitle =>
      'Facile aŭskulteblaj nomoj por parolo sur la aparato.';

  @override
  String get voiceUseSystemDefault => 'Uzi la defaŭltan sisteman voĉon';

  @override
  String get welcomeWizardTitleGetStarted => 'Ekuzi';

  @override
  String get welcomeWizardTitleYourSetup => 'Via agordo';

  @override
  String get welcomeWizardTitleLookAndFeel => 'Aspekto';

  @override
  String get welcomeWizardTitleAlmostDone => 'Preskaŭ finite';

  @override
  String get welcomeWizardTitleSetup => 'Agordo';

  @override
  String get welcomeWizardLmStudioSubtitle =>
      'Rulu modelojn en via Mac aŭ komputilo';

  @override
  String get welcomeWizardOllamaSubtitle => 'Populara loka servilo';

  @override
  String get welcomeWizardOmlxSubtitle =>
      'Labortabla servilo por Apple Silicon';

  @override
  String get welcomeWizardJanSubtitle => 'Lokaj modeloj el la apo JAN AI';

  @override
  String get welcomeWizardUnslothSubtitle => 'Unsloth Desktop en via komputilo';

  @override
  String get welcomeWizardThemeSubtitle =>
      'Elektu aspekton, kiu plaĉas al vi. Vi povas ŝanĝi ĝin iam ajn.';

  @override
  String get welcomeWizardModelReady => 'Preta';

  @override
  String get welcomeWizardConnected => 'Konektita';

  @override
  String get welcomeWizardServerFound => 'Servilo trovita';

  @override
  String get welcomeWizardRequiresApiKey => 'Postulas API-ŝlosilon';

  @override
  String welcomeWizardModelsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modeloj trovitaj',
      one: '1 modelo trovita',
    );
    return '$_temp0';
  }

  @override
  String get welcomeWizardLocalNetworkTitle => 'Permesi retaliron';

  @override
  String get welcomeWizardLocalNetworkBody =>
      'Vi estos petata permesi aliron al la loka reto. Bonvolu permesi ĝin, por ke LM Mini povu trovi LM Mini Home, LM Studio aŭ Ollama funkciantan en via komputilo.';

  @override
  String get welcomeWizardLocalNetworkAllow => 'Permesi';

  @override
  String get welcomeWizardDownloadKeepsGoing =>
      'Vi povas forlasi ĉi tiun ekranon — la elŝuto daŭras, eĉ se vi forlasas la apon.';

  @override
  String get welcomeWizardDownloadFailed =>
      'Elŝuto malsukcesis. Tuŝu por reprovi.';

  @override
  String get welcomeWizardAiDownloadingTitle => 'La AI estas elŝutata';

  @override
  String get welcomeWizardAiDownloadingBody =>
      'Vi povos babili, tuj kiam la perfekta AI por via telefono estos preta. Tio estas unufoja elŝuto.';

  @override
  String get onDeviceModels => 'Modeloj sur la aparato';

  @override
  String get transcription => 'Transskribo';

  @override
  String get widgetSettings => 'Agordoj de fenestraĵoj';

  @override
  String get widgetSettingsSubtitle => 'Agordi fenestraĵojn de la hejmekrano';

  @override
  String get setUpShortcuts => 'Agordi Shortcuts';

  @override
  String get shareArenaSpeedResults => 'Kunhavigi rapidrezultojn de Arena';

  @override
  String get browseOnDeviceModels => 'Foliumi modelojn sur la aparato';

  @override
  String get homeDownloadModel => 'Elŝuti modelon';

  @override
  String get usbMode => 'USB-reĝimo';

  @override
  String get usbModeHowItWorks => 'Kiel funkcias la USB-reĝimo';

  @override
  String get switchToUsbTitle => 'Ĉu ŝanĝi de Fora al USB?';

  @override
  String get switchLabel => 'Ŝanĝi';

  @override
  String usbModeStartFailed(String error) {
    return 'Ne eblis startigi la USB-reĝimon: $error';
  }

  @override
  String get usbModeHowToUse => 'Kiel uzi:';

  @override
  String get openLmminiCom => 'Malfermi lmmini.com';

  @override
  String get tapToUseServer => 'Tuŝu por uzi ĉi tiun servilon';

  @override
  String get memoryPersonaFallback => 'Rolulo';

  @override
  String get voicePickSystemVoiceSubtitle =>
      'Elektu enkonstruitan voĉon por parolataj respondoj.';

  @override
  String get chooseFromGallery => 'Elekti el galerio';

  @override
  String get galleryLimitsSubtitle => 'Fotoj ĝis 10 MB · Videoj ĝis 200 MB';

  @override
  String get recordVideo => 'Registri videon';

  @override
  String attachmentsCount(int count, int max) {
    return 'Kunsendaĵoj ($count/$max)';
  }

  @override
  String get viewProfile => 'Vidi profilon';

  @override
  String get personaAndModel => 'Rolulo kaj modelo';

  @override
  String get chatOptions => 'Babilaj opcioj';

  @override
  String get chatTab => 'Babilo';

  @override
  String get voiceTab => 'Voĉo';

  @override
  String get craftingPersona => 'Kreante rolulon…';

  @override
  String get randomPersona => 'Surprizu min';

  @override
  String get savePersona => 'Konservi rolulon';

  @override
  String get downloadFinished => 'Elŝuto finita.';

  @override
  String get downloadCancelled => 'Elŝuto nuligita.';

  @override
  String get downloadCancelFailed =>
      'Ne eblis nuligi en LM Studio. Haltigu ĝin en la listo Downloads de LM Studio.';

  @override
  String get newsBriefing => 'Novaĵresumo';

  @override
  String get refreshNow => 'Aktualigi nun';

  @override
  String get noBriefingYet => 'Ankoraŭ neniu resumo';

  @override
  String get newsSetPromptFirst =>
      'Unue agordu instrukcion por la novaĵ-fenestraĵo en Agordoj de fenestraĵoj.';

  @override
  String get newsRefreshed => 'Novaĵoj aktualigitaj.';

  @override
  String newsRefreshFailed(String error) {
    return 'Aktualigo malsukcesis: $error';
  }

  @override
  String get themesTitle => 'Etosoj';

  @override
  String get createLabel => 'Krei';

  @override
  String get browseLabel => 'Foliumi';

  @override
  String get signInToUploadThemes => 'Bonvolu ensaluti por alŝuti etosojn';

  @override
  String get deleteThemeTitle => 'Ĉu forigi la etoson?';

  @override
  String deleteThemeConfirm(String name) {
    return 'Ĉu forigi «$name» el viaj elŝutitaj etosoj?';
  }

  @override
  String get uploadToCommunity => 'Alŝuti al la komunumo';

  @override
  String get installedLabel => 'Instalita';

  @override
  String get getLabel => 'Akiri';

  @override
  String get bestForYou => 'Plej bona por vi';

  @override
  String get loadingLabel => 'Ŝargado';

  @override
  String get loadedLabel => 'Ŝargita';

  @override
  String get notLoadedLabel => 'Ne ŝargita';

  @override
  String get reasoningLabel => 'Rezonado';

  @override
  String get imagesLabel => 'Bildoj';

  @override
  String get detailsTooltip => 'Detaloj';

  @override
  String get transcribeAudio => 'Transskribi sonon';

  @override
  String get transcribeAudioSubtitle =>
      'Alŝutu sonon kaj demandu la AI pri la transskribo';

  @override
  String get trimSection => 'Tondi sekcion';

  @override
  String get includeTimestamps => 'Inkluzivi tempindikojn';

  @override
  String get phrasesLabel => 'Frazoj';

  @override
  String get wordsLabel => 'Vortoj';

  @override
  String get transcriptionLanguage => 'Lingvo de transskribo';

  @override
  String get searchLanguages => 'Serĉi lingvojn…';

  @override
  String get transcribe => 'Transskribi';

  @override
  String get shareTranscript => 'Kunhavigi transskribon';

  @override
  String get transcriptionContextLargeToast =>
      'Ĉi tiuj transskriboj eble estas tro grandaj por la kunteksto de la modelo. Branĉigu de pli frua mesaĝo, se la respondoj iĝas nekompletaj.';

  @override
  String get transcriptionSubtitlesOn => 'Subtekstoj ŝaltitaj';

  @override
  String get transcriptionSubtitlesOff => 'Subtekstoj malŝaltitaj';

  @override
  String get transcriptionFullClip => 'Tuta eltiraĵo';

  @override
  String get transcriptionJobRunning => 'Transskribado…';

  @override
  String get transcriptionJobDone => 'Transskribita';

  @override
  String get transcriptionJobFailed => 'Transskribo malsukcesis';

  @override
  String get branchFromHere => 'Branĉigi de ĉi tie';

  @override
  String get memoryUpdates => 'Ĝisdatigoj de memoraĵoj';

  @override
  String get promptWriteEmail => 'Verki retmesaĝon';

  @override
  String get promptWriteEmailBody =>
      'Helpu min verki klaran, afablan retmesaĝon al ';

  @override
  String get promptGiveIdeas => 'Donu al mi ideojn';

  @override
  String get promptGiveIdeasBody => 'Elpensu kun mi kreivajn ideojn pri ';

  @override
  String get promptExplainSimply => 'Klarigu simple';

  @override
  String get promptExplainSimplyBody => 'Klarigu ĉi tion per simplaj vortoj: ';

  @override
  String get promptFixWriting => 'Plibonigu mian tekston';

  @override
  String get promptFixWritingBody =>
      'Plibonigu la klarecon kaj tonon de ĉi tiu teksto:\n\n';

  @override
  String get promptHelpStudy => 'Helpu min lerni';

  @override
  String get promptHelpStudyBody => 'Helpu min lerni ĉi tiun temon: ';

  @override
  String get promptPlanTrip => 'Plani vojaĝon';

  @override
  String get promptPlanTripBody => 'Helpu min plani vojaĝon al ';

  @override
  String get promptSummarize => 'Resumu ĉi tion';

  @override
  String get promptSummarizeBody => 'Resumu ĉi tion klare:\n\n';

  @override
  String get promptChecklist => 'Fari kontrolliston';

  @override
  String get promptChecklistBody => 'Faru praktikan kontrolliston por ';

  @override
  String get promptFunFact => 'Diru al mi amuzan fakton';

  @override
  String get promptFunFactBody => 'Diru al mi amuzan fakton pri ';

  @override
  String get promptQuizMe => 'Ekzamenu min';

  @override
  String get promptQuizMeBody => 'Ekzamenu min pri ';

  @override
  String get promptRoleplay => 'Rolludu kun mi';

  @override
  String get promptRoleplayBody => 'Ni rolludu. Vi estas ';

  @override
  String get promptCodeHelp => 'Helpo pri kodo';

  @override
  String get promptCodeHelpBody => 'Helpu min pri ĉi tiu kodproblemo:\n\n';

  @override
  String get promptDraftReply => 'Malneti respondon';

  @override
  String get promptDraftReplyBody =>
      'Malnetu ĝentilan respondon al ĉi tio:\n\n';

  @override
  String get promptPracticeInterview => 'Ekzerci dungointervjuon';

  @override
  String get promptPracticeInterviewBody =>
      'Ekzercu kun mi intervjuajn demandojn por ';

  @override
  String get promptMealIdeas => 'Ideoj por manĝoj';

  @override
  String get promptMealIdeasBody => 'Proponu ideojn por manĝoj kun ';

  @override
  String get promptWorkoutPlan => 'Trejnplano';

  @override
  String get promptWorkoutPlanBody => 'Kreu simplan trejnplanon por ';

  @override
  String get promptTranslateCasually => 'Traduki neformale';

  @override
  String get promptTranslateCasuallyBody => 'Traduku ĉi tion neformale:\n\n';

  @override
  String get promptNameIdeas => 'Ideoj por nomoj';

  @override
  String get promptNameIdeasBody => 'Elpensu ideojn por nomoj por ';

  @override
  String get promptProsCons => 'Avantaĝoj kaj malavantaĝoj';

  @override
  String get promptProsConsBody =>
      'Listigu la avantaĝojn kaj malavantaĝojn de ';

  @override
  String get promptRewriteShorter => 'Reverki pli mallonge';

  @override
  String get promptRewriteShorterBody =>
      'Reverku ĉi tion pli mallonge kaj klare:\n\n';

  @override
  String get promptTeachVocab => 'Instruu al mi vortojn';

  @override
  String get promptTeachVocabBody => 'Instruu al mi utilan vortprovizon pri ';

  @override
  String get promptStoryTime => 'Rakonto';

  @override
  String get promptStoryTimeBody => 'Rakontu mallongan historion pri ';

  @override
  String get promptDebugWithMe => 'Sencimigu kun mi';

  @override
  String get promptDebugWithMeBody => 'Helpu min sencimigi ĉi tion:\n\n';

  @override
  String get promptDailyMotivation => 'Ĉiutaga instigo';

  @override
  String get promptDailyMotivationBody => 'Donu al mi mallongan instigon pri ';

  @override
  String get promptPlayDnd => 'Ludi DnD';

  @override
  String get promptPlayDndBody => 'Ni ludu mallongan D&D-aventuron. Mi estas ';

  @override
  String get promptWordChain => 'Vortĉeno';

  @override
  String get promptWordChainBody => 'Ni ludu vortĉenon. Komencu per: ';

  @override
  String get promptRiddleDuel => 'Enigma duelo';

  @override
  String get promptRiddleDuelBody => 'Donu al mi enigmon por solvi.';

  @override
  String get promptWouldYouRather => 'Kion vi preferus';

  @override
  String get promptWouldYouRatherBody =>
      'Faru al mi amuzan demandon «kion vi preferus».';

  @override
  String get promptEscapeRoom => 'Eskapĉambro';

  @override
  String get promptEscapeRoomBody =>
      'Komencu por mi mallongan tekstan eskapĉambran enigmon.';

  @override
  String get promptTriviaBattle => 'Kviza batalo';

  @override
  String get promptTriviaBattleBody => 'Ekzamenu min per kvizaj demandoj pri ';

  @override
  String get promptStoryRpg => 'Rakonta rolludo';

  @override
  String get promptStoryRpgBody =>
      'Komencu mallongan rakontan rolludon. Mia rolulo estas ';

  @override
  String get promptGuessNumber => 'Divenu la nombron';

  @override
  String get promptGuessNumberBody =>
      'Ni ludu «divenu la nombron». Elpensu nombron inter 1 kaj 100.';

  @override
  String get promptTwoTruths => 'Du veroj, unu mensogo';

  @override
  String get promptTwoTruthsBody =>
      'Ni ludu «du veroj kaj unu mensogo». Vi komencu.';

  @override
  String get promptReadMyFile => 'Legu mian dosieron';

  @override
  String get promptWhatIsImage => 'Kio estas ĉi tiu bildo';

  @override
  String get promptTakePhoto => 'Fari foton';

  @override
  String get promptTranscribeAudio => 'Transskribi sonon';

  @override
  String get promptPersonaGenerator => 'Generilo de roluloj';

  @override
  String get personaShareMemoryCategoriesLabel => 'Kunhavigotaj kategorioj';

  @override
  String get personaShareMemoryCategoriesSubtitle =>
      'Elektu, kiajn memoraĵojn ĉi tiu rolulo povas uzi en babiloj.';

  @override
  String get chooseFaceForBubbles => 'Elekti vizaĝon por la vezikoj';

  @override
  String get moveMemories => 'Movi memoraĵojn';

  @override
  String get deletePersonaAndMemories => 'Forigi rolulon + memoraĵojn';

  @override
  String get moveMemoriesTo => 'Movi memoraĵojn al…';

  @override
  String get globalSharedMemories => 'Ĝenerala (komuna por ĉiuj roluloj)';

  @override
  String personaMemoriesAssignedHint(int count, String name) {
    return '$count memoraĵo(j) estas asignita(j) al «$name».\nElektu, kio okazu al ili:';
  }

  @override
  String get homeSyncTitle => 'Ĉu teni babilojn sinkronaj?';

  @override
  String homeSyncBodyBoth(int phoneChats, int macChats) {
    return 'Ĉi tiu telefono havas $phoneChats babilojn kaj LM Mini Home havas $macChats. Ŝaltu sinkronigon por kunfandi konversaciojn kaj dosierujojn, por ke vi povu daŭrigi en ambaŭ aparatoj. Uzas vian ekzistantan ĉifritan relajson.';
  }

  @override
  String get homeSyncBodyPhoneOnly =>
      'Kopiu babilojn kaj dosierujojn de ĉi tiu telefono al LM Mini Home, poste tenu ilin sinkronaj per via ĉifrita relajso.';

  @override
  String get homeSyncBodyMacOnly =>
      'Alportu babilojn kaj dosierujojn el LM Mini Home al ĉi tiu telefono, poste tenu ilin sinkronaj per via ĉifrita relajso.';

  @override
  String get homeSyncBodyGeneric =>
      'Kunfandu konversaciojn kaj dosierujojn inter ĉi tiu telefono kaj LM Mini Home, por ke vi povu daŭrigi en ambaŭ aparatoj. Uzas vian ekzistantan ĉifritan relajson.';

  @override
  String get homeSyncEnable => 'Ŝalti sinkronigon';

  @override
  String get homeSyncNotNow => 'Ne nun';

  @override
  String get homeSyncSettingsTitle => 'Sinkronigi babilojn kun Home';

  @override
  String get homeSyncSettingsSubtitle =>
      'Kopii babilojn kaj dosierujojn inter ĉi tiu telefono kaj via Mac';

  @override
  String get homeSyncMergedToast =>
      'Babiloj kaj dosierujoj nun estas sinkronaj';

  @override
  String get homeSyncFailedToast =>
      'Sinkronigo malsukcesis. Malfermu «Kunhavigi kun telefono» en via Mac kaj reprovu.';

  @override
  String get homeSyncPersonasTitle => 'Sinkronigi rolulojn';

  @override
  String get homeSyncPersonasSubtitle =>
      'Kopii la elektitajn, inkluzive de fotoj kaj memoraĵoj';

  @override
  String get homeSyncPersonasPickTitle => 'Elektu rolulojn';

  @override
  String get homeSyncPersonasPickSubtitle =>
      'Markitaj roluloj estas kopiataj inter ĉi tiu aparato kaj Home, kun siaj foto kaj memoraĵoj.';

  @override
  String get homeSyncPersonasSave => 'Konservi kaj sinkronigi';

  @override
  String get homeSyncPersonasSavedToast => 'Roluloj nun estas sinkronaj';

  @override
  String get homeSyncPersonasEmpty => 'Ankoraŭ neniu rolulo por kopii.';

  @override
  String get homeSyncPersonasUnreachable =>
      'Home ne atingeblas. Malfermu «Kunhavigi kun telefono» en via Mac, poste reprovu.';

  @override
  String get homeSyncPersonasOnBoth => 'En ambaŭ aparatoj';

  @override
  String get homeSyncPersonasOnHome => 'LM Mini Home';

  @override
  String get homeSyncPersonasOnPhone => 'via telefono';

  @override
  String get homeSyncPersonasThisPhone => 'ĉi tiu telefono';

  @override
  String homeSyncPersonasOnDevice(String device) {
    return 'En $device';
  }

  @override
  String homeSyncPersonasMemoryCount(int count) {
    return '$count memoraĵoj';
  }

  @override
  String get homeSyncPersonasNoMemories => 'Ankoraŭ neniu memoraĵo';

  @override
  String get reportToSupport => 'Sendi al subteno';

  @override
  String get localhostConnectionHelp =>
      'Ne eblas konekti al localhost. En telefono aŭ tabulkomputilo localhost signifas ĉi tiun aparaton — ne vian komputilon. En Agordoj uzu anstataŭe la IP-adreson de via komputilo (ekzemple http://192.168.1.10:1234) kaj tenu ambaŭ en la sama Wi‑Fi.';

  @override
  String get lmStudioPcNotAllowingTitle =>
      'Via komputilo ne permesas konektojn';

  @override
  String get lmStudioPcNotAllowingBody =>
      'En LM Studio en via komputilo malfermu Developer → Server Settings kaj ŝaltu Serve on Local Network.';

  @override
  String get lmStudioHostDownTitle => 'Via komputilo ne atingeblas';

  @override
  String get lmStudioHostDownStep1 =>
      'Certigu, ke la komputilo estas ŝaltita — ne dormanta aŭ malŝaltita.';

  @override
  String get lmStudioHostDownStep2 =>
      'En LM Studio malfermu Developer → Server Settings kaj ŝaltu Serve on Local Network.';

  @override
  String get cantReachMacTitle => 'Via Mac ne atingeblas';

  @override
  String get cantReachMacStep1 =>
      'Malfermu «Kunhavigi kun telefono» en LM Mini Home en via Mac.';

  @override
  String get cantReachMacStep2 =>
      'Atendu, ĝis ĝi montras «Konektita», poste reprovu.';

  @override
  String get lmStudioServerSettingsImageLabel =>
      'LM Studio Developer → Server Settings. Serve on Local Network devas esti ŝaltita.';

  @override
  String get modelMissingTitle => 'Ĉi tiu modelo ne estas en via komputilo';

  @override
  String get modelMissingBody =>
      'La elektita modelo ne disponeblas. Elektu alian en Elekto de modelo.';

  @override
  String modelMissingBodyNamed(String model) {
    return '«$model» ne estas en via komputilo. Elektu alian en Elekto de modelo.';
  }

  @override
  String get outputTokensExhaustedTitle =>
      'Al la modelo elĉerpiĝis la eligaj ĵetonoj';

  @override
  String get outputTokensExhaustedBody =>
      'Ne restis sufiĉe da eligaj ĵetonoj por verki respondon. Pliigu la maksimumon de ĵetonoj kaj reprovu.';

  @override
  String get thinkingBudgetRetryTitle => 'Pensado eluzis la eliglimon';

  @override
  String get thinkingBudgetRetryBody =>
      'Alta pensado plenigis la eliglimon, do ĉi tiu respondo uzas malaltan pensadon. Pliigu la maksimumon de ĵetonoj por konservi altan pensadon.';

  @override
  String get adjustMaxTokens => 'Alĝustigi maks. ĵetonojn';

  @override
  String get ggmlSchedulerCrashBody =>
      'La modelservilo kolapsis (planilo de llama.cpp). Tio ne estas kulpo de Mini. Malpliigu la kuntekstlongon kaj la maksimumon de ĵetonoj — tre grandaj valoroj (ekzemple 128k da kunteksto) ofte kaŭzas tion.';

  @override
  String get generationTerminatedBody =>
      'LM Studio haltigis la generadon en via komputilo (la procezo estis ĉesigita).';

  @override
  String generationTerminatedHugeImageBody(String size) {
    return 'LM Studio haltigis la generadon en via komputilo. Via alkroĉita bildo verŝajne estas grandega ($size) — densigu ĝin kaj resendu.';
  }

  @override
  String get compressAndResendImages => 'Densigi bildon kaj resendi';

  @override
  String get imageCompressFailed =>
      'Ne eblis malgrandigi la alkroĉitan bildon. Provu pli malgrandan foton.';

  @override
  String get droppedChatBodyHelp =>
      'Mini sendis ĉi tiun babilon, sed ĝi neniam atingis LM Studio. Se vi uzas prokurilon, tunelon aŭ kroman URL antaŭ LM Studio, provu sen ĝi — aŭ direktu Mini rekte al LM Studio (la IP de via komputilo, USB aŭ Connect).';

  @override
  String get comfyUiNoCheckpointsTitle => 'ComfyUI havas neniun bildmodelon';

  @override
  String get comfyUiNoCheckpointsBody =>
      'ComfyUI havas neniun ŝargeblan checkpoint. Aldonu .safetensors-dosieron al la dosierujo models/checkpoints de ComfyUI, poste elektu ĝin en la agordoj de Bildgenerado.';

  @override
  String get comfyUiNoCheckpointSelectedBody =>
      'Neniu bildmodelo estas elektita. Malfermu la agordojn de Bildgenerado kaj elektu checkpoint.';

  @override
  String comfyUiUnknownCheckpointBody(String name) {
    return 'ComfyUI ne havas la checkpoint «$name». Elektu alian en la agordoj de Bildgenerado.';
  }

  @override
  String get comfyUiWorkflowRejectedBody =>
      'ComfyUI malakceptis la laborfluon. Kontrolu la agordojn de Bildgenerado.';

  @override
  String get comfyUiDiffusionOnlyTitle =>
      'Ĉi tiu grafeo bezonas vian ComfyUI-laborfluon';

  @override
  String get comfyUiDiffusionOnlyBody =>
      'La enkonstruita laborfluo de Mini ŝargas klasikan SD-checkpoint. Via grafeo de Comfy Desktop uzas difuzan modelon (UNET) plus CLIP kaj VAE. Eksportu ĝin kiel API Format (Workflow → Export) kaj elektu tiun dosieron sub Bildgenerado.';

  @override
  String get openImageSettings => 'Bildagordoj';

  @override
  String imageGenUnreachableTitle(String name) {
    return '$name ne atingeblas';
  }

  @override
  String imageGenUnreachableBody(String name, String url) {
    return 'Nenio respondas ĉe $url. Startigu $name en via komputilo kaj restu en la sama Wi‑Fi.';
  }

  @override
  String get imageGenUnreachableNoUrlBody =>
      'Neniu servilo de bildgenerado estas agordita. Aldonu ComfyUI aŭ AUTOMATIC1111 en la agordoj de Bildgenerado.';

  @override
  String get sharedHostUpdateImageTitle =>
      'Ĉu ĝisdatigi ankaŭ la bildgeneradon?';

  @override
  String sharedHostUpdateChatTitle(String name) {
    return 'Ĉu ĝisdatigi ankaŭ $name?';
  }

  @override
  String sharedHostUpdateBody(
      String changedName, String peerName, String oldHost, String newUrl) {
    return '$changedName kaj $peerName ambaŭ estis ĉe $oldHost. Ĉu ĝisdatigi $peerName al $newUrl?';
  }

  @override
  String get sharedHostUpdateConfirm => 'Ĝisdatigi kaj testi';

  @override
  String get sharedHostUpdateSkip => 'Konservi la nunan';

  @override
  String sharedHostTesting(String name) {
    return 'Testante $name…';
  }

  @override
  String get sharedHostTestSuccessTitle => 'Konektita';

  @override
  String sharedHostTestSuccessBody(String name, String url) {
    return '$name atingita ĉe $url.';
  }

  @override
  String get sharedHostTestFailTitle => 'Ne eblis konekti';

  @override
  String sharedHostTestFailBody(String name, String url, String error) {
    return '$name ĝisdatigita al $url, sed Mini ne povis atingi ĝin. $error';
  }

  @override
  String get supportTicketTitle => 'Raporti problemon';

  @override
  String get supportTicketPrefillDescription =>
      'Protokoldosiero kun la detaloj de la eraro estas alkroĉita. Aldonu ion ajn alian, kio povus helpi:';

  @override
  String get supportTicketSubmitted => 'Dankon — via raporto estis sendita.';

  @override
  String get supportTicketAlreadyOpen =>
      'Vi jam havas malfermitan raporton pri ĉi tiu eraro.';

  @override
  String get supportTicketViewExisting => 'Vidi raporton';

  @override
  String get supportTicketAlreadySending => 'Ĉi tiu eraro jam estas raportata.';

  @override
  String get supportUnavailable =>
      'Subteno nun ne disponeblas. Reprovu, kiam vi estos enreta.';

  @override
  String get somethingWentWrong => 'Io misfunkciis';

  @override
  String get uncaughtErrorSnack => 'Io misfunkciis.';

  @override
  String get errorLogLabel => 'PROTOKOLO';

  @override
  String get appLock => 'Aposeruro';

  @override
  String get appLockSubtitleOff => 'Postuli PIN post fermo de la apo';

  @override
  String appLockSubtitleOn(String duration) {
    return 'Redemandas post $duration';
  }

  @override
  String get appLockUnlockTitle => 'LM Mini estas ŝlosita';

  @override
  String get appLockDescription =>
      'Protektu babilojn en ĉi tiu aparato per cifera PIN kaj nedeviga Face ID. La PIN restas en ĉi tiu aparato kaj neniam estas sinkronigata.';

  @override
  String get appLockEnable => 'Ŝlosi per PIN';

  @override
  String get appLockEnableSubtitle => 'Peti vian PIN, kiam vi revenas';

  @override
  String get appLockPinLength4 => '4 ciferoj';

  @override
  String get appLockPinLength6 => '6 ciferoj';

  @override
  String get appLockRequireAfter => 'Redemandi post';

  @override
  String get appLockTimeoutImmediate => 'Tuj';

  @override
  String get appLockTimeout15s => '15 sekundoj';

  @override
  String get appLockTimeout1m => '1 minuto';

  @override
  String get appLockTimeout5m => '5 minutoj';

  @override
  String get appLockTimeout15m => '15 minutoj';

  @override
  String get appLockTimeout1h => '1 horo';

  @override
  String get appLockChangePin => 'Ŝanĝi PIN';

  @override
  String get appLockEnterCurrentPin => 'Enigu la nunan PIN';

  @override
  String get appLockChooseNewPin => 'Elektu PIN';

  @override
  String get appLockConfirmPin => 'Konfirmu PIN';

  @override
  String get appLockPinsDontMatch => 'La PIN-oj ne kongruis. Reprovu.';

  @override
  String get appLockWrongPin => 'Malĝusta PIN. Reprovu.';

  @override
  String appLockTooManyAttempts(int seconds) {
    return 'Tro da provoj. Reprovu post $seconds s.';
  }

  @override
  String get appLockForgotHint =>
      'Se vi forgesos vian PIN, vi povos restarigi ĝin per kontrola retmesaĝo sendita al via ensalutinta konto. Ensalutu, antaŭ ol vi perdos la PIN, alie vi ne povos rehavi ĝin.';

  @override
  String get appLockProRequired => 'Aposeruro estas Pro-funkcio';

  @override
  String get appLockEnabledToast => 'Aposeruro estas ŝaltita';

  @override
  String get appLockDisabledToast => 'Aposeruro estas malŝaltita';

  @override
  String get appLockChangedToast => 'PIN ĝisdatigita';

  @override
  String appLockBiometricsToggle(String method) {
    return 'Malŝlosi per $method';
  }

  @override
  String get appLockBiometricsSubtitle =>
      'Uzi Face ID, Touch ID aŭ fingropremaĵon anstataŭ via PIN.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFace => 'Vizaĝa malŝloso';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricFingerprint => 'Fingropremaĵo';

  @override
  String get appLockBiometricGeneric => 'biometriko';

  @override
  String appLockUnlockWithBiometrics(String method) {
    return 'Malŝlosi per $method';
  }

  @override
  String appLockBiometricsFailed(String method) {
    return 'Ne eblis malŝlosi per $method. Uzu vian PIN.';
  }

  @override
  String get appLockSignInToRecover =>
      'Ensalutu, alie vi ne povos rehavi Aposeruron, se ĉi tiu PIN perdiĝos.';

  @override
  String appLockSignInToRecoverBound(String email) {
    return 'Ensalutu kiel $email, alie vi ne povos rehavi Aposeruron, se ĉi tiu PIN perdiĝos.';
  }

  @override
  String get appLockNotSignedInNoRecovery =>
      'Vi ne estas ensalutinta. Vi ne povos rehavi ĉi tiun PIN, se ĝi perdiĝos.';

  @override
  String get appLockForgotPin => 'Ĉu vi forgesis la PIN?';

  @override
  String get appLockSendRecoveryEmail => 'Sendi kontrolan ligilon retpoŝte';

  @override
  String appLockRecoveryEmailSent(String email) {
    return 'Ni sendis kontrolan retmesaĝon al $email. Malfermu ĝin, poste revenu ĉi tien.';
  }

  @override
  String get appLockRecoveryIVerified => 'Mi kontrolis — daŭrigi';

  @override
  String get appLockRecoveryResend => 'Resendi retmesaĝon';

  @override
  String get appLockRecoveryReauth => 'Ensalutu denove por restarigi vian PIN';

  @override
  String appLockRecoveryWrongAccount(String email) {
    return 'Ĉi tiu PIN estas ligita al $email. Ensalutu per tiu konto por rehavi ĝin.';
  }

  @override
  String get appLockRecoveryUnavailable =>
      'Rehavigo de PIN ne estas agordita. Vi bezonos ĉi tiun PIN aŭ devos reinstali LM Mini.';

  @override
  String get appLockRecoveryFailed => 'Ne eblis kontroli vian konton. Reprovu.';

  @override
  String get appLockRecoveryNoEmail =>
      'Ĉi tiu konto ne havas retadreson, al kiu sendi kontrolan ligilon.';

  @override
  String get appLockRecoveryTooMany =>
      'Tro da retmesaĝoj. Atendu minuton kaj reprovu.';

  @override
  String get appLockRecoverySetPin => 'Elektu novan PIN';

  @override
  String get appLockContinueWithEmail => 'Daŭrigi per retpoŝto';

  @override
  String appLockSignedInRecoverHint(String email) {
    return 'Se vi forgesos ĉi tiun PIN, ni povos sendi kontrolan ligilon al $email.';
  }

  @override
  String get appLockRecoveryAccount => 'Rehavigo de PIN';

  @override
  String appLockRecoveryAccountOn(String email) {
    return 'Kontrolaj retmesaĝoj iras al $email';
  }

  @override
  String get appLockRecoveryAccountOff =>
      'Ensalutu por povi rehavi perditan PIN';

  @override
  String get appLockRecoveryAccountOffSubtitle =>
      'Sen ensalutinta konto perdita PIN estas forigebla nur per reinstalo de la apo.';

  @override
  String get appLockBackToPin => 'Uzi PIN';

  @override
  String get premiumAppLock => 'Aposeruro';

  @override
  String get premiumAppLockTagline => 'Protektu la apon per PIN';

  @override
  String get premiumAppLockDescription =>
      'Agordu 4- aŭ 6-ciferan PIN, malŝlosu per Face ID kaj rehavu perditan PIN per kontrola retmesaĝo. La PIN restas en ĉi tiu aparato.';

  @override
  String spritePanelShow(String name) {
    return 'Montri la mienon de $name';
  }

  @override
  String get personaExpressionsTitle => 'Mienoj';

  @override
  String get appearancePersonaSection => 'Rolulo';

  @override
  String get outfitStoryAskShort => 'Unue demandi';

  @override
  String get outfitStoryAutoShort => 'Aŭtomate';

  @override
  String chatOutfitChanged(String name) {
    return 'Nova vestaĵo: $name';
  }

  @override
  String get chatOutfitChangedDefault => 'Reen al la defaŭlta vestaĵo';

  @override
  String get chatOutfitUndo => 'Malfari';

  @override
  String chatOutfitWants(String persona, String outfit) {
    return '$persona volas novan vestaĵon: $outfit';
  }

  @override
  String get chatOutfitCreate => 'Krei';

  @override
  String chatOutfitCreating(String outfit) {
    return 'Kreante $outfit…';
  }

  @override
  String chatWardrobeTitle(String name) {
    return 'Vestaĵoj de $name';
  }

  @override
  String get appearanceOutfitFromStory => 'Vestŝanĝoj';

  @override
  String get appearanceOutfitFromStorySubtitle =>
      'La rolulo ŝanĝas vestaĵojn, kiam la rakonto postulas tion';

  @override
  String get outfitStoryOff => 'Malŝaltita';

  @override
  String get outfitStoryAsk => 'Demandi antaŭ novaj';

  @override
  String get outfitStoryAuto => 'Krei novajn';

  @override
  String get appearanceSendLook => 'Montri al la rolulo ĝian propran aspekton';

  @override
  String get appearanceSendLookSubtitle =>
      'Kunhavigas la bildon de la rolulo kun la AI-modelo. Vidkapablaj modeloj ricevas ĝin, kiam babilo komenciĝas kaj kiam la vestaĵo ŝanĝiĝas';

  @override
  String get spriteGenerateFullBodyOutfitHelp =>
      'De kapo ĝis piedoj. Malŝaltite, restas la kadrado de la defaŭlta aro.';

  @override
  String get personaOutfitExpressions => 'Kreotaj mienoj';

  @override
  String get personaOutfitNeutralOnly => 'Nur vestaĵo';

  @override
  String get personaOutfitSamePoses => 'Samaj pozoj kiel en la defaŭlta aro';

  @override
  String get personaOutfitSamePosesHelp =>
      'Ĉiu defaŭlta mieno estas revestata. Malŝaltu por novaj pozoj en ĉi tiu vestaĵo.';

  @override
  String get spriteGenerateFullBody => 'Tuta korpo';

  @override
  String get spriteGenerateFullBodyHelp =>
      'De kapo ĝis piedoj. Malŝaltite, novaj bildoj estas kadrataj kiel la propra bildo de la rolulo.';

  @override
  String get spriteJobsBusy =>
      'Io jam estas generata. Atendu ĝian finon aŭ unue haltigu ĝin.';

  @override
  String get spriteJobsQueued =>
      'Aldonita al la vico. Ĝi komenciĝos, kiam la nuna finiĝos.';

  @override
  String get spriteRegenerateWordsLabel => 'Mieno kaj pozo';

  @override
  String get spriteRegenerateWordsHelp =>
      'Ŝanĝu la vortojn por ricevi alian rezulton nur por ĉi tiu bildo.';

  @override
  String spriteJobsWaiting(int count) {
    return '$count pliaj atendas';
  }

  @override
  String get spriteJobsScene => 'Generante scenon…';

  @override
  String get spriteJobsSceneDone => 'Sceno preta';

  @override
  String get personaOutfitsTitle => 'Vestaĵoj';

  @override
  String get personaLookTitle => 'Aspekto en babilo';

  @override
  String personaExpressionsCountOf(int have, int total) {
    return '$have el $total';
  }

  @override
  String get personaSceneShort => 'Bildo malantaŭ la babiloj de ĉi tiu rolulo';

  @override
  String get personaExpressionsAvatarFramingHelp =>
      'Zomi la malgrandan babilan avataron al la vizaĝo';

  @override
  String get personaExpressionsAbout => 'Pri mienoj';

  @override
  String get spriteGenerateKeepHead => 'Teni la kapon surloke';

  @override
  String get spriteGenerateKeepHeadHelp =>
      'Necesas, por ke unu kadrado de la mesaĝa avataro taŭgu por ĉiu mieno. Malŝaltu por pli liberaj pozoj kaj korpolingvo.';

  @override
  String get spritePromptFreePose =>
      'Vizaĝo kaj libera pozo (redaktaj modeloj)';

  @override
  String get spriteJobsStop => 'Ĉesi generi';

  @override
  String get imageServerInvalidAddress =>
      'Ĉi tiu adreso ne validas. Ĝi devus aspekti kiel http://192.168.1.50:8188';

  @override
  String get imageServerUnreachable =>
      'Neniu servilo atingeblas ĉe ĉi tiu adreso. Kontrolu, ĉu ĝi funkcias kaj estas en la sama reto, aŭ uzu «Trovi en la reto».';

  @override
  String get imageServerOtherProblem =>
      'Io respondis ĉe ĉi tiu adreso, sed ne kiel ĉi tia bildservilo. Kontrolu la internaĵon kaj la pordon.';

  @override
  String get imageServerFind => 'Trovi en la reto';

  @override
  String get imageServerScanning => 'Serĉante en via reto…';

  @override
  String get imageServerNoneFound =>
      'Neniu ComfyUI aŭ AUTOMATIC1111 trovita. Kontrolu, ĉu ĝi funkcias kaj estis startigita kun --listen, por ke aliaj aparatoj povu atingi ĝin.';

  @override
  String get imageServerThisComputer => 'Ĉi tiu komputilo';

  @override
  String get imageServerNeedsLogin => 'Ensaluto necesas';

  @override
  String get spriteGenerateSmall => 'Pli malgrandaj, pli rapidaj bildoj';

  @override
  String get spriteGenerateSmallHelp =>
      'Proksimume duono de la tempo por bildo, iomete malpli akraj.';

  @override
  String get spriteJobsStarted =>
      'Generado en la fono. Vi povas plu uzi la apon.';

  @override
  String spriteJobsProgress(int done, int total) {
    return '$done el $total mienoj';
  }

  @override
  String spriteJobsFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mienoj malsukcesis',
      one: '1 mieno malsukcesis',
    );
    return '$_temp0';
  }

  @override
  String get spriteGenerateAppearanceNeeded =>
      'Priskribu la aspekton de la rolulo aŭ komencu de bildo.';

  @override
  String get spriteGenerateAppearanceOptional =>
      'Nedevige. La bildo jam montras la aspekton.';

  @override
  String get spriteGeneratePoses => 'Ŝanĝi ankaŭ la pozon';

  @override
  String get spriteGeneratePosesHelp => 'Brakoj kaj korpo sekvas la humoron.';

  @override
  String get personaOutfitDefault => 'Defaŭlta';

  @override
  String get personaOutfitNew => 'Nova vestaĵo';

  @override
  String get personaOutfitPicture => 'Uzi bildon de la vestaĵo';

  @override
  String get personaOutfitPictureHelp =>
      'La vestaĵo estas kopiata el ĉi tiu bildo. La supraj vortoj estas nedevigaj.';

  @override
  String get personaOutfitPreviewButton => 'Antaŭrigardi';

  @override
  String get personaOutfitPreviewMaking => 'Farante antaŭrigardon…';

  @override
  String get personaOutfitPreviewHelp =>
      'Ĉu vi kontentas? Uzu ĝin, poste elektu la kreotajn mienojn.';

  @override
  String get personaOutfitPreviewChange => 'Kion ŝanĝi (nedevige)';

  @override
  String get personaOutfitPreviewChangeHint =>
      'ekz. pli longaj manikoj, manoj sur la koksoj';

  @override
  String get personaOutfitPreviewUse => 'Uzi ĉi tion';

  @override
  String get personaOutfitPreviewStale =>
      'Tuŝu «Regeneri» por apliki ĉi tiujn ŝanĝojn.';

  @override
  String get personaOutfitName => 'Nomo';

  @override
  String get personaOutfitNameHint => 'Vespero, Kiraso, Plaĝo…';

  @override
  String get personaOutfitDescription => 'Vestaĵo';

  @override
  String get personaOutfitDescriptionHint => 'eleganta ruĝa vespera robo';

  @override
  String get personaOutfitNeedsPicture =>
      'Unue aldonu neŭtralan mienon aŭ avataron, por ke estu rolulo por vesti.';

  @override
  String get personaOutfitDelete => 'Forigi vestaĵon';

  @override
  String personaOutfitDeleteConfirm(String name) {
    return 'Ĉu forigi la vestaĵon $name kaj ĝiajn mienojn?';
  }

  @override
  String get spritePromptsTitle => 'Instrukcioj por mienoj';

  @override
  String get spritePromptsSubtitle =>
      'Instrukcioj uzataj por generi mienojn, pozojn kaj vestaĵojn';

  @override
  String get spritePromptsHelp =>
      'La vortoj en kunigaj krampoj estas plenigataj por ĉiu bildo. Blanka fono estas aldonata, kiam «Forigi fonon» estas ŝaltita. Malplenigu kampon por reveni al la defaŭlto.';

  @override
  String get spritePromptFace => 'Nur vizaĝo (redaktaj modeloj)';

  @override
  String get spritePromptPose => 'Vizaĝo kaj pozo (redaktaj modeloj)';

  @override
  String get spritePromptPortrait => 'El la avataro (redaktaj modeloj)';

  @override
  String get spritePromptOutfit => 'Vestaĵo (redaktaj modeloj)';

  @override
  String get spritePromptOutfitPose =>
      'Vestaĵo kun nova pozo (redaktaj modeloj)';

  @override
  String get spritePromptDescription => 'Aliaj modeloj';

  @override
  String get teaserSpritesTitle => 'Roluloj, kiuj reagas';

  @override
  String get teaserSpritesPoint1 =>
      'Generu tutan aron da mienoj kaj pozoj el unu bildo';

  @override
  String get teaserSpritesPoint2 => 'Vestu la saman rolulon per novaj vestaĵoj';

  @override
  String get teaserSpritesPoint3 => 'Generu scenon malantaŭ la babilo';

  @override
  String get teaserSpritesDemoMsg1 => 'Mi ricevis la postenon!';

  @override
  String get teaserSpritesDemoMsg2 => 'Ili nuligis nian vojaĝon.';

  @override
  String get teaserSpritesChipExpressions => 'Mienoj';

  @override
  String get teaserSpritesChipOutfits => 'Vestaĵoj';

  @override
  String get teaserSpritesChipScenes => 'Scenoj';

  @override
  String get premiumCharacterSprites => 'Rolulaj sprajtoj';

  @override
  String get premiumCharacterSpritesTagline => 'Mienoj, vestaĵoj kaj scenoj';

  @override
  String get premiumCharacterSpritesDescription =>
      'Generu mienojn, pozojn, vestaĵojn kaj scenojn por rolulo el unu bildo, per via propra bildservilo.';

  @override
  String get personaSceneTitle => 'Sceno';

  @override
  String get personaSceneSubtitle =>
      'Bildo malantaŭ la babiloj de ĉi tiu rolulo. Fonbildo agordita por unu babilo tamen havas prioritaton.';

  @override
  String get personaSceneChoose => 'Elekti bildon';

  @override
  String get personaSceneGenerateTitle => 'Generi scenon';

  @override
  String get personaScenePrompt => 'Priskribu la lokon';

  @override
  String get spriteGenerateFromPicture => 'Komenci de la bildo de la rolulo';

  @override
  String get spriteGenerateFromPictureHelp =>
      'Konservas la samajn vizaĝon kaj vestaĵon tra la mienoj.';

  @override
  String get spriteGenerateRemoveBackground => 'Forigi fonon';

  @override
  String get spriteGeneratePictureIgnored =>
      'Via bildservilo ne povis uzi la bildon de la rolulo, do ĉi tiuj estiĝis nur el la priskribo.';

  @override
  String get appearanceSpriteAutoGenerate =>
      'Krei mankantajn mienojn dum babilado';

  @override
  String get appearanceSpriteAutoGenerateSubtitle =>
      'Pro · Post respondo kun nova humoro via bildservilo kreas tiun mienon';

  @override
  String spritePanelCreating(String label) {
    return 'Kreante $label…';
  }

  @override
  String get characterCardAddExpressionsTitle => 'Ĉu aldoni mienojn?';

  @override
  String characterCardAddExpressionsBody(String name) {
    return 'La vizaĝo de $name povas ŝanĝiĝi laŭ la humoro de ĉiu respondo. Importu sprajtaron aŭ generu ĝin nun.';
  }

  @override
  String get characterCardAddExpressionsLater => 'Ne nun';

  @override
  String get appearanceSpriteSize => 'Grando de la sprajto';

  @override
  String get appearanceSpritePosition => 'Pozicio de la sprajto';

  @override
  String get spriteSizeSmall => 'Malgranda';

  @override
  String get spriteSizeMedium => 'Meza';

  @override
  String get spriteSizeLarge => 'Granda';

  @override
  String get spritePositionLeft => 'Maldekstre';

  @override
  String get spritePositionCenter => 'Meze';

  @override
  String get spritePositionRight => 'Dekstre';

  @override
  String get personaExpressionsAvatarFraming => 'Kadrado de la mesaĝa avataro';

  @override
  String get personaExpressionsNone => 'Ankoraŭ neniu';

  @override
  String personaExpressionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mienoj',
      one: '1 mieno',
    );
    return '$_temp0';
  }

  @override
  String get personaExpressionsSubtitle =>
      'Rolulaj sprajtoj, kiuj ŝanĝiĝas laŭ la humoro de ĉiu respondo. Nomu la bildojn laŭ la mieno, ekzemple joy.png aŭ anger.png, aŭ importu sprajtan zip-dosieron de SillyTavern.';

  @override
  String get personaExpressionsImport => 'Importi sprajtojn';

  @override
  String get personaExpressionsRemoveAll => 'Forigi ĉiujn';

  @override
  String personaExpressionsRemoveAllConfirm(String name) {
    return 'Ĉu forigi ĉiujn mienajn sprajtojn de $name?';
  }

  @override
  String get personaExpressionsReplace => 'Anstataŭigi bildon';

  @override
  String get personaExpressionsRemove => 'Forigi';

  @override
  String personaExpressionsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sprajtoj aldonitaj',
      one: '1 sprajto aldonita',
      zero: 'Neniu sprajto aldonita',
    );
    return '$_temp0';
  }

  @override
  String personaExpressionsUnmatched(String files) {
    return 'Preterlasitaj (ne mien-nomo): $files';
  }

  @override
  String get personaExpressionsMissing => 'Mankas';

  @override
  String get characterCardImport => 'Importi rolulkarton';

  @override
  String characterCardImportedOne(String name) {
    return '$name importita';
  }

  @override
  String characterCardImportedMany(int count) {
    return '$count roluloj importitaj';
  }

  @override
  String characterCardImportFailed(String file, String reason) {
    return 'Ne eblis importi $file: $reason';
  }

  @override
  String characterCardLoreSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ŝlosilvortaj lorebook-eroj ne estis importitaj',
      one: '1 ŝlosilvorta lorebook-ero ne estis importita',
    );
    return '$_temp0';
  }

  @override
  String get appearanceExpressionSprites => 'Mienoj de roluloj';

  @override
  String get appearanceExpressionSpritesSubtitle =>
      'Por roluloj kun mienaj sprajtoj';

  @override
  String get expressionSpriteModeOff => 'Malŝaltita';

  @override
  String get expressionSpriteModePanel => 'Granda sprajto';

  @override
  String get expressionSpriteModeAvatar => 'Mesaĝa avataro';

  @override
  String get expressionSpriteModeBoth => 'Ambaŭ';

  @override
  String get spriteGenerateButton => 'Generi';

  @override
  String get spriteGenerateTitle => 'Generi mienojn';

  @override
  String get spriteGenerateAppearance => 'Aspekto';

  @override
  String get spriteGenerateAppearanceHint =>
      'Haroj, okuloj, vestaĵoj kaj artstilo';

  @override
  String get spriteGenerateSeed => 'Semo';

  @override
  String get spriteGenerateSeedHelp =>
      'La sama semo tenas la rolulon simila tra la mienoj.';

  @override
  String get spriteGenerateCore => '8 ĉefaj';

  @override
  String get spriteGenerateAll => 'Ĉiuj 28';

  @override
  String get spriteGenerateOnlyMissing => 'Nur mankantaj mienoj';

  @override
  String spriteGenerateStart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Generi $count bildojn',
      one: 'Generi 1 bildon',
    );
    return '$_temp0';
  }

  @override
  String spriteGenerateProgress(int current, int total, String label) {
    return 'Generante $current el $total: $label';
  }

  @override
  String get spriteGenerateNeedsImageGen =>
      'Unue agordu bildgeneradon en Agordoj → Bildgenerado.';

  @override
  String spriteGenerateDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mienoj generitaj',
      one: '1 mieno generita',
    );
    return '$_temp0';
  }

  @override
  String spriteGenerateFailed(String label, String error) {
    return 'Haltis ĉe $label: $error';
  }

  @override
  String get personaGreetingLabel => 'Unua mesaĝo (nedeviga)';

  @override
  String get personaGreetingHint =>
      'Kion la rolulo diras, kiam nova babilo komenciĝas';

  @override
  String get personaMemoryOwnOnlyNote =>
      'Ĉi tiu rolulo havas proprajn memoraĵojn: ĝi vidas nur tion, kion ĝi lernis en siaj propraj babiloj, neniam viajn komunajn memoraĵojn.';

  @override
  String get remoteAccessSwitchTitle => 'Uzi foran aliron';

  @override
  String get remoteAccessSwitchOnSubtitle =>
      'Ŝaltita: atingu vian komputilon de ie ajn.';

  @override
  String get remoteAccessSwitchOffSubtitle =>
      'Malŝaltita: uzas la servilon de via hejma reto. Via parigo estas konservata.';

  @override
  String get remoteAccessSwitchConnecting => 'Konektante al via komputilo…';

  @override
  String get remoteAccessUnreachable =>
      'Fora aliro estas ŝaltita, sed via komputilo ne respondas. Certigu, ke ĝi estas veka kaj kunhavigas.';

  @override
  String get remoteAccessTurnOnFailed =>
      'Ne eblis ŝalti foran aliron. Reprovu.';

  @override
  String get remoteAccessTurnOff => 'Malŝalti foran aliron';

  @override
  String get remoteAccessTurnOffFailed =>
      'Ne eblis malŝalti foran aliron. Reprovu.';

  @override
  String get appleIntelligenceBadge => 'Enkonstruita en ĉi tiun aparaton';

  @override
  String get appleIntelligenceSubtitle =>
      'Sen elŝuto · privata · funkcias senrete';

  @override
  String get appleIntelligenceUse => 'Uzi';

  @override
  String get appleIntelligenceInUse => 'Uzata';

  @override
  String get appleIntelligenceTurnOn =>
      'Ŝaltu Apple Intelligence en Agordoj por uzi ĝin';

  @override
  String get appleIntelligenceGettingReady =>
      'Apple Intelligence ankoraŭ pretiĝas en ĉi tiu aparato';

  @override
  String get appleIntelligenceNowUsing =>
      'Vi nun babilas kun Apple Intelligence';

  @override
  String get onboardingOrDownloadModel => 'Aŭ elŝutu modelon';

  @override
  String get homeRunOnboarding => 'Ruli la enkondukon';

  @override
  String get onboardingDownloadModelTitle => 'Elŝuti modelon';

  @override
  String get onboardingDownloadModelSubtitle =>
      'Funkcias en ĉi tiu aparato · privata · funkcias senrete';

  @override
  String get onboardingConnectComputerTitle => 'Konekti vian komputilon';

  @override
  String get onboardingConnectComputerSubtitle =>
      'LM Studio, Ollama, Unsloth kaj pli';

  @override
  String onboardingServersFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serviloj trovitaj en via Wi‑Fi',
      one: '1 servilo trovita en via Wi‑Fi',
    );
    return '$_temp0';
  }

  @override
  String onboardingModelReady(String name) {
    return '$name estas preta';
  }

  @override
  String onboardingModelDownloading(String name, int percent) {
    return 'Elŝutante $name · $percent%';
  }

  @override
  String get onboardingChatStyleTitle => 'Babilstilo';

  @override
  String get onboardingChatStyleFullWidth => 'Plena larĝo';

  @override
  String get onboardingChatStyleFullWidthHint =>
      'Respondoj uzas la tutan ekranon';

  @override
  String get onboardingChatStyleBubbles => 'Vezikoj';

  @override
  String get onboardingChatStyleBubblesHint => 'Kiel tekstmesaĝoj';

  @override
  String get firstChatNameQuestion => 'Saluton! Kiel mi nomu vin?';

  @override
  String get firstChatNameHint => 'Via nomo aŭ kromnomo';

  @override
  String get firstChatNameSave => 'Konservi';

  @override
  String get firstChatNameSkip => 'Ne nun';

  @override
  String firstChatNameSaved(String name) {
    return 'Mi ĝojas konatiĝi kun vi, $name! Mi memoros tion.';
  }

  @override
  String get firstChatNameMemoryChip => 'Konservita en Memoro';

  @override
  String get paywallHeadline => 'Malŝlosu LM Mini Pro';

  @override
  String get paywallSubtitle =>
      'Reta serĉo, nubaj modeloj, memoro, fora aliro kaj pli.';

  @override
  String paywallFeatureIsPro(String feature) {
    return '$feature estas Pro-funkcio';
  }

  @override
  String get paywallAlsoIncluded => 'Pro ankaŭ inkluzivas:';

  @override
  String paywallMoreFeatures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count pliaj Pro-funkcioj',
      one: '+1 plia Pro-funkcio',
    );
    return '$_temp0';
  }

  @override
  String get paywallShowLess => 'Montri malpli';

  @override
  String get paywallGetPro => 'Akiri Pro';

  @override
  String paywallPerMonth(String price) {
    return '$price/monato';
  }

  @override
  String aiModelsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count AI-modeloj',
      one: '1 AI-modelo',
    );
    return '$_temp0';
  }

  @override
  String modelFamilyOnDevice(int count) {
    return '$count en ĉi tiu aparato';
  }

  @override
  String get modelRecommended => 'Plej bona kvalito';

  @override
  String get olderModelsTitle => 'Pli malnovaj modeloj';

  @override
  String get olderModelsSubtitle => 'Elŝutitaj antaŭ la ĝisdatigo';

  @override
  String get lockedSearchChip => 'Serĉi';

  @override
  String get lockedCodeChip => 'Kodo';

  @override
  String get premiumCodeSandboxTagline => 'Ekzaktaj respondoj el vera kodo';

  @override
  String get teaserSearchTitle => 'Lasu vian modelon serĉi en la reto';

  @override
  String get teaserSearchPoint1 =>
      'Via modelo serĉas por vi aktualajn informojn: novaĵojn, prezojn, veteron, sporton.';

  @override
  String get teaserSearchPoint2 =>
      'Nur la serĉvortoj estas sendataj al la reto, neniam via babilo.';

  @override
  String get teaserSearchPoint3 =>
      'Sen agordado: neniuj API-ŝlosiloj aŭ serĉservilo. La respondoj venas kun fontoj.';

  @override
  String get teaserSearchDemoQuery => 'Vetero en Tokio hodiaŭ?';

  @override
  String get teaserSearchDemoResult1 => 'AccuWeather · Prognozo por Tokio';

  @override
  String get teaserSearchDemoResult2 => 'timeanddate.com · Hodiaŭ en Tokio';

  @override
  String get teaserSearchDemoResult3 => 'Japana Meteorologia Agentejo';

  @override
  String get teaserSandboxTitle => 'Lasu vian modelon ruli kodon';

  @override
  String get teaserSandboxPoint1 =>
      'Via modelo verkas Python aŭ JavaScript kaj rulas ĝin por ricevi ekzaktajn respondojn.';

  @override
  String get teaserSandboxPoint2 =>
      'Bonege por matematiko, datumoj, unuokonvertoj kaj kontrolo de sia propra laboro.';

  @override
  String get teaserSandboxPoint3 =>
      'La kodo ruliĝas en sigelita sablujo, neniam en via aparato.';

  @override
  String get teaserSandboxDemoSafe => 'Sablujo';

  @override
  String get teaserSandboxDemoExact => 'ekzakta respondo';

  @override
  String get teaserExportTitle =>
      'Konservu babilojn tie, kie vi tenas viajn notojn';

  @override
  String get teaserExportPoint1 =>
      'Eksportu iun ajn babilon kiel Markdown rekte en vian Obsidian-trezorejon.';

  @override
  String get teaserExportPoint2 =>
      'Aŭ konservu ĝin kiel PDF, tekston aŭ JSON, aŭ kunhavigu ĝin al iu ajn apo.';

  @override
  String get teaserExportPoint3 =>
      'Pensado, kodo kaj bildoj venas kune, bele formatitaj.';

  @override
  String get teaserExportDemoFiles => 'Dosieroj';

  @override
  String get teaserGroupTitle => 'Babilu kun pluraj AI-oj samtempe';

  @override
  String get teaserGroupPoint1 =>
      'Aldonu rolulojn kaj modelojn al unu babilo kaj lasu ilin respondi laŭvice.';

  @override
  String get teaserGroupPoint2 =>
      'Miksu modelojn: lokan en via telefono, LM Studio aŭ nuban modelon.';

  @override
  String get teaserGroupPoint3 =>
      'Bonege por duaj opinioj, debatoj, rolludo kaj ideokolektado.';

  @override
  String get teaserGroupDemoQuestion => 'Plej bona urbo por semajnfina vojaĝo?';

  @override
  String get teaserGroupDemoReply1 =>
      'Lisbono: suna, piedirebla, bonega manĝaĵo.';

  @override
  String get teaserGroupDemoReply2 =>
      'Mi elektus Kioton pro temploj kaj ĝardenoj.';

  @override
  String get teaserGroupDemoReply3 =>
      'Ambaŭ bonas. Lisbono estas pli malmultekosta aŭtune.';

  @override
  String get teaserGroupDemoTag => '3 AI-oj, unu babilo';

  @override
  String get newPersonaLabel => 'Nova rolulo';

  @override
  String get personaReorderTitle => 'Reordigi rolulojn';

  @override
  String get personaReorderHelp =>
      'Trenu rolulon por ŝanĝi ĝian lokon sur la hejmekrano.';

  @override
  String get personaReorderButton => 'Reordigi';

  @override
  String get fabChatLabel => 'Babilo';

  @override
  String get fabGroupLabel => 'Grupo';

  @override
  String get groupAutonomousPaused =>
      'Aŭtonomaj respondoj paŭzas. Sendu mesaĝon aŭ tuŝu nomon por daŭrigi.';

  @override
  String get teaserRemoteTitle => 'Uzu la AI de via komputilo de ie ajn';

  @override
  String get teaserRemotePoint1 =>
      'Babilu kun LM Studio, Ollama kaj viaj aliaj serviloj per poŝtelefona reto aŭ iu ajn Wi‑Fi.';

  @override
  String get teaserRemotePoint2 =>
      'La konekto estas ĉifrita, kaj nur via parigita telefono povas eniri. Homoj en la sama Wi‑Fi ne povas legi ĝin.';

  @override
  String get teaserRemotePoint3 =>
      'La relajso plusendas mesaĝojn sen konservi ilin. Parigu unufoje per QR-kodo en LM Mini Connect.';

  @override
  String get teaserRemoteDemoPhone => 'Telefono';

  @override
  String get teaserRemoteDemoRelay => 'Sekura relajso';

  @override
  String get teaserRemoteDemoTag => 'Funkcias for de la hejmo';

  @override
  String get teaserLiveTitle => 'Respondoj daŭras, kiam vi forlasas la apon';

  @override
  String get teaserLivePoint1 =>
      'Ŝanĝu apon aŭ ŝlosu vian telefonon: la respondo plu generiĝas.';

  @override
  String get teaserLivePoint2 =>
      'Sekvu la progreson sur la ŝlosekrano kaj en Dynamic Island.';

  @override
  String get teaserLivePoint3 =>
      'Ricevu sciigon en la momento, kiam la respondo estas preta.';

  @override
  String get teaserLiveDemoWorking => 'LM Mini verkas respondon…';

  @override
  String get teaserLiveDemoDone => 'Respondo preta';

  @override
  String get teaserCompactTitle => 'Neniam atingu la kuntekstlimon';

  @override
  String get teaserCompactPoint1 =>
      'Kiam babilo iĝas tro longa por la modelo, Densigi resumas la pli malnovan parton.';

  @override
  String get teaserCompactPoint2 =>
      'Plu babilu en la sama konversacio sen perdi la fadenon.';

  @override
  String get teaserCompactPoint3 =>
      'Unu tuŝo, kaj la mezurilo denove malleviĝas.';

  @override
  String get teaserCompactDemoSummary =>
      'Resumo de la pli frua babilo: via vojaĝplano, buĝeto kaj datoj.';

  @override
  String get teaserRemoteDemoServer => 'Hejma servilo';

  @override
  String get teaserRemoteDemoQuestion => 'Resumu miajn notojn';

  @override
  String get teaserRemoteDemoAnswer => 'Sendita el la hejmo';

  @override
  String get teaserRemoteDemoBlocked => 'Blokita';

  @override
  String get teaserRemoteDemoEncrypted => 'Ĉifrita';

  @override
  String get teaserRemoteDemoPaired => 'Nur parigita telefono';

  @override
  String get teaserRemoteDemoNotStored => 'Ne konservata';

  @override
  String get teaserLiveDemoIsland => 'Respondas';

  @override
  String get teaserLockTitle => 'Tenu viajn babilojn privataj';

  @override
  String teaserLockPoint1(String method) {
    return 'LM Mini ŝlosiĝas, kiam vi foriras, kaj malfermiĝas per $method aŭ via PIN.';
  }

  @override
  String get teaserLockPoint2 =>
      'Kiu ajn prenas vian telefonon, vidas seruron, ne viajn babilojn.';

  @override
  String get teaserLockPoint3 =>
      'Elektu, kiom baldaŭ ĝi reŝlosiĝas: tuj aŭ post kelkaj minutoj.';

  @override
  String get teaserLockDemoUnlocked => 'Malŝlosita';

  @override
  String get teaserLockDemoFingerprint => 'Fingropremaĵo';

  @override
  String appLockSubtitleBiometric(String method) {
    return 'Postuli $method aŭ PIN post fermo de la apo';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'fingropremaĵo';

  @override
  String get biometricFaceUnlock => 'vizaĝa malŝloso';

  @override
  String get teaserBranchTitle => 'Provu alian vojon sen perdi ĉi tiun';

  @override
  String get teaserBranchPoint1 =>
      'Branĉigu de iu ajn mesaĝo por esplori alian demandon aŭ respondon.';

  @override
  String get teaserBranchPoint2 =>
      'La originala konversacio restas ekzakte tia, kia ĝi estis.';

  @override
  String get teaserBranchPoint3 => 'Ŝanĝu inter branĉoj iam ajn por kompari.';

  @override
  String get teaserBranchDemoQuestion => 'Planu 3-tagan vojaĝon';

  @override
  String get teaserBranchDemoA => 'Branĉo A';

  @override
  String get teaserBranchDemoB => 'Branĉo B';

  @override
  String get teaserBranchDemoReplyA => 'Plaĝaj tagoj en Lisbono';

  @override
  String get teaserBranchDemoReplyB => 'Montmigrado en la Alpoj';

  @override
  String get teaserStatsTitle => 'Vidu, kiel viaj modeloj vere rendimentas';

  @override
  String get teaserStatsPoint1 =>
      'Rapido, tempo ĝis la unua ĵetono kaj ĵetonnombroj por ĉiu modelo, kiun vi uzas.';

  @override
  String get teaserStatsPoint2 =>
      'Rimarku per unu rigardo la plej rapidan modelon en via telefono aŭ komputilo.';

  @override
  String get teaserStatsPoint3 =>
      'Private konservitaj en via konto, do ili sekvas vin al nova aparato.';

  @override
  String get teaserStatsDemoMessages => 'mesaĝoj';

  @override
  String get teaserStatsDemoFirstToken => 'unua ĵetono';

  @override
  String get teaserBackupTitle => 'Sekurkopiu viajn babilojn private';

  @override
  String get teaserBackupPoint1 =>
      'Babiloj estas ĉifrataj en via telefono per via propra pasfrazo antaŭ la alŝuto.';

  @override
  String get teaserBackupPoint2 => 'Eĉ ni ne povas legi ilin.';

  @override
  String get teaserBackupPoint3 =>
      'Restarigu ĉion en nova telefono per via pasfrazo.';

  @override
  String get teaserBackupDemoThis => 'Ĉi tiu telefono';

  @override
  String get teaserBackupDemoNew => 'Nova telefono';

  @override
  String get teaserBackupDemoRestored => 'Babiloj restarigitaj';

  @override
  String get teaserHfTitle => 'Rulu iun ajn modelon el Hugging Face';

  @override
  String get teaserHfPoint1 =>
      'Serĉu inter miloj da GGUF-modeloj. Foliumado estas senpaga.';

  @override
  String get teaserHfPoint2 =>
      'Elektu la grandon, kiu taŭgas por via telefono; ni kontrolas, ĉu ĝi funkcios.';

  @override
  String get teaserHfPoint3 => 'Elŝutu unufoje, poste babilu tute senrete.';

  @override
  String get teaserHfDemoFits => 'Taŭgas';

  @override
  String get teaserHfDemoReady => 'Preta senrete';

  @override
  String get teaserMemoryTitle => 'Babiloj, kiuj memoras vin';

  @override
  String get teaserMemoryPoint1 =>
      'Diru unufoje: vian nomon, vian dieton, la projekton, pri kiu vi laboras.';

  @override
  String get teaserMemoryPoint2 => 'Ĉiu nova babilo jam scias, kio gravas.';

  @override
  String get teaserMemoryPoint3 =>
      'Konservataj en ĉi tiu aparato. Vidu, redaktu aŭ forigu iun ajn memoraĵon.';

  @override
  String get teaserMemoryDemoTell =>
      'Mi estas vegetarano kaj loĝas en Lisbono.';

  @override
  String get teaserMemoryDemoFact1 => 'Vegetarano';

  @override
  String get teaserMemoryDemoFact2 => 'Loĝas en Lisbono';

  @override
  String get teaserMemoryDemoNewChat => 'Nova babilo';

  @override
  String get teaserMemoryDemoAsk => 'Ideoj por la ĉi-vespera manĝo?';

  @override
  String get teaserMemoryDemoReply =>
      'Jen 3 vegetaraj lokoj proksime de vi en Lisbono…';

  @override
  String get chatUnavailable => 'Ĉi tiu babilo ne plu disponeblas.';

  @override
  String get chatUnavailableBack => 'Reen al babiloj';

  @override
  String get connectionSecurity => 'Sekureco de la konekto';

  @override
  String get connectionSecuritySubtitle =>
      'Ĉifrita dum transsendo (HTTPS). Babiloj pasas tra la relajso de LM Mini kaj ne estas fin-al-fine ĉifritaj.';

  @override
  String nudgeProPitch(int count) {
    return 'Pro aldonas $count funkciojn, inkluzive de reta serĉo, memoraĵoj kaj fora aliro al viaj modeloj de ie ajn, ne nur en la hejma Wi-Fi. Ĉio alia restas senpaga.';
  }

  @override
  String get nudgeProPitchShort =>
      'Pro aldonas retan serĉon, memoraĵojn kaj foran aliron al viaj modeloj de ie ajn, ne nur en la hejma Wi-Fi. Ĉio alia restas senpaga.';

  @override
  String nudgeGetProPerMonth(String price) {
    return 'Akiri Pro por $price/monato';
  }

  @override
  String nudgeBilledYearly(String price) {
    return 'Fakturata jare po $price';
  }

  @override
  String get imagePromptStyleTitle => 'Stilo de bildinstrukcioj';

  @override
  String imagePromptStyleHelp(String server) {
    return 'Kiel la AI verkas bildinstrukciojn por $server. Lasu malplena por etikedoj apartigitaj per komoj. Por Flux aŭ Krea provu: one natural English sentence describing the scene.';
  }

  @override
  String get aboutYouTitle => 'Pri vi';

  @override
  String get aboutYouSubtitle => 'Via nomo kaj tio, kion la AI sciu pri vi';

  @override
  String get aboutYouIntro =>
      'Konservata en ĉi tiu aparato kaj sendata kun ĉiu babilo, por ke vi ne devu prezenti vin ĉiufoje.';

  @override
  String get aboutYouNameLabel => 'Via nomo';

  @override
  String get aboutYouNameHint => 'Kiel la AI nomu vin';

  @override
  String get aboutYouAboutLabel => 'Pri vi';

  @override
  String get aboutYouAboutHint =>
      'Ekzemple: kion vi faras, kio plaĉas al vi, kiajn respondojn vi volas.';

  @override
  String get storage => 'Konservejo';

  @override
  String get storageSettingsSubtitle =>
      'Vidu, kio okupas spacon, kaj purigu ĝin';

  @override
  String get storageUsedByApp => 'Uzata de LM Mini en ĉi tiu aparato';

  @override
  String get storageMeasuring => 'Mezurante…';

  @override
  String storageFreeUpTitle(String size) {
    return 'Liberigi $size';
  }

  @override
  String get storageFreeUpBody =>
      'Restaĵoj de forigitaj babiloj, neuzataj dosieroj kaj provizoraj dosieroj. Viaj babiloj, modeloj kaj roluloj restas senŝanĝaj.';

  @override
  String get storageCleanUp => 'Purigi';

  @override
  String storageFreed(String size) {
    return '$size liberigitaj';
  }

  @override
  String get storageAllClean => 'Nenio por purigi';

  @override
  String get storageWhatTakesSpace => 'Kio okupas spacon';

  @override
  String get storageSectionChats => 'Babiloj';

  @override
  String get storageSectionModels => 'Modeloj sur la aparato';

  @override
  String get storageSectionImageModels => 'Bildmodeloj';

  @override
  String get storageSectionVoices => 'Voĉoj';

  @override
  String get storageSectionSpeech => 'Parolrekono';

  @override
  String get storageSectionGeneratedImages => 'Generitaj bildoj';

  @override
  String get storageSectionAttachments => 'Alkroĉitaj dosieroj';

  @override
  String get storageSectionTranscriptions => 'Registraĵoj de transskriboj';

  @override
  String get storageSectionLeftovers => 'Restaĵoj';

  @override
  String get storageSectionTemporary => 'Provizoraj dosieroj';

  @override
  String get storageAboutChats =>
      'Mesaĝoj kaj la fotoj senditaj en ili. Forigo de babilo forigas ĝin el ĉi tiu aparato por ĉiam.';

  @override
  String get storageAboutModels =>
      'AI-modeloj elŝutitaj por funkcii en ĉi tiu aparato. Vi povas elŝuti ilin denove poste.';

  @override
  String get storageAboutImageModels =>
      'Modeloj uzataj por krei bildojn en ĉi tiu aparato. Vi povas elŝuti ilin denove poste.';

  @override
  String get storageAboutVoices =>
      'Voĉpakoj por voĉlegi respondojn. Vi povas elŝuti ilin denove en la voĉagordoj.';

  @override
  String get storageAboutSpeech =>
      'Modeloj, kiuj igas vian parolon teksto. Vi povas elŝuti ilin denove en la voĉagordoj.';

  @override
  String get storageAboutGeneratedImages =>
      'Bildoj kaj videoj kreitaj en viaj babiloj. Forigo de unu forigas la bildon; la babila teksto restas.';

  @override
  String get storageAboutAttachments =>
      'Dokumentoj, kiujn vi alkroĉis al mesaĝoj. La babilo konservas la tekston, kiun ĝi legis el ili.';

  @override
  String get storageAboutTranscriptions =>
      'Sono konservita kun viaj transskriboj. Forigo de unu forigas ankaŭ ĝian transskribon.';

  @override
  String get storageAboutLeftovers =>
      'Datumoj, kiujn nenio en la apo plu uzas. Estas sendanĝere forigi ilin.';

  @override
  String get storageAboutTemporary =>
      'Dosieroj faritaj dum eksportado, voĉlegado de respondoj aŭ raportado de eraroj. Estas sendanĝere forigi ilin.';

  @override
  String get storageItemDeletedChatMessages => 'Mesaĝoj el forigitaj babiloj';

  @override
  String get storageItemUnusedAttachments => 'Dosieroj el forigitaj mesaĝoj';

  @override
  String get storageItemUnusedImages => 'Bildoj ne plu uzataj';

  @override
  String get storageItemModelLeftovers => 'Dosieroj de forigitaj modeloj';

  @override
  String get storageItemExports => 'Eksportitaj babiloj';

  @override
  String get storageItemErrorLogs => 'Erarprotokoloj';

  @override
  String get storageItemSpeechAudio => 'Sono de parolataj respondoj';

  @override
  String get storageItemOtherTemp => 'Aliaj provizoraj dosieroj';

  @override
  String get storageUnfinishedDownload => 'Nefinita elŝuto';

  @override
  String storageMessageCount(int count) {
    return 'Mesaĝoj: $count';
  }

  @override
  String storageFileCount(int count) {
    return 'Dosieroj: $count';
  }

  @override
  String storageItemCount(int count) {
    return 'Eroj: $count';
  }

  @override
  String storageDeleteSelected(String size) {
    return 'Forigi $size';
  }

  @override
  String storageDeleteConfirmTitle(int count) {
    return 'Ĉu forigi $count erojn?';
  }

  @override
  String storageDeleteConfirmBody(String size) {
    return 'Tio liberigas $size. Ĝi ne estas malfarebla.';
  }

  @override
  String get storageEmptySection => 'Nenio ĉi tie';

  @override
  String get premiumStorage => 'Konservejo';

  @override
  String get premiumStorageTagline => 'Vidu kaj liberigu spacon';

  @override
  String get premiumStorageDescription =>
      'Vidu, kiom da spaco okupas viaj babiloj, modeloj, bildoj kaj dosieroj, kaj forigu ĉion aŭ nur tion, kion vi elektas.';

  @override
  String get teaserStorageTitle => 'Sciu, kio plenigas vian aparaton';

  @override
  String get teaserStoragePoint1 =>
      'Vidu la spacon uzatan de babiloj, modeloj, bildoj kaj dosieroj';

  @override
  String get teaserStoragePoint2 =>
      'Purigu restaĵojn kaj provizorajn dosierojn per unu tuŝo';

  @override
  String get teaserStoragePoint3 =>
      'Elektu ekzakte, kion forigi, la plej grandajn unue';

  @override
  String get agentMode => 'Tasko';

  @override
  String get agentModeEnabled =>
      'Taska reĝimo ŝaltita: la modelo planas kaj laboras paŝon post paŝo';

  @override
  String get agentModeDisabled => 'Taska reĝimo malŝaltita';

  @override
  String get agentTaskTitle => 'Tasko';

  @override
  String get agentTasksTitle => 'Taskoj en ĉi tiu babilo';

  @override
  String get agentHint => 'Priskribu taskon…';

  @override
  String get agentWorking => 'Laborante…';

  @override
  String get agentFinished => 'Finita';

  @override
  String get agentStopped => 'Haltigita';

  @override
  String agentBrowserOpening(String site) {
    return 'Malfermante $site';
  }

  @override
  String agentBrowserSearching(String query) {
    return 'Serĉante $query';
  }

  @override
  String agentBrowserClicking(String label) {
    return 'Alklakante $label';
  }

  @override
  String get agentBrowserClickingPlain => 'Alklakante';

  @override
  String agentBrowserTyping(String text) {
    return 'Tajpante $text';
  }

  @override
  String get agentBrowserScrolling => 'Rulumante';

  @override
  String get agentBrowserReading => 'Legante la paĝon';

  @override
  String get agentBrowserTakeOver =>
      'Ĉi tie vi povas mem uzi la paĝon, ekzemple por ensaluti.';

  @override
  String get agentBrowserDone =>
      'La tasko finiĝis. Fermu la retumilon, kiam vi estos preta.';

  @override
  String get agentBrowserOpenExternal => 'Malfermi en via retumilo';

  @override
  String get agentBrowserSmaller => 'Malgrandigi';

  @override
  String get agentBrowserLarger => 'Grandigi';

  @override
  String agentBrowsedPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paĝoj foliumitaj',
      one: '1 paĝo foliumita',
    );
    return '$_temp0';
  }

  @override
  String agentBrowsedActions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agoj',
      one: '1 ago',
    );
    return '$_temp0';
  }

  @override
  String get modelNoToolSupport => 'Ĉi tiu modelo ne subtenas uzon de iloj.';

  @override
  String get serverRunOnDevice => 'Ruli AI sur ĉi tiu aparato';

  @override
  String get serverWorksOffline => 'Funkcias senrete — komputilo ne necesas';

  @override
  String serverWorksOfflineOn(String machine) {
    return 'Funkcias senrete sur ĉi tiu $machine';
  }

  @override
  String serverEngine(String name) {
    return 'Motoro: $name';
  }

  @override
  String get serverOnYourComputer => 'Sur via komputilo';

  @override
  String get serverCantReachComputer => 'Ne eblas atingi vian komputilon';

  @override
  String get serverPairedTapToUse => 'Parigita · tuŝu por uzi';

  @override
  String serverNameVia(String name, String transport) {
    return '$name per $transport';
  }

  @override
  String serverPairedVia(String transport) {
    return 'Parigita per $transport';
  }

  @override
  String serverImageGenPairedVia(String transport) {
    return 'Bildgenerado · parigita per $transport';
  }

  @override
  String get serverMore => 'Pliaj serviloj';

  @override
  String get serverMoreRemoteSubtitle =>
      'Nubaj provizantoj kaj konservitaj telefonaj serviloj';

  @override
  String get serverMoreSubtitle =>
      'Aldoni, alinomi aŭ administri ĉiujn servilojn';

  @override
  String get serverAdd => 'Aldoni servilon';

  @override
  String get serverAddRemoteSubtitle =>
      'Nubaj API-oj — lokaj aplikaĵoj restas ĉe Connect';

  @override
  String get serverTestAll => 'Testi servilojn';

  @override
  String get settingsTranscriptionSubtitle =>
      'Whisper-elŝutoj kaj transskribitaj dosieroj';

  @override
  String get settingsAppleWatchSubtitle =>
      'Rolulojn sur la hejmekrano de la horloĝo, kaj ĉu la respondoj de la asistanto uzas vezikon.';

  @override
  String get settingsSiriShortcuts => 'Siri kaj Shortcuts';

  @override
  String get settingsSiriShortcutsSubtitle =>
      'Voĉa serĉo, voĉa babilo, ekzemplaj Shortcuts kaj la URL-skemo lmmini://.';

  @override
  String get arenaShareSpeedSubtitle =>
      'Nur anonime: aparato + modelo + rapido. Neniuj instrukcioj aŭ respondoj.';

  @override
  String get chatGreetingTitle => 'Saluton!';

  @override
  String get chatGreetingSubtitle => 'Kiel mi povas helpi vin hodiaŭ?';

  @override
  String get starterChatFiles => 'Babili pri dosieroj';

  @override
  String get starterTranslate => 'Traduki';

  @override
  String get starterTranslateSubtitle => 'Algluu tekston kaj konvertu';

  @override
  String get starterTranscribe => 'Transskribi';

  @override
  String get starterTranscribeSubtitle => 'Sono → teksto + demandoj';

  @override
  String get starterNewPersona => 'Nova rolulo';

  @override
  String get starterNewPersonaSubtitle => 'AI-avataro + instrukcio';

  @override
  String get starterCreate => 'Krei';

  @override
  String get starterAudioChat => 'Voĉa babilo';

  @override
  String get starterImagesTitle => 'Bildoj';

  @override
  String get composerAttach => 'Alkroĉi';

  @override
  String get composerPaste => 'Alglui';
}
