// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'LM Mini';

  @override
  String get splashTagline => 'lokal AI-chat';

  @override
  String get homeTitle => 'LM Mini';

  @override
  String get homeSearchHint => 'Søg i samtaler...';

  @override
  String get allConversations => 'Alle samtaler';

  @override
  String get noFoldersTitle => 'Ingen mapper endnu';

  @override
  String get noFoldersSubtitle => 'Opret mapper for at organisere dine chats';

  @override
  String get noConversationsTitle => 'Ingen samtaler endnu';

  @override
  String get noConversationsSubtitle => 'Start en ny chat for at komme i gang';

  @override
  String get newChat => 'Ny chat';

  @override
  String conversationCount(int count) {
    return '$count samtale(r)';
  }

  @override
  String get noModelsAvailable =>
      'Ingen modeller tilgængelige. Tjek din forbindelse til LM Studio.';

  @override
  String get noVisionModelAvailable =>
      'Ingen model med billedforståelse tilgængelig. Indlæs en vision-model i LM Studio.';

  @override
  String get deleteConversationTitle => 'Slet samtale';

  @override
  String get deleteConversationMessage =>
      'Er du sikker på, at du vil slette denne samtale? Handlingen kan ikke fortrydes.';

  @override
  String get renameConversationTitle => 'Omdøb samtale';

  @override
  String get conversationTitleLabel => 'Samtalens titel';

  @override
  String get deleteFolderTitle => 'Slet mappe';

  @override
  String get deleteFolderMessage => 'Samtalerne i mappen bliver ikke slettet.';

  @override
  String get moveToFolderTitle => 'Flyt til mappe';

  @override
  String get noFolder => 'Ingen mappe';

  @override
  String get cancel => 'Annuller';

  @override
  String get delete => 'Slet';

  @override
  String get save => 'Gem';

  @override
  String get close => 'Luk';

  @override
  String get ok => 'OK';

  @override
  String get add => 'Tilføj';

  @override
  String get edit => 'Rediger';

  @override
  String get reset => 'Nulstil';

  @override
  String get retry => 'Prøv igen';

  @override
  String get search => 'Søg';

  @override
  String get copy => 'Kopiér';

  @override
  String get copied => 'Kopieret!';

  @override
  String get copiedToClipboard => 'Kopieret til udklipsholderen';

  @override
  String get dismiss => 'Afvis';

  @override
  String get configure => 'Konfigurer';

  @override
  String get rename => 'Omdøb';

  @override
  String get duplicate => 'Dublér';

  @override
  String get enabled => 'Aktiveret';

  @override
  String get disabled => 'Deaktiveret';

  @override
  String get active => 'Aktiv';

  @override
  String get none => 'Ingen';

  @override
  String get auto => 'Auto';

  @override
  String get custom => 'Tilpasset';

  @override
  String get change => 'Skift';

  @override
  String get chatDefaultTitle => 'Chat';

  @override
  String get searchMessagesTooltip => 'Søg i beskeder';

  @override
  String get chatSettingsMenuItem => 'Chatindstillinger';

  @override
  String get appearanceMenuItem => 'Udseende';

  @override
  String get exportAsPdf => 'Eksportér som PDF';

  @override
  String get exportAsTxt => 'Eksportér som TXT';

  @override
  String get exportAsMarkdown => 'Eksportér som Markdown';

  @override
  String get exportAsJson => 'Eksportér som JSON';

  @override
  String get exportAsObsidian => 'Eksportér til Obsidian';

  @override
  String get copyToClipboard => 'Kopiér til udklipsholder';

  @override
  String get exportAndShare => 'Eksportér og del';

  @override
  String get freeFormats => 'Standard';

  @override
  String get premiumFormats => 'Pro-formater';

  @override
  String get chatExported => 'Chat eksporteret';

  @override
  String get noModelSelectedTitle => 'Ingen model valgt';

  @override
  String get noModelSelectedSubtitle =>
      'Vælg en model i indstillingerne for at begynde at chatte';

  @override
  String get openSettings => 'Åbn indstillinger';

  @override
  String connectionError(String error) {
    return 'Forbindelsesfejl: $error';
  }

  @override
  String get startConversation => 'Hej! Hvad kan jeg hjælpe dig med i dag?';

  @override
  String get typeMessageToBegin =>
      'Vælg et forslag nedenfor, eller skriv en besked for at begynde';

  @override
  String get searchMessagesTitle => 'Søg i beskeder';

  @override
  String get searchQueryHint => 'Skriv søgeord...';

  @override
  String get semanticSearchInfo =>
      'Semantisk søgning bruger AI til at finde relevante beskeder ud fra betydning, ikke kun søgeord.';

  @override
  String get noMessagesToSearch => 'Ingen beskeder at søge i';

  @override
  String get searchResults => 'Søgeresultater';

  @override
  String searchResultsFor(int count, String query) {
    return '$count resultat(er) for \"$query\"';
  }

  @override
  String get noMessagesFound => 'Ingen beskeder fundet';

  @override
  String get tryDifferentSearch => 'Prøv en anden søgning';

  @override
  String get chatCustomizationSaved => 'Chattilpasning gemt';

  @override
  String get noMessagesToExport => 'Ingen beskeder at eksportere';

  @override
  String get exportingChat => 'Eksporterer chat...';

  @override
  String get chatExportedAsPdf => 'Chat eksporteret som PDF';

  @override
  String get chatExportedAsTxt => 'Chat eksporteret som TXT';

  @override
  String exportFailed(String error) {
    return 'Eksport mislykkedes: $error';
  }

  @override
  String get chatSettingsUpdated =>
      'Chatindstillinger opdateret (tilsidesætter globale indstillinger)';

  @override
  String get chatSettingsReset =>
      'Chatindstillinger nulstillet til globale standarder';

  @override
  String get you => 'Dig';

  @override
  String get assistant => 'Assistent';

  @override
  String get yesterday => 'I går';

  @override
  String get showDetails => 'Vis detaljer';

  @override
  String get hideDetails => 'Skjul detaljer';

  @override
  String get settingsTitle => 'Indstillinger';

  @override
  String get settingsAdvancedMode => 'Avanceret';

  @override
  String get settingsAdvancedModeTooltip =>
      'Vis tekniske indstillinger for avancerede brugere';

  @override
  String get serverSection => 'SERVER';

  @override
  String get serverUrlLabel => 'Server-URL';

  @override
  String get serverUrlHint => 'http://localhost:1234';

  @override
  String get testConnectionRequired => 'Test forbindelse (påkrævet)';

  @override
  String get testConnection => 'Test forbindelse';

  @override
  String get modelsSection => 'MODELLER';

  @override
  String get modelSelection => 'Modelvalg';

  @override
  String get noModelSelected => 'Ingen model valgt';

  @override
  String get modelParameters => 'Modelparametre';

  @override
  String get modelParametersSubtitle => 'Temperatur, tokens, straffe';

  @override
  String get modelParametersHelpTooltip => 'Hvad disse indstillinger betyder';

  @override
  String get modelParametersHelpTitle => 'Kort guide';

  @override
  String get modelParametersHelpIntro =>
      'Enkle tips til hver indstilling. Behold standardværdierne, hvis du er i tvivl — du kan altid ændre dem senere. Nogle indstillinger vises kun for din nuværende AI-udbyder.';

  @override
  String get topKHelp =>
      'Hvor mange ordvalg AI\'en overvejer. Lavere = sikrere og mere forudsigeligt; 0 = ingen grænse.';

  @override
  String get reasoningHelp =>
      'Slår tænketilstand til eller fra for ræsonnerende modeller. Fra = hurtigere svar uden tankeforløb; Til (eller et niveau) beder modellen om at tænke trin for trin. Ikke alle ræsonnerende modeller kan slå tænkning fra.';

  @override
  String get reasoningHelpShort =>
      'Slår tænkning til eller fra. Ikke alle modeller understøtter Fra.';

  @override
  String get systemPrompts => 'Personaer og systemprompts';

  @override
  String get defaultPrompt => 'Standardprompt';

  @override
  String get appearanceSection => 'UDSEENDE';

  @override
  String get appearance => 'Udseende';

  @override
  String get appearanceSubtitle => 'Tema, baggrunde, avatarer';

  @override
  String get supportSection => 'SUPPORT';

  @override
  String get rateApp => 'Bedøm LM Mini';

  @override
  String get rateAppSubtitle =>
      'Glad for appen? Skriv en anmeldelse i App Store ⭐';

  @override
  String get hfBrowseTitle => 'Download fra Hugging Face';

  @override
  String get hfBrowseSubtitle =>
      'Gennemse GGUF-modeller — ingen API-nøgle nødvendig';

  @override
  String get hfBrowseTab => 'Gennemse';

  @override
  String get hfPasteTab => 'Indsæt link';

  @override
  String get hfSearchHint => 'Søg i GGUF-modeller…';

  @override
  String get hfLoadingModels => 'Søger på Hugging Face…';

  @override
  String get hfNoModelsFound => 'Ingen modeller fundet';

  @override
  String get hfNoModelsHint =>
      'Prøv et andet søgeord, eller slå LM Studio-filteret fra.';

  @override
  String get hfLmStudioFilter => 'LM Studio-kompatibel';

  @override
  String get hfLmStudioFilterHint =>
      'Kun modeller, som Hugging Face angiver fungerer med LM Studio';

  @override
  String get hfChatModelsFilter => 'Chatmodeller';

  @override
  String get hfChatBadge => 'Chat';

  @override
  String get hfLmStudioBadge => 'LM Studio';

  @override
  String get hfPasteUrlHint => 'https://huggingface.co/owner/repo';

  @override
  String get hfModelInfo => 'Modelinfo';

  @override
  String hfDownloadsCount(String count) {
    return '$count downloads';
  }

  @override
  String hfLikesCount(String count) {
    return '$count likes';
  }

  @override
  String hfPipelineTag(String tag) {
    return 'Opgave: $tag';
  }

  @override
  String hfBaseModel(String model) {
    return 'Basismodel: $model';
  }

  @override
  String hfLicense(String license) {
    return 'Licens: $license';
  }

  @override
  String get hfTagsSection => 'Tags';

  @override
  String get hfQuantPickerHint =>
      'Lavere kvantisering = mindre fil. Q4_K_M er en god balance på de fleste enheder.';

  @override
  String get hfBackToModels => 'Tilbage til modeller';

  @override
  String hfGgufFilesCount(int count) {
    return '$count GGUF-fil(er) tilgængelige';
  }

  @override
  String get hfDownloadInBackground =>
      'Download startet — følg status med den svævende knap. Du kan fortsætte med at browse eller lukke panelet.';

  @override
  String get hfQuantPickerHintLmStudio =>
      'Kvantiseringer oplyst af din LM Studio-server. Vælg en for at downloade den til serveren.';

  @override
  String get hfDownloadDefaultQuant => 'Download';

  @override
  String hfDownloadFailed(String error) {
    return 'Kunne ikke starte download: $error';
  }

  @override
  String get hfPasteInstructions =>
      'Indsæt en Hugging Face-repo-URL, eller skriv owner/repo. Derefter vælger du en kvantisering.';

  @override
  String get hfPasteInstructionsLmStudio =>
      'Indsæt en Hugging Face-URL, owner/repo eller et LM Studio-model-id.';

  @override
  String get hfPasteLabel => 'Repository';

  @override
  String get hfInvalidRepo =>
      'Angiv en gyldig Hugging Face-URL eller owner/repo.';

  @override
  String get hfRecommended => 'Anbefalet';

  @override
  String get reviewPromptTitle => 'Er du glad for LM Mini?';

  @override
  String get reviewPromptMessage =>
      'Du har haft nogle gode chats! Vil du give en hurtig bedømmelse i Play Store?';

  @override
  String get reviewPromptRate => 'Bedøm nu';

  @override
  String get reviewPromptLater => 'Måske senere';

  @override
  String get buyMeACoffee => 'Giv en kop kaffe';

  @override
  String get buyMeACoffeeSubtitle =>
      'Hjælp med at holde AI\'en koffeineret! 🤖';

  @override
  String get featureRequests => 'Support / funktionsønsker';

  @override
  String get featureRequestsSubtitle =>
      'Stem på funktioner, eller indsend dine idéer';

  @override
  String get dataSection => 'DATA';

  @override
  String get exportAllChats => 'Eksportér alle chats';

  @override
  String get exportAllChatsSubtitle => 'Download alle samtaler som en ZIP-fil';

  @override
  String get importChats => 'Importér chats';

  @override
  String get importChatsSubtitle =>
      'Importér chateksporter fra LM Studio (.md eller .zip)';

  @override
  String importSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats importeret',
      one: '1 chat importeret',
    );
    return '$_temp0';
  }

  @override
  String get importFailed => 'Import mislykkedes';

  @override
  String importPartial(int imported, int skipped) {
    return '$imported importeret, $skipped sprunget over';
  }

  @override
  String get importing => 'Importerer...';

  @override
  String get advancedSection => 'AVANCEREDE FUNKTIONER';

  @override
  String get showRuntimeInfo => 'Vis runtime-info';

  @override
  String get showRuntimeInfoSubtitle => 'Vis modelarkitektur og runtime';

  @override
  String get embeddingModel => 'Embedding-model';

  @override
  String get enableSemanticSearch => 'Aktivér semantisk søgning';

  @override
  String get enableSemanticSearchSubtitle =>
      'Find relevante beskeder ved hjælp af embeddings';

  @override
  String get toolCalling => 'Værktøjskald';

  @override
  String get toolCallingEnabled => 'Værktøjskald aktiveret';

  @override
  String get toolCallingDisabled => 'Værktøjskald deaktiveret';

  @override
  String get legalSection => 'JURIDISK';

  @override
  String get privacyPolicy => 'Privatlivspolitik';

  @override
  String get privacyPolicySubtitle => 'Chats bliver på dine enheder';

  @override
  String get termsOfService => 'Servicevilkår';

  @override
  String get termsOfServiceSubtitle => 'Vilkår og betingelser';

  @override
  String get appName => 'LM Mini';

  @override
  String get appTagline =>
      'En AI i lommen og ledsagerapp til LM Studio, Ollama og oMLX';

  @override
  String get couldNotOpenLink => 'Kunne ikke åbne linket';

  @override
  String get apiToken => 'API-token og USB';

  @override
  String get tokenConfigured => 'Token konfigureret';

  @override
  String get optionalAuthentication => 'Valgfri godkendelse';

  @override
  String get apiTokenLabel => 'API-token';

  @override
  String get apiTokenHint => 'Indtast dit LM Studio API-token';

  @override
  String get apiTokenHelp =>
      'Hvis din LM Studio-server kræver godkendelse, skal du indtaste dit API-token her. Det er valgfrit og kun nødvendigt, hvis du har aktiveret godkendelse i LM Studios indstillinger.';

  @override
  String get apiTokenInfo =>
      'LM Studio 0.4.0+ understøtter API-godkendelse. Aktivér det i LM Studio > Settings > Security.';

  @override
  String get actionRequired => '- Handling påkrævet';

  @override
  String get idleTtl => 'Inaktivitets-TTL';

  @override
  String get idleTtlDefault => 'Bruger LM Studios standard (60 min)';

  @override
  String idleTtlMinutes(int value) {
    return 'Frigives automatisk efter $value minutters inaktivitet';
  }

  @override
  String idleTtlHoursMinutes(int hours, int mins) {
    return 'Frigives automatisk efter $hours t $mins min inaktivitet';
  }

  @override
  String get lmStudioDefault => 'LM Studio-standard';

  @override
  String get fiveMinutes => '5 minutter';

  @override
  String get fifteenMinutes => '15 minutter';

  @override
  String get thirtyMinutes => '30 minutter';

  @override
  String get oneHour => '1 time';

  @override
  String get twoHours => '2 timer';

  @override
  String connectionSuccess(int count) {
    return 'Forbundet! $count modeller indlæst';
  }

  @override
  String get connectionFailed => 'Forbindelse mislykkedes';

  @override
  String get troubleshootingSteps => 'Fejlfindingstrin:';

  @override
  String get troubleshootStep1 => 'Sørg for, at LM Studio kører';

  @override
  String get troubleshootStep2 => 'Åbn fanen Developer (⚙️-ikonet) i LM Studio';

  @override
  String get troubleshootStep3 => 'Slå \"Serve on Local Network\" til';

  @override
  String get troubleshootStep4 =>
      'Tjek, at serverporten passer (standard: 1234)';

  @override
  String troubleshootStep5(String ip) {
    return 'Brug din IP til lokal forbindelse, f.eks. $ip';
  }

  @override
  String get lmStudioSettings => 'LM Studio-indstillinger';

  @override
  String get serveOnLocalNetworkHelp =>
      'Kontakten \"Serve on Local Network\" skal være slået til (vist i orange/grøn) på fanen Developer i LM Studio.';

  @override
  String get networkConnections => 'Netværksforbindelser:';

  @override
  String get networkConnectionsTips =>
      '• Erstat \"localhost\" med din computers IP-adresse\n• Sørg for, at begge enheder er på samme netværk\n• Tjek firewallindstillingerne for port 1234';

  @override
  String get noConversationsToExport => 'Ingen samtaler at eksportere';

  @override
  String exportingConversations(int count) {
    return 'Eksporterer $count samtale(r)...';
  }

  @override
  String exportSuccess(int count) {
    return '$count samtale(r) eksporteret';
  }

  @override
  String get languageSection => 'SPROG';

  @override
  String get language => 'Sprog';

  @override
  String get languageSubtitle => 'Vælg dit foretrukne sprog';

  @override
  String get systemDefault => 'Systemstandard';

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
  String get toolsCallingTitle => 'Værktøjskald';

  @override
  String get toolCallingSection => 'VÆRKTØJSKALD';

  @override
  String get enableToolCallingAndMcps => 'Aktivér værktøjskald og MCP\'er';

  @override
  String get enableToolCallingSubtitle =>
      'Lad AI\'en søge på nettet og kalde MCP\'er';

  @override
  String get builtInToolsSection => 'INDBYGGEDE VÆRKTØJER';

  @override
  String get builtInToolsInfo =>
      'Værktøjer, som appen kører lokalt, når AI\'en beder om dem';

  @override
  String get webSearch => 'Websøgning';

  @override
  String get webSearchUsingSearxng => 'Bruger SearXNG';

  @override
  String get webSearchDisabled =>
      'Deaktiveret (konfigurer SearXNG, eller opgrader til Pro)';

  @override
  String get integratedMcpsSection => 'INTEGREREDE MCP\'er';

  @override
  String get integratedMcpsInfo =>
      'Brug MCP\'er, du allerede har sat op i LM Studio. Tilføj blot deres navne fra din mcp.json her.';

  @override
  String get integratedMcpsAuthRequired =>
      'Integrerede MCP\'er kræver, at godkendelse er aktiveret i LM Studio, og at der er angivet et API-token i Indstillinger → API-token.';

  @override
  String get requiresApiToken => 'Kræver API-token';

  @override
  String get setApiTokenTooltip =>
      'Angiv et API-token i Indstillinger for at aktivere';

  @override
  String get noIntegratedMcps => 'Ingen integrerede MCP\'er konfigureret';

  @override
  String get addManually => 'Tilføj manuelt';

  @override
  String get importMcpJson => 'Importér mcp.json';

  @override
  String get ephemeralMcpsSection => 'MIDLERTIDIGE MCP\'er';

  @override
  String get ephemeralMcpsInfo =>
      'HTTP MCP-servere, der sendes med hver anmodning. Kræver \"Allow per-request MCPs\" i LM Studio.';

  @override
  String get requiresPerRequestMcps =>
      'Kræver: Developer → Server Settings → Allow per-request MCPs';

  @override
  String get noEphemeralMcps => 'Ingen midlertidige MCP\'er konfigureret';

  @override
  String get addHttpMcpServer => 'Tilføj HTTP MCP-server';

  @override
  String get browseExampleMcps => 'Gennemse eksempler på MCP-servere';

  @override
  String get addIntegratedMcpTitle => 'Tilføj MCP';

  @override
  String get editIntegratedMcpTitle => 'Rediger MCP';

  @override
  String get addIntegratedMcpInfo =>
      'Kopiér navnet fra LM Studios mcp.json, og indsæt det her. Hvis du f.eks. ser en nøgle med navnet playwright, skal du skrive playwright.';

  @override
  String get mcpNameLabel => 'Navn fra mcp.json';

  @override
  String get mcpNameHint => 'playwright';

  @override
  String get mcpNameHelper =>
      'Kun bogstaver, tal og bindestreger — brug web-search, ikke web_search.';

  @override
  String get exampleMcpJsonEntry => '💡 Eksempel på post i mcp.json:';

  @override
  String get nameIsRequired => 'Navn er påkrævet';

  @override
  String get mcpNameInvalidChars =>
      'Brug bindestreger i stedet for understregninger (LM Studio accepterer ikke navne som web_search).';

  @override
  String get mcpNameAlreadyExists => 'Den MCP er allerede tilføjet';

  @override
  String addedMcp(String name) {
    return '$name tilføjet';
  }

  @override
  String updatedMcp(String name) {
    return '$name opdateret';
  }

  @override
  String get editMcpTooltip => 'Rediger navn';

  @override
  String get unlimitedToolCalls => 'Ubegrænsede værktøjskald';

  @override
  String get unlimitedToolCallsSubtitle =>
      'Fjern grænsen på 10 kald for integrerede og midlertidige MCP\'er (påvirker ikke Pro-søgning)';

  @override
  String get unlimitedToolCallsOn => 'Ingen grænse for antal MCP-værktøjskald';

  @override
  String get unlimitedToolCallsOff => 'Begrænset til 10 værktøjskald i træk';

  @override
  String get structuredOutput => 'Struktureret output';

  @override
  String get structuredOutputSubtitle => 'Gennemtving JSON-svarformat';

  @override
  String get reasoningMode => 'Ræsonnementstilstand';

  @override
  String get reasoningOff => 'Fra';

  @override
  String get reasoningLow => 'Lav';

  @override
  String get reasoningMedium => 'Mellem';

  @override
  String get reasoningHigh => 'Høj';

  @override
  String get reasoningOn => 'Til';

  @override
  String get reasoningDescOff => 'Intet tankeforløb';

  @override
  String get reasoningDescLow => 'Minimalt ræsonnement';

  @override
  String get reasoningDescMedium => 'Afbalanceret ræsonnement';

  @override
  String get reasoningDescHigh => 'Detaljeret ræsonnement';

  @override
  String get reasoningDescOn => 'Fuldt tankeforløb';

  @override
  String get helpSection => 'HJÆLP';

  @override
  String get toolCallingGuide => 'Guide til værktøjskald';

  @override
  String get toolCallingGuideSubtitle => 'Lær, hvordan værktøjer fungerer';

  @override
  String get searxngSetupGuide => 'Guide til opsætning af SearXNG';

  @override
  String get searxngSetupGuideSubtitle => 'Sæt din egen søgeserver op';

  @override
  String get webSearchConfig => 'Konfiguration af websøgning';

  @override
  String get howWebSearchWorks => '💡 Sådan fungerer websøgning';

  @override
  String get howWebSearchWorksSteps =>
      '1. AI\'en vurderer, at den har brug for aktuel info\n2. Appen søger med Premium-søgning eller SearXNG\n3. Resultaterne sendes tilbage til AI\'en\n4. AI\'en sammenfatter et svar';

  @override
  String get searchResultsLabel => 'Søgeresultater: ';

  @override
  String get webSearchDisabledWarning =>
      'Websøgning deaktiveret. Konfigurer SearXNG, eller opgrader til Pro.';

  @override
  String get searxngUrlOptional => 'SearXNG-URL (valgfri)';

  @override
  String get searxngUrlLabel => 'SearXNG-URL';

  @override
  String get searxngUrlHint => 'http://localhost:8888';

  @override
  String get quickSetupDocker => '🐳 Hurtig opsætning med Docker:';

  @override
  String get dockerCommand => 'docker run -d -p 8888:8080 searxng/searxng';

  @override
  String get mcpBadge => 'MCP';

  @override
  String get mcpResultBadge => 'MCP-resultat';

  @override
  String get webSearchSourcesTitle => 'Kilder';

  @override
  String get toolBadge => 'Værktøj';

  @override
  String get resultBadge => 'Resultat';

  @override
  String get failedToLoadImage => 'Kunne ikke indlæse billedet';

  @override
  String get thinking => 'Tænker';

  @override
  String get think => 'Tænk';

  @override
  String thoughtFor(String duration) {
    return 'Tænkte i $duration';
  }

  @override
  String get performanceStats => 'Ydelsesstatistik';

  @override
  String get regenerate => 'Generér igen';

  @override
  String get editMessage => 'Rediger besked';

  @override
  String get editMessageHint => 'Rediger din besked...';

  @override
  String get saveAndRegenerate => 'Gem og generér igen';

  @override
  String get deleteMessage => 'Slet besked';

  @override
  String get deleteMessageConfirm =>
      'Er du sikker på, at du vil slette denne besked?';

  @override
  String get mcpCallTitle => 'MCP-kald';

  @override
  String get mcpResultTitle => 'MCP-resultat';

  @override
  String get toolCallTitle => 'Værktøjskald';

  @override
  String get toolResultTitle => 'Værktøjsresultat';

  @override
  String get attachFile => 'Vedhæft fil';

  @override
  String get photoLibrary => 'Fotobibliotek';

  @override
  String get attachImagesForVision => 'Vedhæft billeder til billedanalyse';

  @override
  String get requiresVisionModel => 'Kræver en model med billedforståelse';

  @override
  String get takePhoto => 'Tag billede';

  @override
  String get captureImageWithCamera => 'Tag et billede med kameraet';

  @override
  String get imageFromFiles => 'Billede fra Arkiver';

  @override
  String get pickImageFromFilesApp => 'Vælg et billede fra appen Arkiver';

  @override
  String get attachDocuments => 'Dokumenter';

  @override
  String get attachDocumentsSubtitle =>
      'PDF, Markdown, Excel (.xlsx), CSV, tekst, kode og mere';

  @override
  String get textFileTxt => 'Tekstfil (.txt)';

  @override
  String get attachPlainText => 'Vedhæft dokumenter med ren tekst';

  @override
  String get csvFileCsv => 'CSV-fil (.csv)';

  @override
  String get attachSpreadsheetData => 'Vedhæft regnearksdata';

  @override
  String get pdfDocumentPdf => 'PDF-dokument (.pdf)';

  @override
  String get attachPdfDocuments => 'Vedhæft PDF-dokumenter';

  @override
  String get mcpLabel => 'MCP:';

  @override
  String get typeMessageHint => 'Skriv en besked...';

  @override
  String get attachFilesTooltip => 'Vedhæft filer';

  @override
  String get customizeChat => 'Tilpas chat';

  @override
  String get overrideGlobalAppearance =>
      'Tilsidesæt de globale udseendeindstillinger for denne chat';

  @override
  String get background => 'Baggrund';

  @override
  String get userAvatar => 'Brugeravatar';

  @override
  String get assistantAvatar => 'Assistentavatar';

  @override
  String get colorsSection => 'Farver';

  @override
  String get userBubble => 'Brugerboble';

  @override
  String get userText => 'Brugertekst';

  @override
  String get assistantBubble => 'Assistentboble';

  @override
  String get assistantText => 'Assistenttekst';

  @override
  String get darkOverlay => 'Dæmp baggrundsbillede';

  @override
  String get darkOverlayDescription =>
      'Hvor mørkt baggrundsbilledet bag din chat skal være';

  @override
  String get usingGlobal => 'Bruger global';

  @override
  String get useGlobal => 'Brug global';

  @override
  String get setCustom => 'Vælg tilpasset';

  @override
  String get customColor => 'Tilpasset farve';

  @override
  String get defaultThemeColor => 'Temaets standardfarve';

  @override
  String get resetToDefault => 'Nulstil til standard';

  @override
  String get pickAColor => 'Vælg en farve';

  @override
  String get chatSettingsTitle => 'Chatindstillinger';

  @override
  String get overrideGlobalSettings =>
      'Tilsidesæt globale indstillinger kun for denne chat';

  @override
  String get resetAll => 'Nulstil alt';

  @override
  String get modelOverride => 'Model';

  @override
  String get noneSelected => 'Ingen valgt';

  @override
  String get systemPromptOverride => 'Persona';

  @override
  String get saved => 'Gemt';

  @override
  String get noSavedPromptsInfo =>
      'Ingen gemte personaer. Gå til Indstillinger → Personaer for at oprette nogle.';

  @override
  String get selectSavedPromptHint => 'Vælg en persona...';

  @override
  String get enterCustomPromptHint => 'Skriv en tilpasset personaprompt...';

  @override
  String get personaShareMemoriesLabel => 'Del minder';

  @override
  String get personaShareMemoriesSubtitle =>
      'Når slået fra, modtager eller lærer denne persona ikke minder i chats';

  @override
  String get webSearchOffForThisChat => 'Fra kun for denne chat';

  @override
  String get reasoningOffForThisChat => 'Fra kun for denne chat';

  @override
  String get temperatureOverride => 'Temperatur';

  @override
  String get maxTokensOverride => 'Maks. tokens';

  @override
  String get topPOverride => 'Top P';

  @override
  String get topKOverride => 'Top K';

  @override
  String get minPOverride => 'Min P';

  @override
  String get repeatPenaltyOverride => 'Gentagelsesstraf';

  @override
  String get contextLengthOverride => 'Kontekstlængde';

  @override
  String get systemPromptsTitle => 'Personaer og systemprompts';

  @override
  String get addSystemPromptTooltip => 'Tilføj prompt eller persona';

  @override
  String get systemPromptsInfoText =>
      'Opret og administrer systemprompts. Knyt dem til bestemte modeller, eller brug dem globalt. Vælg en for at gøre den aktiv.';

  @override
  String get savedPromptsSection => 'GEMTE PROMPTS';

  @override
  String get addSystemPrompt => 'Tilføj systemprompt';

  @override
  String get newPrompt => 'Ny prompt eller persona';

  @override
  String get noPromptSet => 'Ingen prompt angivet';

  @override
  String get editSystemPrompt => 'Rediger systemprompt';

  @override
  String get newSystemPrompt => 'Ny prompt eller persona';

  @override
  String get promptNameLabel => 'Promptnavn';

  @override
  String get promptNameHint => 'f.eks. Kodeassistent, Kreativ skribent...';

  @override
  String get systemPromptLabel => 'Systemprompt';

  @override
  String get systemPromptEditorHint => 'Du er en hjælpsom assistent, der...';

  @override
  String get bindToModels => 'Knyt til bestemte modeller';

  @override
  String get bindToModelsSubtitle =>
      'Begræns denne prompt til bestemte modeller. Når den ikke er knyttet, er den tilgængelig for alle modeller.';

  @override
  String get noModelsLoaded =>
      'Ingen modeller indlæst. Opret forbindelse til LM Studio, og indlæs modeller for at knytte denne prompt.';

  @override
  String get templatesSection => 'SKABELONER';

  @override
  String get pleaseEnterPromptName => 'Angiv et navn til denne prompt';

  @override
  String get pleaseEnterPromptContent => 'Angiv promptens indhold';

  @override
  String get deleteSystemPromptTitle => 'Slet systemprompt?';

  @override
  String deleteSystemPromptMessage(String name) {
    return 'Er du sikker på, at du vil slette \"$name\"? Dette kan ikke fortrydes.';
  }

  @override
  String get templateCodeAssistant => 'Kodeassistent';

  @override
  String get templateCreativeWriter => 'Kreativ skribent';

  @override
  String get templateConciseExpert => 'Kortfattet ekspert';

  @override
  String get templateResearcher => 'Researcher';

  @override
  String get templateTutor => 'Underviser';

  @override
  String get templateTechnicalWriter => 'Teknisk skribent';

  @override
  String get downloadProgress => 'Downloadstatus';

  @override
  String get progressLabel => 'Status';

  @override
  String get speedLabel => 'Hastighed';

  @override
  String get etaLabel => 'Resttid';

  @override
  String get statusLabel => 'Status';

  @override
  String get notAvailable => 'I/T';

  @override
  String get calculating => 'Beregner...';

  @override
  String get moveToFolderPopup => 'Flyt til mappe';

  @override
  String contextInfo(String used, String total) {
    return 'Kontekst: $used / $total';
  }

  @override
  String get hideAvatars => 'Skjul avatarer';

  @override
  String get hideAvatarsSubtitle => 'Fjern avatarikoner fra chatbeskeder';

  @override
  String get autoScroll => 'Rul automatisk';

  @override
  String get autoScrollSubtitle =>
      'Rul til bunden, når der kommer nye beskeder';

  @override
  String get editMcpServer => 'Rediger MCP-server';

  @override
  String get addMcpServer => 'Tilføj MCP-server';

  @override
  String get serverLabelRequired => 'Servernavn *';

  @override
  String get serverLabelHint => 'f.eks. huggingface, tiktoken';

  @override
  String get serverLabelHelper => 'Et navn til at identificere denne server';

  @override
  String get serverUrlRequired => 'Server-URL *';

  @override
  String get serverUrlMcpHint => 'https://huggingface.co/mcp';

  @override
  String get serverUrlHelper => 'MCP-serverens HTTP/HTTPS-URL';

  @override
  String get authorizationOptional => 'API-nøgle (valgfri)';

  @override
  String get authorizationHint => 'hf_xxxxxxxx eller Bearer hf_xxxxxxxx';

  @override
  String get authorizationHelper =>
      'Sendes som Authorization-header til denne MCP. Indsæt et råt token (Bearer tilføjes) eller en fuld headerværdi.';

  @override
  String get additionalHeaders => 'Yderligere headere';

  @override
  String get additionalHeadersHint => 'X-Custom-Header: value';

  @override
  String get additionalHeadersHelper =>
      'Én header pr. linje (navn: værdi).\nAPI-nøgle / Authorization angives ovenfor.';

  @override
  String get labelAndUrlRequired => 'Navn og URL er påkrævet';

  @override
  String get urlMustStartWithHttp =>
      'URL\'en skal starte med http:// eller https://';

  @override
  String get mcpServerUpdated => 'MCP-server opdateret';

  @override
  String get mcpServerAdded => 'MCP-server tilføjet';

  @override
  String get importMcpJsonTitle => 'Importér mcp.json';

  @override
  String get pasteMcpJsonContent => 'Indsæt indholdet af din mcp.json';

  @override
  String get mcpJsonLocation =>
      'Find den her: ~/.lmstudio/config/mcp.json\nEller i LM Studio: Developer → MCP Settings → Open config';

  @override
  String get mcpJsonContentLabel => 'Indhold af mcp.json';

  @override
  String get mcpJsonContentHelper => 'Indsæt hele indholdet af mcp.json-filen';

  @override
  String get parseJson => 'Fortolk JSON';

  @override
  String foundMcpServers(int count) {
    return 'Fandt $count MCP-server(e):';
  }

  @override
  String get hasAuthHeaders => 'Har godkendelsesheadere';

  @override
  String importSelected(int count) {
    return 'Importér $count valgte';
  }

  @override
  String get pleasePasteMcpJson => 'Indsæt indholdet af din mcp.json';

  @override
  String get noMcpServersFound => 'Ingen mcpServers fundet i JSON';

  @override
  String get exampleMcpServers => 'Eksempler på MCP-servere';

  @override
  String get gitMcpInfo =>
      'Disse bruger GitMCP til at levere dokumentation fra GitHub-repos';

  @override
  String get browseMoreGitMcp => 'Se flere på gitmcp.io';

  @override
  String get fileNotFound => 'Filen blev ikke fundet';

  @override
  String get openWithExternalApp => 'Åbn med ekstern app';

  @override
  String get previewNotAvailable => 'Forhåndsvisning ikke tilgængelig';

  @override
  String get voiceMode => 'Stemmetilstand';

  @override
  String get voiceSettings => 'Stemmeindstillinger';

  @override
  String get voiceSettingsSubtitle =>
      'Tekst-til-tale, stemmeinput og stemmetilstand';

  @override
  String get voiceSection => 'Stemme';

  @override
  String get voiceStatus => 'Status';

  @override
  String get voiceTtsEngine => 'Tekst-til-tale-motor';

  @override
  String get voiceSttEngine => 'Talegenkendelsesmotor';

  @override
  String get voiceAvailable => 'Tilgængelig';

  @override
  String get voiceUnavailable => 'Ikke tilgængelig';

  @override
  String get voiceTtsSettings => 'Tekst-til-tale';

  @override
  String get voiceSttSettings => 'Tale-til-tekst';

  @override
  String get voiceSttProvider => 'Udbyder af talegenkendelse';

  @override
  String get voiceSttProviderSystem => 'Systemets tale';

  @override
  String get voiceSttProviderSystemSubtitle =>
      'Apple Speech på iOS, Google Speech på Android';

  @override
  String get voiceSttProviderWhisper => 'Whisper på enheden';

  @override
  String get voiceSttProviderWhisperSubtitle =>
      'Offline sherpa-onnx Whisper — mere præcis og fungerer ens på alle platforme';

  @override
  String get voiceWhisperModelNotDownloaded => 'Whisper-model ikke downloadet';

  @override
  String get voiceWhisperModelReady => 'Whisper-model klar';

  @override
  String get voiceWhisperModelSize =>
      'Vælg en størrelse — større modeller transskriberer mere præcist';

  @override
  String get voiceWhisperDownloadButton => 'Download';

  @override
  String get voiceWhisperDownloading => 'Downloader Whisper-model…';

  @override
  String get voiceWhisperDownloadStarting => 'Starter download…';

  @override
  String get voiceWhisperDownloadFailed => 'Download mislykkedes';

  @override
  String get voiceWhisperDeleteModel => 'Slet den valgte Whisper-model';

  @override
  String get voiceWhisperDeleteTitle => 'Slet Whisper-model?';

  @override
  String get voiceWhisperDeleteMessage =>
      'Dette fjerner den valgte model fra enhedens lager. Talegenkendelse på enheden falder tilbage til systemets tale, indtil du downloader en Whisper-model igen.';

  @override
  String get voiceWhisperDeleteConfirm => 'Slet';

  @override
  String get voiceWhisperFallback =>
      'Falder tilbage til systemets tale, hvis modellen ikke er downloadet';

  @override
  String get voiceWhisperBiggerBetterTitle => 'Hvorfor større modeller?';

  @override
  String get voiceWhisperBiggerBetterBody =>
      'Større Whisper-modeller giver som regel mere præcise transskriptioner — især ved accenter, svag lyd, baggrundsstøj og sjældne ord. De kræver også mere lagerplads og kører langsommere på din enhed.\n\nTiny er fin til kort, tydelig tale. Base eller Small passer bedre til længere filer. Large v3 Turbo er den hurtigste/mindste af de store modeller (beskåret Large v3). Fuld Large v3 er den mest præcise, men også den tungeste.';

  @override
  String get voiceWhisperUseModel => 'Brug';

  @override
  String get voiceWhisperSelected => 'Valgt';

  @override
  String get voiceWhisperDownloaded => 'Downloadet';

  @override
  String get audioSetupTitle => 'Konfigurer stemme og lyd';

  @override
  String get audioSetupMessage =>
      'Stemmechat kræver, at assistenten kan tale højt. Download en stemme for den mest naturlige lyd, eller brug telefonens indbyggede stemmer — ingen download nødvendig.';

  @override
  String get audioSetupWhisperStatus => 'Whisper-talegenkendelse';

  @override
  String get audioSetupKokoroStatus => 'Kokoro neural stemme';

  @override
  String get audioSetupStatusReady => 'Klar';

  @override
  String get audioSetupStatusMissing => 'Ikke downloadet';

  @override
  String get audioSetupOnDeviceButton => 'Download Kokoro-stemme';

  @override
  String get audioSetupOnDeviceSubtitle =>
      'Kokoro neural TTS · ca. 300 MB · fungerer offline';

  @override
  String get audioSetupSystemButton => 'Brug systemets tale';

  @override
  String get audioSetupSystemSubtitle =>
      'Indbygget STT og TTS — ingen download nødvendig';

  @override
  String get audioSetupConfigureButton => 'Stemmeindstillinger';

  @override
  String get audioSetupNotNow => 'Ikke nu';

  @override
  String get audioSetupDownloadingWhisper => 'Downloader Whisper…';

  @override
  String get audioSetupDownloadingKokoro => 'Downloader Kokoro…';

  @override
  String get audioSetupDownloadComplete => 'Modeller klar';

  @override
  String get audioSetupContinueButton => 'Fortsæt';

  @override
  String get voiceModeSettings => 'Stemmetilstand';

  @override
  String get voiceAutoRead => 'Læs svar op automatisk';

  @override
  String get voiceAutoReadSubtitle =>
      'Læs automatisk nye assistentbeskeder højt';

  @override
  String get voiceSpeechRate => 'Talehastighed';

  @override
  String get voicePitch => 'Tonehøjde';

  @override
  String get voiceLanguage => 'Stemmesprog';

  @override
  String get voiceLanguageSubtitle => 'Sprog for talte svar (tekst-til-tale)';

  @override
  String get voiceSttLanguage => 'Genkendelsessprog';

  @override
  String get voiceSttLanguageSubtitle =>
      'Bruges til tekstmikrofonen og stemmeopkald. Kan være et andet end sproget for talte svar.';

  @override
  String get voiceSelection => 'Stemmevalg';

  @override
  String get voiceDefault => 'Standard';

  @override
  String get voiceTestVoice => 'Test stemme';

  @override
  String get voiceTestVoiceSubtitle =>
      'Afspil en prøve for at høre de aktuelle stemmeindstillinger';

  @override
  String get voiceTestPhrase => 'Hej! Sådan lyder jeg nu.';

  @override
  String get voiceTestProgressInitializing => 'Starter TTS-motor…';

  @override
  String get voiceTestProgressGenerating => 'Genererer tale…';

  @override
  String get voiceTestProgressPreparing => 'Forbereder afspilning…';

  @override
  String get voiceTestProgressPlaying => 'Afspiller prøve…';

  @override
  String get voiceTestProgressConnecting =>
      'Opretter forbindelse til fjernstemme…';

  @override
  String get voiceTestProgressComplete => 'Færdig';

  @override
  String get voiceKokoroEngineReady =>
      'Motoren er klar — testen starter hurtigt';

  @override
  String get voiceKokoroEngineWarming => 'Varmer motoren på enheden op…';

  @override
  String get voiceAutoSend => 'Send automatisk efter tale';

  @override
  String get voiceAutoSendSubtitle =>
      'Send automatisk beskeden, når talegenkendelsen slutter';

  @override
  String get voiceSttPauseFor => 'Stilhed før afsendelse';

  @override
  String get voiceSttPauseForSubtitle =>
      'Sekunders stilhed, efter du holder op med at tale, før din besked sendes. Det er uafhængigt af iOS\' grænser for mikrofonsessioner (bidder på ca. 15 s, håndteres automatisk).';

  @override
  String get voiceSttListenFor => 'Maksimal lyttetid';

  @override
  String get voiceSttListenForSubtitle =>
      'Fast grænse pr. mikrofonsession, før appen åbner mikrofonen igen. På iOS skifter Apple også session ca. hvert 15. sekund under lang tale.';

  @override
  String voiceSttSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get voiceContinuousConversation => 'Løbende samtale';

  @override
  String get voiceContinuousConversationSubtitle =>
      'Begynd automatisk at lytte, når svaret er læst højt';

  @override
  String get voiceTapToSpeak => 'Tryk for at tale';

  @override
  String get voiceListening => 'Lytter…';

  @override
  String get voiceThinking => 'Et øjeblik…';

  @override
  String get voiceResponding => 'Svarer…';

  @override
  String get voiceSpeaking => 'Taler…';

  @override
  String get voiceConvoHintIdle => 'Tryk på cirklen for at begynde at tale';

  @override
  String get voiceConvoHintListening => 'Jeg lytter — tag dig bare tid';

  @override
  String get voiceConvoHintStarting => 'Gør mikrofonen klar…';

  @override
  String get voiceConvoHintProcessing => 'Tænker…';

  @override
  String get voiceConvoHintSpeaking => '';

  @override
  String get voiceNotAvailable =>
      'Talegenkendelse er ikke tilgængelig på denne enhed';

  @override
  String get voiceStartRecording => 'Start stemmeinput';

  @override
  String get voiceStopRecording => 'Stop optagelse';

  @override
  String get voiceDiscardRecording => 'Kassér';

  @override
  String get voiceSelectLanguage => 'Vælg sprog';

  @override
  String get voiceSelectVoice => 'Vælg stemme';

  @override
  String get voiceNoVoicesAvailable =>
      'Ingen stemmer tilgængelige for dette sprog';

  @override
  String get voiceAboutTitle => 'Om stemmetilstand';

  @override
  String get voiceAboutDescription =>
      'Stemmetilstand kan bruge telefonens indbyggede stemmer eller en downloadet stemme på denne enhed. Lytning kan bruge indbygget genkendelse eller en offlinemodel, du downloader. Talen bliver på denne enhed — intet sendes til eksterne servere.';

  @override
  String get voiceExitMode => 'Skift til tastatur';

  @override
  String get voiceTtsProvider => 'TTS-udbyder';

  @override
  String get voiceTtsProviderNative => 'Enhed (indbygget)';

  @override
  String get voiceTtsProviderNativeSubtitle =>
      'Bruger systemets indbyggede stemmer — fungerer offline';

  @override
  String get voiceTtsProviderKokoro => 'Downloadet stemme';

  @override
  String get voiceTtsProviderKokoroSubtitle =>
      'Naturlige stemmer, der kører på denne enhed';

  @override
  String get voiceTtsProviderKokoroRemote => 'Kokoro (PC)';

  @override
  String get voiceTtsProviderKokoroRemoteSubtitle =>
      'Kør Kokoro på din pc for hurtigere tale i højere kvalitet';

  @override
  String get voiceTtsProviderElevenLabs => 'ElevenLabs';

  @override
  String get voiceTtsProviderElevenLabsSubtitle =>
      'Pro · din API-nøgle · cloudstemmer';

  @override
  String get voiceTtsElevenLabs => 'ElevenLabs';

  @override
  String get voiceTtsElevenLabsHint =>
      'Din nøgle · stemmer fra dit ElevenLabs-bibliotek';

  @override
  String get voiceElevenLabsApiKey => 'ElevenLabs API-nøgle';

  @override
  String get voiceElevenLabsApiKeyHint =>
      'Indsæt din xi-api-key fra elevenlabs.io';

  @override
  String get voiceElevenLabsTestKey => 'Tjek nøgle';

  @override
  String get voiceElevenLabsKeyInvalid =>
      'Nøglen blev ikke accepteret. Tjek den på elevenlabs.io.';

  @override
  String get voiceElevenLabsKeyNetwork =>
      'Kunne ikke nå ElevenLabs. Tjek din forbindelse.';

  @override
  String get voiceElevenLabsKeyQuota => 'Denne nøgle har opbrugt sin kvote.';

  @override
  String get voiceElevenLabsKeyUnknown =>
      'Kunne ikke bekræfte nøglen. Prøv igen.';

  @override
  String get voiceElevenLabsPrivacy =>
      'Svarteksten sendes til ElevenLabs med din nøgle. LM Mini gemmer kun nøglen på denne enhed.';

  @override
  String get voiceElevenLabsModel => 'ElevenLabs-model';

  @override
  String get voiceElevenLabsVoice => 'ElevenLabs-stemme';

  @override
  String get voiceElevenLabsNoVoices =>
      'Ingen stemmer på denne konto. Tilføj først stemmer i ElevenLabs-biblioteket.';

  @override
  String get voiceElevenLabsChangeKey => 'Skift nøgle';

  @override
  String get voiceElevenLabsRemoveKey => 'Fjern nøgle';

  @override
  String get voiceElevenLabsReady => 'Forbundet til ElevenLabs';

  @override
  String get voiceElevenLabsNoKey => 'Tilføj din ElevenLabs API-nøgle';

  @override
  String get personaElevenLabsVoiceLabel => 'ElevenLabs-stemme';

  @override
  String get personaElevenLabsVoiceGlobal => 'Brug global ElevenLabs-stemme';

  @override
  String get personaElevenLabsVoicePickerTitle => 'ElevenLabs-stemme';

  @override
  String get personaElevenLabsVoiceAddKey =>
      'Tilføj en API-nøgle i Stemmeindstillinger for at vælge en ElevenLabs-stemme';

  @override
  String get premiumElevenLabsTts => 'ElevenLabs-stemmer';

  @override
  String get premiumElevenLabsTtsTagline => 'Neural TTS med egen nøgle';

  @override
  String get premiumElevenLabsTtsDescription =>
      'Medbring din ElevenLabs API-nøgle, og tildel studiestemmer til personaer. Stemmechat, automatisk oplæsning og højtlæsning bruger samme motor.';

  @override
  String get voiceTtsProviderGrok => 'Grok';

  @override
  String get voiceTtsProviderGrokSubtitle =>
      'Pro · din xAI API-nøgle · cloudstemmer';

  @override
  String get voiceTtsGrok => 'Grok';

  @override
  String get voiceTtsGrokHint => 'Din nøgle · Grok-stemmer fra xAI';

  @override
  String get voiceGrokApiKey => 'xAI API-nøgle';

  @override
  String get voiceGrokApiKeyHint => 'Indsæt din API-nøgle fra console.x.ai';

  @override
  String get voiceGrokTestKey => 'Tjek nøgle';

  @override
  String get voiceGrokKeyInvalid =>
      'Nøglen blev ikke accepteret. Tjek den på console.x.ai.';

  @override
  String get voiceGrokKeyNetwork => 'Kunne ikke nå xAI. Tjek din forbindelse.';

  @override
  String get voiceGrokKeyQuota => 'Denne nøgle har opbrugt sin kvote.';

  @override
  String get voiceGrokKeyUnknown => 'Kunne ikke bekræfte nøglen. Prøv igen.';

  @override
  String get voiceGrokPrivacy =>
      'Svarteksten sendes til xAI med din nøgle. LM Mini gemmer kun nøglen på denne enhed.';

  @override
  String get voiceGrokVoice => 'Grok-stemme';

  @override
  String get voiceGrokNoVoices =>
      'Ingen Grok-stemmer tilgængelige. Tjek din nøgle, og prøv igen.';

  @override
  String get voiceGrokChangeKey => 'Skift nøgle';

  @override
  String get voiceGrokRemoveKey => 'Fjern nøgle';

  @override
  String get voiceGrokReady => 'Forbundet til Grok';

  @override
  String get voiceGrokNoKey => 'Tilføj din xAI API-nøgle';

  @override
  String get personaGrokVoiceLabel => 'Grok-stemme';

  @override
  String get personaGrokVoiceGlobal => 'Brug global Grok-stemme';

  @override
  String get personaGrokVoicePickerTitle => 'Grok-stemme';

  @override
  String get personaGrokVoiceAddKey =>
      'Tilføj en API-nøgle i Stemmeindstillinger for at vælge en Grok-stemme';

  @override
  String get personaVoiceSection => 'Stemme';

  @override
  String get personaVoiceProviderLabel => 'Udbyder';

  @override
  String get personaVoiceProviderKokoro => 'Kokoro';

  @override
  String get personaVoiceProviderGlobal => 'Brug globale stemmeindstillinger';

  @override
  String get personaVoiceConfigureInSettings =>
      'Konfigurer under Indstillinger → Stemme';

  @override
  String get premiumGrokTts => 'Grok-stemmer';

  @override
  String get premiumGrokTtsTagline => 'Neural TTS med egen nøgle';

  @override
  String get premiumGrokTtsDescription =>
      'Medbring din xAI API-nøgle, og tildel Grok-stemmer til personaer. Stemmechat, automatisk oplæsning og højtlæsning bruger samme motor.';

  @override
  String get voiceRemoteKokoroConnected => 'Forbundet til Kokoro på pc';

  @override
  String get voiceRemoteKokoroNotFound =>
      'Kokoro TTS blev ikke fundet på pc\'en';

  @override
  String get voiceRemoteKokoroRequiresConnect =>
      'Kræver Del med telefon på din Mac (eller LM Mini Connect på Windows/Linux)';

  @override
  String get voiceKokoroVoice => 'Kokoro-stemme';

  @override
  String get voiceKokoroSpeed => 'Talehastighed';

  @override
  String get voiceKokoroModelReady => 'Kokoro-model klar';

  @override
  String get voiceKokoroModelReadySubtitle => 'Den downloadede stemme er klar';

  @override
  String get voiceKokoroModelNotDownloaded => 'Kokoro-model ikke downloadet';

  @override
  String get voiceKokoroModelSize =>
      'Download påkrævet (fælles pakke på ~400 MB)';

  @override
  String get voiceKokoroDownloading => 'Downloader Kokoro-model…';

  @override
  String get voiceKokoroDownloadStarting => 'Starter download…';

  @override
  String get voiceKokoroDownloadButton => 'Download';

  @override
  String get voiceKokoroDownloadFailed =>
      'Download mislykkedes. Tryk for at prøve igen.';

  @override
  String get voiceKokoroFallback =>
      'Falder tilbage til den indbyggede stemme, hvis Kokoro-modellen ikke er downloadet';

  @override
  String get voiceKokoroDeleteModel => 'Slet Kokoro-model';

  @override
  String get voiceKokoroDeleteTitle => 'Slet Kokoro-model?';

  @override
  String get voiceKokoroDeleteMessage =>
      'Dette fjerner alle downloadede TTS-sprogpakker. Du kan downloade dem igen senere.';

  @override
  String get voiceKokoroDeleteConfirm => 'Slet';

  @override
  String get voiceTtsLanguagePacksHint =>
      'Engelsk, spansk, fransk og kinesisk deler én Kokoro-download (~400 MB). Tysk og russisk bruger mindre Piper-stemmer (~34 MB hver).';

  @override
  String get voiceTtsLanguagePacks => 'Stemmepakker';

  @override
  String get voiceTtsLanguagePacksSubtitleNone =>
      'Download et sprog for at tale på denne enhed';

  @override
  String voiceTtsLanguagePacksSubtitleReady(int ready, int total) {
    return '$ready af $total sprog klar';
  }

  @override
  String voiceTtsLanguagePacksSubtitleDownloading(String name) {
    return 'Downloader $name…';
  }

  @override
  String voiceTtsSharedPackSize(int size) {
    return 'Kokoro · fælles download · ~$size MB';
  }

  @override
  String voiceTtsPiperPackSize(int size) {
    return 'Piper-stemme · mindre download · ~$size MB';
  }

  @override
  String get voiceTtsSharedPackDeleteMessage =>
      'Dette fjerner den fælles download, som engelsk, spansk, fransk og kinesisk bruger. Du kan downloade den igen senere.';

  @override
  String get connecting => 'Opretter forbindelse...';

  @override
  String get saveAndTestConnection => 'Gem og test forbindelse';

  @override
  String connectedTo(String provider) {
    return '✅ Forbundet til $provider';
  }

  @override
  String connectionToFailed(String provider) {
    return '❌ Forbindelsen til $provider mislykkedes — tjek din API-nøgle';
  }

  @override
  String errorGeneric(String error) {
    return '❌ Fejl: $error';
  }

  @override
  String get provider => 'Udbyder';

  @override
  String cloudApiKeyLabel(String provider) {
    return '$provider API-nøgle';
  }

  @override
  String get enterApiKeyHint => 'Indtast din API-nøgle…';

  @override
  String getApiKey(String provider) {
    return 'Få $provider API-nøgle';
  }

  @override
  String get baseUrl => 'Basis-URL';

  @override
  String get customBaseUrlOptional => 'Tilpasset basis-URL (valgfri)';

  @override
  String get accountSection => 'KONTO';

  @override
  String get signIn => 'Log ind';

  @override
  String get signInSubtitle => 'Log ind for at aktivere cloudbackup';

  @override
  String get cloudServicesUnavailable => 'Cloudtjenester ikke tilgængelige';

  @override
  String signedInVia(String method) {
    return 'Logget ind via $method';
  }

  @override
  String get lmMiniProSection => 'LM MINI PRO';

  @override
  String get proActive => 'Pro aktiv';

  @override
  String get allPremiumUnlocked => 'Alle premiumfunktioner låst op';

  @override
  String get upgradeToPro => 'Opgrader til Pro';

  @override
  String get unlockPremiumFeatures =>
      'Lås op for alle premiumfunktioner nedenfor';

  @override
  String get proBadge => 'PRO';

  @override
  String get proFeatureTag => 'Pro-funktion';

  @override
  String get betaBadge => 'BETA';

  @override
  String get imageGeneration => 'Billedgenerering';

  @override
  String get generatedImagesLibrary => 'Genererede billeder';

  @override
  String get generatedImagesGallery => 'Galleri';

  @override
  String get generatedImagesShowInChat => 'Vis i chat';

  @override
  String get generatedImagesLibrarySubtitle => 'Se, åbn i chat eller slet';

  @override
  String get generatedImagesLibraryEmpty => 'Ingen genererede billeder endnu';

  @override
  String get generatedImagesLibraryEmptyHint =>
      'Billeder, du genererer i chatten, gemmes her.';

  @override
  String get generatedImagesSelect => 'Vælg';

  @override
  String get generatedImagesCancelSelect => 'Færdig';

  @override
  String generatedImagesDeleteN(int count) {
    return 'Slet $count';
  }

  @override
  String get generatedImagesDeleteConfirmTitle => 'Slet billeder?';

  @override
  String generatedImagesDeleteConfirmBody(int count) {
    return '$count billede(r) fjernes fra denne enhed. Chatbeskederne bliver.';
  }

  @override
  String get generatedImagesOpenChat => 'Åbn i chat';

  @override
  String get saveToPhotos => 'Gem i Fotos';

  @override
  String get savedToPhotos => 'Gemt i Fotos';

  @override
  String get couldNotSaveToPhotos => 'Kunne ikke gemme filen.';

  @override
  String get share => 'Del';

  @override
  String get generatedImagesMissingFile => 'Filen mangler';

  @override
  String get generatedImagesOrphan => 'Ikke knyttet til en chat';

  @override
  String get generatedImagesPrompt => 'Prompt';

  @override
  String get generatedImagesNegativePrompt => 'Negativ prompt';

  @override
  String get generatedImagesDetails => 'Genereringsdetaljer';

  @override
  String get generatedImagesNoPrompt => 'Ingen prompt gemt';

  @override
  String get generatedImagesChatUnavailable =>
      'Denne chat er ikke længere tilgængelig';

  @override
  String get generatedImagesVideo => 'Video';

  @override
  String imageGenEnabled(String url) {
    return 'Aktiveret — $url';
  }

  @override
  String get imageGenNotConfigured => 'Aktiveret — ikke konfigureret';

  @override
  String get cloudBackup => 'Cloudbackup';

  @override
  String get encryptedBackupRestore => 'Krypteret backup og gendannelse';

  @override
  String get e2eBanner =>
      'End-to-end-krypteret — din adgangssætning forlader aldrig denne enhed';

  @override
  String get analytics => 'Statistik';

  @override
  String get analyticsSubtitle => 'Forbrugstal, tokens og modelindsigt';

  @override
  String get memory => 'Minder';

  @override
  String memoryItemCount(int count) {
    return '$count elementer • Bevares på tværs af chats';
  }

  @override
  String get premiumWebSearch => 'Premium-websøgning';

  @override
  String get premiumWebSearchSubtitle =>
      'Øjeblikkelig søgning — SearXNG ikke nødvendig';

  @override
  String get urlReader => 'URL-læser';

  @override
  String get urlReaderSubtitle => 'Læs og opsummér enhver webside';

  @override
  String get conversationBranching => 'Samtaleforgrening';

  @override
  String get conversationBranchingSubtitle =>
      'Forgren samtaler fra enhver besked';

  @override
  String get cloudBackupPro => 'Cloudbackup';

  @override
  String get cloudBackupProSubtitle =>
      'Krypteret backup og gendannelse i skyen';

  @override
  String get analyticsDashboard => 'Statistikoversigt';

  @override
  String get analyticsDashboardSubtitle =>
      'Forbrugstal, tokens og modelindsigt';

  @override
  String get cloudApiProviders => 'Cloud-API-udbydere';

  @override
  String get cloudApiProvidersSubtitle => 'Mistral, DeepSeek og flere';

  @override
  String get addProviderLabel => 'Tilføj udbyder';

  @override
  String get noCloudProvidersTitle => 'Ingen cloududbydere';

  @override
  String get noCloudProvidersSubtitle =>
      'Tryk på + for at tilføje en cloud-API-udbyder.\nBrug dine egne API-nøgler til Groq, DeepSeek og flere.';

  @override
  String get editProviderTitle => 'Rediger udbyder';

  @override
  String get addCloudProviderTitle => 'Tilføj cloududbyder';

  @override
  String get providerLabel => 'Udbyder';

  @override
  String get apiKeyLabel => 'API-nøgle';

  @override
  String get pasteLabel => 'Indsæt';

  @override
  String get baseUrlRequiredLabel => 'Basis-URL (påkrævet)';

  @override
  String get customBaseUrlOptionalLabel => 'Tilpasset basis-URL (valgfri)';

  @override
  String get advancedLabel => 'Avanceret';

  @override
  String get fetchingLabel => 'Henter...';

  @override
  String get fetchAvailableModelsLabel => 'Hent tilgængelige modeller';

  @override
  String get availableModelsLabel => 'Tilgængelige modeller:';

  @override
  String get suggestedModelsLabel => 'Foreslåede modeller:';

  @override
  String get modelIdLabel => 'Model-id';

  @override
  String get disableCloudProviderSubtitle =>
      'Deaktiver for at beholde konfigurationen uden at bruge den';

  @override
  String get setAsActiveProviderLabel => 'Vælg som aktiv udbyder';

  @override
  String get deactivateLabel => 'Deaktiver';

  @override
  String get switchedBackToLocalLmStudio =>
      'Skiftet tilbage til lokal LM Studio';

  @override
  String get saveChangesLabel => 'Gem ændringer';

  @override
  String get enterDisplayNameError => 'Angiv et visningsnavn';

  @override
  String get enterApiKeyError => 'Angiv en API-nøgle';

  @override
  String get enterBaseUrlError =>
      'Angiv en basis-URL til den tilpassede udbyder';

  @override
  String get enterApiKeyFirst => 'Angiv først en API-nøgle';

  @override
  String failedToFetchModels(String error) {
    return 'Kunne ikke hente modeller: $error';
  }

  @override
  String get deleteProviderTitle => 'Slet udbyder?';

  @override
  String deleteProviderMessage(String name) {
    return 'Fjern \"$name\" og dens API-nøgle?';
  }

  @override
  String deleteFirstPartyOpenAiServerMessage(String name) {
    return 'Fjern \"$name\" fra denne enhed?\n\nDu kan ikke længere tilføje denne server fra listen. For at oprette forbindelse igen skal du tilføje A.I Compatible API og sætte basis-URL\'en til https://api.openai.com.';
  }

  @override
  String activeProviderSet(String name) {
    return '$name valgt som aktiv udbyder';
  }

  @override
  String get memoryPro => 'Minder';

  @override
  String get memoryProSubtitle => 'Varige minder på tværs af samtaler';

  @override
  String get richExportShare => 'Avanceret eksport og deling';

  @override
  String get richExportShareSubtitle =>
      'Eksportér til Obsidian, Noter, Notion og flere';

  @override
  String autoUnloadAfter(String value) {
    return 'Frigives automatisk efter $value';
  }

  @override
  String get subscriptionRestore => 'Gendan';

  @override
  String get subscriptionTerms => 'Vilkår';

  @override
  String get subscriptionPrivacy => 'Privatliv';

  @override
  String get secureYourAccount => 'Beskyt din konto';

  @override
  String get signInWithApple => 'Log ind med Apple';

  @override
  String get signInWithGoogle => 'Log ind med Google';

  @override
  String get subscriptionSecured => 'Dit abonnement er sikret';

  @override
  String get packagesNotAvailable => 'Pakkerne er ikke tilgængelige endnu.';

  @override
  String get welcomeToPro => '🎉 Velkommen til LM Mini Pro!';

  @override
  String get subscriptionRestored => '✅ Abonnement gendannet!';

  @override
  String get noActiveSubscription => 'Intet aktivt abonnement fundet.';

  @override
  String get accountLinked => '✅ Konto tilknyttet!';

  @override
  String get account => 'Konto';

  @override
  String get createAccount => 'Opret konto';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Adgangskode';

  @override
  String get forgotPassword => 'Glemt adgangskode?';

  @override
  String get forgotPasswordNeedEmail =>
      'Indtast først din e-mailadresse, og tryk derefter på Glemt adgangskode.';

  @override
  String get forgotPasswordSent =>
      'Hvis der findes en konto med den e-mail, har vi sendt et nulstillingslink. Tjek din indbakke.';

  @override
  String get forgotPasswordFailed =>
      'Kunne ikke sende en nulstillingsmail. Prøv igen.';

  @override
  String get verificationEmailSent => 'Bekræftelsesmail sendt!';

  @override
  String failedToSend(String error) {
    return 'Kunne ikke sende: $error';
  }

  @override
  String get cloudBackupEnabled =>
      'Aktiveret — din konto understøtter krypterede backups';

  @override
  String get endToEndEncryption => 'End-to-end-kryptering';

  @override
  String get e2eSubtitle =>
      'Backups krypteres med din adgangssætning — vi kan ikke læse dem';

  @override
  String get upgradeForCloudBackup =>
      'Opgrader til Pro for at aktivere krypterede cloudbackups';

  @override
  String get signOut => 'Log ud';

  @override
  String get signOutConfirm => 'Log ud?';

  @override
  String get signedOut => 'Logget ud.';

  @override
  String get goToAccount => 'Gå til Konto';

  @override
  String get firebaseNotConfigured => 'Firebase er ikke konfigureret.';

  @override
  String get refresh => 'Opdater';

  @override
  String get createBackup => 'Opret backup';

  @override
  String get encryptBackupSubtitle =>
      'Kryptér og sikkerhedskopiér alle samtaler';

  @override
  String get backUpNow => 'Sikkerhedskopiér nu';

  @override
  String get yourBackups => 'DINE BACKUPS';

  @override
  String get e2eBackupBanner => 'End-to-end-krypteret. ';

  @override
  String get e2eBackupDetail =>
      'Dine backups krypteres med din adgangssætning, før de forlader denne enhed. Vi kan ikke læse dine data.';

  @override
  String get exportingData => 'Eksporterer data...';

  @override
  String get preparing => 'Forbereder...';

  @override
  String get encrypting => 'Krypterer...';

  @override
  String get uploading => 'Uploader...';

  @override
  String get savingMetadata => 'Gemmer metadata...';

  @override
  String get done => 'Færdig!';

  @override
  String get noBackupsYet => 'Ingen backups endnu';

  @override
  String get createFirstBackup => 'Opret din første krypterede backup ovenfor';

  @override
  String get encrypted => 'Krypteret';

  @override
  String get restore => 'Gendan';

  @override
  String get encryptionPassphraseLabel => 'Krypteringsadgangssætning';

  @override
  String get enterStrongPassphrase => 'Indtast en stærk adgangssætning';

  @override
  String get confirmPassphraseLabel => 'Bekræft adgangssætning';

  @override
  String get passphraseRememberWarning =>
      'Husk denne adgangssætning! Hvis du mister den, kan dine backups ikke gendannes. Vi gemmer den ingen steder.';

  @override
  String get passphraseRestoreHint =>
      'Indtast den samme adgangssætning, som du brugte, da du oprettede denne backup.';

  @override
  String get minCharsRequired => 'Mindst 4 tegn påkrævet.';

  @override
  String get passphrasesDoNotMatch => 'Adgangssætningerne er ikke ens.';

  @override
  String get encryptAndBackUp => 'Kryptér og sikkerhedskopiér';

  @override
  String get decryptAndRestore => 'Dekryptér og gendan';

  @override
  String get encryptionPassphrase => 'Krypteringsadgangssætning';

  @override
  String get savedPassphrasePrompt =>
      'Du har en gemt adgangssætning fra en tidligere backup. Vil du bruge den samme eller angive en ny adgangssætning?';

  @override
  String get newPassphrase => 'Ny adgangssætning';

  @override
  String get useSame => 'Brug samme';

  @override
  String get setEncryptionPassphrase => 'Angiv krypteringsadgangssætning';

  @override
  String get choosePassphraseBackup =>
      'Vælg en adgangssætning til at kryptere denne backup. Du skal bruge den for at gendanne på en hvilken som helst enhed.';

  @override
  String get choosePassphraseDetail =>
      'Vælg en adgangssætning til at kryptere din backup. Adgangssætningen bliver på din enhed — vi ser den aldrig. Du skal bruge den for at gendanne.';

  @override
  String backupFailed(String error) {
    return 'Backup mislykkedes: $error';
  }

  @override
  String get restoreBackupConfirm => 'Gendan backup?';

  @override
  String get restoreWarning =>
      'Dette ERSTATTER alle dine nuværende samtaler, beskeder og mapper med dataene fra denne backup.\n\nDette kan ikke fortrydes.';

  @override
  String get continueAction => 'Fortsæt';

  @override
  String get enterPassphrase => 'Indtast adgangssætning';

  @override
  String get passphraseDecryptHint =>
      'Denne backup er end-to-end-krypteret. Indtast den adgangssætning, du brugte, da du oprettede den.';

  @override
  String get wrongPassphrase =>
      'Forkert adgangssætning eller beskadiget backup.';

  @override
  String restoreFailed(String error) {
    return 'Gendannelse mislykkedes: $error';
  }

  @override
  String get deleteBackupConfirm => 'Slet backup?';

  @override
  String get deleteBackupWarning =>
      'Dette sletter denne krypterede cloudbackup permanent. Dette kan ikke fortrydes.';

  @override
  String get backupDeleted => 'Backup slettet.';

  @override
  String deleteFailed(String error) {
    return 'Sletning mislykkedes: $error';
  }

  @override
  String get overview => 'OVERBLIK';

  @override
  String get messages => 'Beskeder';

  @override
  String get conversations => 'Samtaler';

  @override
  String get totalTokens => 'Tokens i alt';

  @override
  String get avgResponse => 'Gns. svartid';

  @override
  String get modelUsage => 'MODELFORBRUG';

  @override
  String get noModelUsageData =>
      'Ingen data om modelforbrug endnu.\nBegynd at chatte for at se statistik her.';

  @override
  String get analyticsSync =>
      'Statistik synkroniseres med din konto og nulstilles, hvis du logger ud.';

  @override
  String get clearAllMemories => 'Ryd alle minder';

  @override
  String get memoryOn => 'Til';

  @override
  String get memoryOff => 'Fra';

  @override
  String get memoryInfoText =>
      'Minder indsættes i systemprompten, så LLM\'en husker dig på tværs af samtaler.';

  @override
  String get noMemoriesYet => 'Ingen minder endnu';

  @override
  String noMemoriesInCategory(String category) {
    return 'Ingen minder i $category';
  }

  @override
  String get memoryTapToAdd =>
      'Tryk på + for at tilføje et nyt minde, eller vælg en anden kategori.';

  @override
  String get memoryAddHint =>
      'Tilføj fakta om dig selv, som AI\'en skal huske på tværs af alle samtaler.';

  @override
  String get addMemory => 'Tilføj minde';

  @override
  String get category => 'Kategori';

  @override
  String get editMemory => 'Rediger minde';

  @override
  String get deleteMemory => 'Slet minde';

  @override
  String removeMemoryConfirm(String content) {
    return 'Fjern dette minde?\n\n\"$content\"';
  }

  @override
  String get clearAllMemoriesTitle => 'Ryd alle minder';

  @override
  String clearAllMemoriesConfirm(int count) {
    return 'Dette sletter alle $count minder permanent. Dette kan ikke fortrydes.';
  }

  @override
  String get clearAll => 'Ryd alle';

  @override
  String get justNow => 'lige nu';

  @override
  String get categoryPersonal => 'Personligt';

  @override
  String get categoryPreferences => 'Præferencer';

  @override
  String get categoryLifestyle => 'Livsstil';

  @override
  String get categoryEmotional => 'Følelser';

  @override
  String get categoryTechnical => 'Teknisk';

  @override
  String get categoryWork => 'Arbejde';

  @override
  String get categoryGeneral => 'Generelt';

  @override
  String get categoryAll => 'Alle';

  @override
  String get modelManagement => 'Modeladministration';

  @override
  String get downloadNewModel => 'Download ny model';

  @override
  String get refreshModels => 'Opdater modeller';

  @override
  String get tapToSelect => 'Tryk for at vælge';

  @override
  String modelSelected(String name) {
    return 'Valgt: $name';
  }

  @override
  String get unloadModelTooltip => 'Frigiv model fra hukommelsen';

  @override
  String get modelInfoTooltip => 'Modelinfo';

  @override
  String get loadedBadge => 'INDLÆST';

  @override
  String get visionBadge => 'Vision';

  @override
  String get toolsBadge => 'Værktøjer';

  @override
  String get selectedModel => 'Valgt model';

  @override
  String get unloading => 'Frigiver...';

  @override
  String get unload => 'Frigiv';

  @override
  String get loaded => 'Indlæst';

  @override
  String get loadModel => 'Indlæs model';

  @override
  String get enterModelIdOrUrl =>
      'Indtast et model-id eller en HuggingFace-URL:';

  @override
  String get modelIdHint => 'microsoft/phi-4';

  @override
  String get modelIdHelper => 'Model-id eller https://huggingface.co/...';

  @override
  String get huggingFaceDetected =>
      'HuggingFace-URL registreret - du skal vælge en kvantisering';

  @override
  String get starting => 'Starter...';

  @override
  String get download => 'Download';

  @override
  String get selectQuantization => 'Vælg kvantisering';

  @override
  String get loadingQuantizations => 'Indlæser kvantiseringer...';

  @override
  String get error => 'Fejl';

  @override
  String fetchQuantizationsFailed(String error) {
    return 'Kunne ikke hente kvantiseringer: $error';
  }

  @override
  String get checkLmStudioRunning => 'Tjek, om LM Studio kører';

  @override
  String get couldNotReachLmStudio => 'LM Mini kunne ikke nå din server.';

  @override
  String get couldNotLoadQuantizations => 'Kunne ikke indlæse kvantiseringer.';

  @override
  String get couldNotStartDownload => 'Kunne ikke starte download.';

  @override
  String get noQuantizations => 'Ingen kvantiseringer';

  @override
  String get noGgufFiles => 'Ingen GGUF-filer fundet i dette repository';

  @override
  String foundQuantizations(int count) {
    return 'Fandt $count GGUF-kvantisering(er)';
  }

  @override
  String get unknown => 'ukendt';

  @override
  String downloadingModel(String quantization) {
    return 'Downloader model med $quantization-kvantisering...';
  }

  @override
  String get modelAlreadyDownloaded => 'Modellen er allerede downloadet';

  @override
  String downloadFailed(String error) {
    return 'Download mislykkedes: $error';
  }

  @override
  String get enterModelIdentifier => 'Indtast et model-id eller en URL';

  @override
  String get modelAlreadyLoaded => 'Model allerede indlæst';

  @override
  String get currentlyLoaded => 'Indlæst lige nu:';

  @override
  String loadAlongsideWarning(String name) {
    return 'Hvis \"$name\" indlæses ved siden af eksisterende model(ler), bruges der ekstra hukommelse.';
  }

  @override
  String get unloadAllAndLoad => 'Frigiv alle og indlæs';

  @override
  String get swap => 'Byt';

  @override
  String get loadAlongside => 'Indlæs ved siden af';

  @override
  String get loadParamsConflictTitle => 'Indlæsningsindstillingerne afviger';

  @override
  String loadParamsConflictBody(String name) {
    return '\"$name\" er allerede indlæst i LM Studio med andre indstillinger end LM Minis konfiguration for modelindlæsning. Genindlæsning kan tage et minut og bruge ekstra hukommelse.';
  }

  @override
  String get loadParamsConflictTableHeader => 'Afvigende parametre:';

  @override
  String get loadParamsLmStudio => 'LM Studio';

  @override
  String get loadParamsLmMini => 'LM Mini';

  @override
  String get loadParamsConflictHint =>
      'Hvis du bruger LM Studios indlæste indstillinger, undgår du en genindlæsning. Frigiv og genindlæs anvender dine LM Mini-indstillinger. Indlæs ved siden af beholder begge instanser i hukommelsen.';

  @override
  String get loadParamsUseExisting => 'Brug LM Studio-indstillinger';

  @override
  String get loadParamsReloadWithMini =>
      'Frigiv og indlæs med LM Mini-indstillinger';

  @override
  String get loadParamsLoadParallel =>
      'Indlæs med LM Mini-indstillinger (parallelt)';

  @override
  String get reloadModelForContextTitle => 'Genindlæs model?';

  @override
  String reloadModelForContextBody(String name, String loaded, String desired) {
    return 'Kontekstlængden anvendes, når modellen indlæses. \"$name\" er indlæst med $loaded. Genindlæs den med $desired?';
  }

  @override
  String get reloadModelForContextNow => 'Genindlæs';

  @override
  String get reloadModelForContextLater => 'Ikke nu';

  @override
  String loadModelConfirm(String name) {
    return 'Indlæs \"$name\" i hukommelsen?';
  }

  @override
  String get unloadModelTip =>
      'Du kan frigive modeller med skub ud-knappen eller fra denne skærm efter indlæsning.';

  @override
  String get modelLoadedSuccess => 'Modellen er indlæst';

  @override
  String get failedToLoadModel => 'Kunne ikke indlæse modellen';

  @override
  String get modelInfo => 'Modelinfo';

  @override
  String get infoName => 'Navn';

  @override
  String get infoType => 'Type';

  @override
  String get infoArchitecture => 'Arkitektur';

  @override
  String get infoPublisher => 'Udgiver';

  @override
  String get infoQuantization => 'Kvantisering';

  @override
  String get infoParameters => 'Parametre';

  @override
  String get infoSize => 'Størrelse';

  @override
  String get infoMaxContext => 'Maks. kontekst';

  @override
  String get infoLoadedContext => 'Indlæst kontekst';

  @override
  String get infoStatus => 'Status';

  @override
  String get available => 'Tilgængelig';

  @override
  String get capabilities => 'Egenskaber';

  @override
  String get standardTextGeneration => 'Almindelig tekstgenerering';

  @override
  String get unloadModelTitle => 'Frigiv model';

  @override
  String unloadModelConfirm(String name) {
    return 'Frigiv \"$name\" fra hukommelsen?';
  }

  @override
  String get freeResourcesTip => 'Dette frigør GPU-/RAM-ressourcer.';

  @override
  String get modelUnloadedSuccess => 'Modellen er frigivet';

  @override
  String get failedToUnloadModel => 'Kunne ikke frigive modellen';

  @override
  String get enableImageGeneration => 'Aktivér billedgenerering';

  @override
  String get showImageButtons => 'Vis billedknapper på chatbeskeder';

  @override
  String get serverConnection => 'Serverforbindelse';

  @override
  String get serverUrl => 'Server-URL';

  @override
  String get test => 'Test';

  @override
  String get connected => 'Forbundet';

  @override
  String get model => 'Model';

  @override
  String get checkpoint => 'Checkpoint';

  @override
  String get generationParameters => 'Genereringsparametre';

  @override
  String get negativePrompt => 'Negativ prompt';

  @override
  String get steps => 'Trin';

  @override
  String get cfgScale => 'CFG-skala';

  @override
  String get width => 'Bredde';

  @override
  String get height => 'Højde';

  @override
  String get sampler => 'Sampler';

  @override
  String get scheduler => 'Scheduler';

  @override
  String get automatic => 'Automatisk';

  @override
  String get seedLabel => 'Seed (-1 = tilfældig)';

  @override
  String get batchSize => 'Batchstørrelse';

  @override
  String get options => 'Indstillinger';

  @override
  String get restoreFaces => 'Gendan ansigter';

  @override
  String get restoreFacesSubtitle => 'Ret ansigter i genererede billeder';

  @override
  String get tiling => 'Fliselægning';

  @override
  String get tilingSubtitle => 'Generér sømløse teksturer, der kan gentages';

  @override
  String get promptOptions => 'Promptindstillinger';

  @override
  String get reviewPromptBeforeSending => 'Gennemse prompt før afsendelse';

  @override
  String get reviewPromptSubtitle =>
      'Rediger billedprompten, før der genereres';

  @override
  String get autoGenerateImage => 'Generér billede automatisk';

  @override
  String get autoGenerateSubtitle =>
      'Generér automatisk et billede, når AI\'en leverer en prompt';

  @override
  String get resetToDefaults => 'Nulstil til standard';

  @override
  String get featureRequestsTitle => 'Funktionsønsker';

  @override
  String get featureRequestsUnavailable => 'Funktionsønsker ikke tilgængelige';

  @override
  String get featureRequestsUnavailableDetail =>
      'Denne funktion kræver internetforbindelse. Tjek din forbindelse, og prøv igen senere.';

  @override
  String get tryAgain => 'Prøv igen';

  @override
  String get votesLeft => 'tilbage';

  @override
  String get popular => 'Populære';

  @override
  String get myRequests => 'Mine ønsker';

  @override
  String get completed => 'Gennemført';

  @override
  String get submitIdea => 'Indsend idé';

  @override
  String get noFeatureRequests => 'Ingen funktionsønsker endnu';

  @override
  String get beFirstToSubmit => 'Vær den første til at indsende en idé!';

  @override
  String get noRequestsSubmitted => 'Ingen ønsker indsendt';

  @override
  String get tapToSubmitFirst =>
      'Tryk på knappen nedenfor for at indsende din første idé!';

  @override
  String get noCompletedRequests => 'Ingen gennemførte ønsker';

  @override
  String get completedRequestsAppear =>
      'Gennemførte og afviste ønsker vises her.';

  @override
  String get adminReplied => 'Admin har svaret';

  @override
  String get submitFeatureRequest => 'Indsend funktionsønske';

  @override
  String get titleRequired => 'Titel *';

  @override
  String get titleHint => 'Kort opsummering af din idé';

  @override
  String get descriptionRequired => 'Beskrivelse *';

  @override
  String get descriptionHint => 'Beskriv dit funktionsønske i detaljer';

  @override
  String get yourNameOptional => 'Dit navn (valgfrit)';

  @override
  String get leaveBlankAnonymous =>
      'Lad feltet stå tomt for at indsende anonymt';

  @override
  String get fillTitleAndDescription => 'Udfyld titel og beskrivelse';

  @override
  String get featureRequestSubmitted => 'Funktionsønske indsendt!';

  @override
  String get submit => 'Indsend';

  @override
  String get featureRequest => 'Funktionsønske';

  @override
  String get votedTooltip => 'Stemt';

  @override
  String get voteForThis => 'Stem på dette';

  @override
  String get adminControls => 'Adminkontrol';

  @override
  String get changeStatus => 'Skift status';

  @override
  String get officialReply => 'Officielt svar';

  @override
  String get deleteRequest => 'Slet ønske';

  @override
  String get unableToLoadComments => 'Kunne ikke indlæse kommentarer';

  @override
  String commentsCount(int count) {
    return 'Kommentarer ($count)';
  }

  @override
  String get readMore => 'Læs mere';

  @override
  String get showLess => 'Vis mindre';

  @override
  String get deleteYourRequest => 'Slet dit ønske';

  @override
  String get anonymous => 'Anonym';

  @override
  String get officialResponse => 'Officielt svar';

  @override
  String get noCommentsYet => 'Ingen kommentarer endnu';

  @override
  String get beFirstToComment => 'Vær den første til at dele dine tanker!';

  @override
  String get adminBadge => 'ADMIN';

  @override
  String get moderatorBadge => 'MOD';

  @override
  String get experiencedUserBadge => 'EXP';

  @override
  String get adminManageSubmitter => 'Administrer indsender';

  @override
  String get adminManageUserTitle => 'Administrer bruger';

  @override
  String get adminUserUpdated => 'Bruger opdateret';

  @override
  String get adminCommunityRoles => 'Fællesskabsroller';

  @override
  String get adminModeratorRole => 'Moderator';

  @override
  String get adminModeratorRoleSubtitle =>
      'Kan omgå spamgrænser for kommentarer og vises med et Mod-mærke';

  @override
  String get adminExperiencedUserRole => 'Erfaren bruger';

  @override
  String get adminExperiencedUserRoleSubtitle =>
      'Viser et Erfaren-mærke på kommentarer til funktionsønsker';

  @override
  String get adminGrantPremiumTitle => 'Giv gratis Pro';

  @override
  String get adminGrantPremiumSubtitle =>
      'Giv denne bruger gratis LM Mini Pro i en begrænset periode';

  @override
  String get adminGrantPremiumAmountLabel => 'Varighed';

  @override
  String get adminGrantPremiumAmountHint => 'Indtast antal';

  @override
  String get adminGrantPremiumUnitDays => 'Dage';

  @override
  String get adminGrantPremiumUnitWeeks => 'Uger';

  @override
  String get adminGrantPremiumUnitMonths => 'Måneder';

  @override
  String get adminGrantPremiumGrantButton => 'Giv Pro';

  @override
  String get adminGrantPremiumInvalidAmount => 'Indtast et positivt tal';

  @override
  String get adminGrantPremiumReasonLabel => 'Årsag';

  @override
  String get adminGrantPremiumReasonHint =>
      'Valgfrit — vises for brugeren (f.eks. Beklager ulejligheden)';

  @override
  String adminGrantPremiumDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String adminGrantPremiumDurationWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uger',
      one: '1 uge',
    );
    return '$_temp0';
  }

  @override
  String adminGrantPremiumDurationMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count måneder',
      one: '1 måned',
    );
    return '$_temp0';
  }

  @override
  String get adminRevokePremiumTitle => 'Tilbagekald gratis Pro';

  @override
  String get adminRevokePremiumMessage =>
      'Fjern den aktive Pro-adgang, som en admin har givet denne bruger?';

  @override
  String get adminRevokePremiumConfirm => 'Tilbagekald';

  @override
  String get premiumGrantBannerTitle => 'Du har fået gratis Pro';

  @override
  String premiumGrantBannerBody(String duration) {
    return 'Gratis LM Mini Pro i $duration. Nyd premiumfunktionerne, så længe det varer.';
  }

  @override
  String premiumGrantBannerReason(String reason) {
    return 'Årsag: $reason';
  }

  @override
  String get premiumGrantDialogTitle => 'Gratis Pro låst op';

  @override
  String premiumGrantDialogBody(String duration) {
    return 'En admin har givet dig gratis LM Mini Pro i $duration. Cloudbackup, minder, statistik og mere er nu tilgængeligt.';
  }

  @override
  String premiumGrantDialogReason(String reason) {
    return 'Årsag: $reason';
  }

  @override
  String get premiumGrantDialogButton => 'Fedt';

  @override
  String get youBadge => 'DIG';

  @override
  String get deleteComment =>
      'Er du sikker på, at du vil slette denne kommentar?';

  @override
  String maxCommentsReached(int max) {
    return 'Du har skrevet $max kommentarer i træk. Vent på, at en anden bruger svarer.';
  }

  @override
  String get addYourName => 'Tilføj dit navn';

  @override
  String get replyAsAdmin => 'Svar som admin...';

  @override
  String get writeComment => 'Skriv en kommentar...';

  @override
  String get errorTryAgain => 'Fejl: prøv igen.';

  @override
  String statusUpdated(String status) {
    return 'Status ændret til $status';
  }

  @override
  String get addOfficialResponse => 'Tilføj et officielt svar...';

  @override
  String get replySaved => 'Svar gemt';

  @override
  String get deleteRequestConfirm =>
      'Er du sikker på, at du vil slette dette funktionsønske? Dette kan ikke fortrydes.';

  @override
  String get requestDeleted => 'Ønske slettet';

  @override
  String get deleteCommentTitle => 'Slet kommentar';

  @override
  String get deleteCommentConfirm =>
      'Er du sikker på, at du vil slette denne kommentar?';

  @override
  String get commentDeleted => 'Kommentar slettet';

  @override
  String get generationParametersSection => 'GENERERINGSPARAMETRE';

  @override
  String get temperature => 'Temperatur';

  @override
  String get temperatureSubtitle =>
      'Hvor kreative eller fokuserede svarene er. Lavere = mere forsigtig; højere = mere varieret.';

  @override
  String get topP => 'Top P';

  @override
  String get topPSubtitle =>
      'Hvor bredt et udvalg af ordvalg der tillades. Lavere = mere fokuserede svar.';

  @override
  String get minP => 'Min P';

  @override
  String get minPSubtitle =>
      'Ignorerer meget usandsynlige ordvalg. Højere = sikrere og mere forudsigelig tekst.';

  @override
  String get repeatPenalty => 'Gentagelsesstraf';

  @override
  String get repeatPenaltySubtitle =>
      'Får AI\'en til at undgå at gentage de samme vendinger. 1.0 = fra.';

  @override
  String get frequencyPenalty => 'Frekvensstraf';

  @override
  String get frequencyPenaltySubtitle =>
      'Skærer ned på ord, AI\'en bruger for ofte.';

  @override
  String get presencePenalty => 'Tilstedeværelsesstraf';

  @override
  String get presencePenaltySubtitle =>
      'Skubber AI\'en til at tage nye emner op i stedet for at genbruge gamle.';

  @override
  String get tokenLimits => 'TOKENGRÆNSER';

  @override
  String get maxOutputTokens => 'Maks. outputtokens';

  @override
  String get maxOutputTokensSubtitle =>
      'Hvor langt et enkelt svar kan være. Højere = længere svar (og mere ventetid).';

  @override
  String maxTokensOverContextWarning(String context) {
    return 'Mere end de $context kontekst, denne model kan bruge. Din besked og svaret skal kunne være der sammen, så hold dette et godt stykke under $context.';
  }

  @override
  String loadedContextDiffers(String loaded) {
    return 'LM Studio har indlæst denne model med $loaded. Genindlæs den for at bruge denne indstilling.';
  }

  @override
  String get contextWindow => 'Kontekstvindue';

  @override
  String get contextWindowSubtitle =>
      'Hvor meget af chatten AI\'en kan huske på én gang. Højere bruger mere hukommelse.';

  @override
  String get modelLoadingConfig => 'KONFIGURATION FOR MODELINDLÆSNING';

  @override
  String get loadContextLength => 'Kontekstlængde';

  @override
  String get loadContextSubtitle =>
      'Hvor meget kontekst modellen kan bruge til chat, og når den indlæses i LM Studio. Højere bruger mere hukommelse / VRAM.';

  @override
  String get contextFitTitle => 'Når konteksten er fuld';

  @override
  String get contextFitSubtitle =>
      'Fortsæt chatten ved at tilpasse historikken til 90 % af den indlæste kontekst. Komprimér skriver et resumé, du kan genbruge, hvis serversessionen går tabt.';

  @override
  String get contextFitOff => 'Stop';

  @override
  String get contextFitRoll => 'Rullende';

  @override
  String get contextFitCutMiddle => 'Skær midten';

  @override
  String get contextFitOffHelp =>
      'Vis en fejl, når prompten er større end modellens kontekst.';

  @override
  String get contextFitRollHelp =>
      'Drop de ældste beskeder, og behold de nyeste.';

  @override
  String get contextFitCutMiddleHelp =>
      'Behold starten af chatten og de seneste beskeder; drop midten.';

  @override
  String get compactChat => 'Komprimér';

  @override
  String get compactingChat => 'Komprimerer…';

  @override
  String get compactChatHint =>
      'Opsummér ældre beskeder, så du kan fortsætte chatten i dette kontekstvindue.';

  @override
  String get compactChatDone =>
      'Chatten er komprimeret. Næste afsendelse bruger resuméet plus nye beskeder.';

  @override
  String get compactChatFailed =>
      'Kunne ikke komprimere denne chat. Prøv igen.';

  @override
  String get compactChatNeedModel => 'Vælg en model, før du komprimerer.';

  @override
  String get evalBatchSize => 'Eval-batchstørrelse';

  @override
  String get evalBatchSubtitle =>
      'Hvor meget tekst der behandles ad gangen under indlæsning. Højere kan være hurtigere, men bruger mere hukommelse.';

  @override
  String get numExperts => 'Antal eksperter';

  @override
  String get numExpertsSubtitle =>
      'Kun til “mixture of experts”-modeller. Lad feltet stå tomt, medmindre du ved, at du har brug for det.';

  @override
  String get flashAttention => 'Flash Attention';

  @override
  String get flashAttentionSubtitle =>
      'Gør modellen hurtigere og kan bruge mindre hukommelse. Lad det være slået til, medmindre noget går i stykker.';

  @override
  String get offloadKvCache => 'Flyt KV-cache til GPU';

  @override
  String get offloadKvCacheSubtitle =>
      'Bruger GPU\'en til at huske chatten mere effektivt. Lad det være slået til, hvis du har en GPU.';

  @override
  String get keepThinkingInContext => 'Behold tænkning i konteksten';

  @override
  String get keepThinkingInContextSubtitle =>
      'Fra sender kun de tidligere svar til LM Studio, så lang tænkning ikke fylder konteksten. Svar kan starte en smule langsommere.';

  @override
  String get resizeImageForPhysicalBatch => 'Tilpas billeder til fysisk batch';

  @override
  String get resizeImageForPhysicalBatchSubtitle =>
      'Formindsk et foto, når det ville bruge flere tokens end den lokale servers fysiske batch, så modellen ikke går ned.';

  @override
  String get resizeImageForPhysicalBatchHelp =>
      'LM Studio, Ollama, Jan, Unsloth, oMLX og modeller på enheden har en fysisk batch på 512 tokens. Et foto i fuld størrelse kan bruge 560 eller flere vision-tokens. Så afbryder serveren, og modellen frigives. Når dette er slået til, måler Mini fotoet og formindsker det, så det holder sig under den batch. Slå det fra for at sende det originale billede.';

  @override
  String get chainOfThoughtSubtitle =>
      'Vis AI\'ens trinvise tænkning, når den er tilgængelig.';

  @override
  String get reasoningUnsupportedToast =>
      'Denne model understøtter ikke ræsonnement i LM Studio. Ræsonnement er blevet deaktiveret.';

  @override
  String get reasoningNotExposedChatHint =>
      'LM Studio understøtter ikke at slå ræsonnement fra for denne model. Prøv en anden model.';

  @override
  String get premiumSearchActive => 'Premium-søgning aktiv';

  @override
  String get premiumSearchPlusSearxng => ' + SearXNG';

  @override
  String get webSearchDisabledAll => 'Websøgning deaktiveret for alle chats';

  @override
  String get configureSearch => 'Konfigurer søgning';

  @override
  String get advancedFeaturesSection => 'AVANCEREDE FUNKTIONER';

  @override
  String get howToolCallingWorks => 'Sådan fungerer værktøjskald';

  @override
  String get stepAskQuestion => 'Du stiller et spørgsmål';

  @override
  String get stepAskExample => 'f.eks. \"Hvordan er vejret i Tokyo?\"';

  @override
  String get stepAiRequestsTool => 'AI\'en beder om et værktøj';

  @override
  String get stepAiRequestsExample =>
      'Modellen vurderer, at den har brug for websøgning';

  @override
  String get stepAppExecutes => 'Appen kører værktøjet';

  @override
  String get stepAppExecutesExample =>
      'Søger med Premium-søgning eller SearXNG';

  @override
  String get stepResultsSent => 'Resultaterne sendes til AI\'en';

  @override
  String get stepResultsExample => 'Søgeresultater føjes til samtalen';

  @override
  String get stepAiAnswers => 'AI\'en genererer et svar';

  @override
  String get stepAiAnswersExample => 'Modellen sammenfatter et brugbart svar';

  @override
  String get toolCallingModelNote => 'som Qwen, Llama 3.1+ eller Mistral.';

  @override
  String get searxngSetup => 'Opsætning af SearXNG';

  @override
  String get searxngDescription =>
      'SearXNG er en gratis metasøgemaskine, der respekterer dit privatliv, og som du selv kan hoste.';

  @override
  String get dockerRecommended => 'Mulighed 1: Docker (anbefalet)';

  @override
  String get publicInstance => 'Mulighed 2: Brug en offentlig instans';

  @override
  String get findPublicInstances => 'Find offentlige instanser på:';

  @override
  String get selfHostRecommended =>
      'Selvhosting anbefales af hensyn til pålideligheden.';

  @override
  String get clipboardEmpty =>
      'Udklipsholderen er tom. Kopiér først indholdet af din mcp.json.';

  @override
  String get clipboardAccessFailed =>
      'Kunne ikke få adgang til udklipsholderen. Indsæt manuelt i feltet nedenfor.';

  @override
  String get pasteFromClipboard => 'Indsæt fra udklipsholder';

  @override
  String get httpServersImportNote =>
      'HTTP-servere → Midlertidige MCP\'er (sendes til LM Studio pr. anmodning)';

  @override
  String get localMcpsImportNote =>
      'Lokale MCP\'er → Integrerede MCP\'er (bruger formatet \"mcp/name\")';

  @override
  String get noValidMcpServers => 'Ingen gyldige MCP-servere fundet';

  @override
  String get serverAlreadyAdded => 'Denne server er allerede tilføjet';

  @override
  String get themeSection => 'TEMA';

  @override
  String get themeLabel => 'Tema';

  @override
  String get glassEffectsLabel => 'Glaseffekter';

  @override
  String get glassEffectsSubtitle =>
      'Matteret sløring på overskrifter og menuer. Slå fra for at holde enheden køligere og bruge mindre batteri.';

  @override
  String get lowBatteryModeLabel => 'Batterisparetilstand';

  @override
  String get lowBatteryModeSubtitle =>
      'Slår glas fra, viser ren tekst, mens svaret streames, og synkroniserer først Hjem/iCloud, når beskeden er færdig. Skærmen forbliver tændt, indtil svaret er færdigt, så streamen ikke afbrydes.';

  @override
  String get backgroundSection => 'BAGGRUND';

  @override
  String get chatBackground => 'Baggrundsbillede';

  @override
  String get chatBackgroundSubtitle => 'Foto bag alle chats';

  @override
  String get avatarsSection => 'BILLEDER';

  @override
  String get chatHeaderAvatarLabel => 'Ansigt øverst';

  @override
  String get chatHeaderAvatarSubtitle =>
      'Vis et lille billede i chattens overskrift';

  @override
  String get avatarAboveMessageLabel => 'Billede over beskeder';

  @override
  String get avatarAboveMessageSubtitle => 'Placer ansigtet oven på boblen';

  @override
  String get fullWidthAssistantLabel => 'Svar i fuld bredde';

  @override
  String get fullWidthAssistantSubtitle =>
      'Dine beskeder bliver i en boble. Assistentens tekst bruger hele rækken';

  @override
  String get tryFullWidthTitle => 'Prøv den nye visning i fuld bredde';

  @override
  String get tryFullWidthBody =>
      'Assistentens svar bruger hele rækken uden en boble bag teksten. Du kan altid skifte tilbage under Udseende.';

  @override
  String get tryFullWidthOpenAppearance => 'Åbn Udseende';

  @override
  String get tryFullWidthNotNow => 'Ikke nu';

  @override
  String get streamingPhaseLoadingModel => 'Indlæser model';

  @override
  String get streamingPhaseProcessingPrompt => 'Behandler prompt';

  @override
  String get streamingPhaseThinking => 'Tænker';

  @override
  String get streamingPhaseWriting => 'Skriver svar';

  @override
  String get streamingPhaseSearching => 'Søger';

  @override
  String get streamingPhaseUsingTools => 'Bruger værktøjer';

  @override
  String get streamingPhaseReadingPicture => 'Læser billede';

  @override
  String get streamingPhaseDownloadingVisionFile => 'Downloader vision-fil';

  @override
  String streamingPhaseConnecting(String provider) {
    return 'Opretter forbindelse til $provider…';
  }

  @override
  String get networkOfflineTitle => 'Du er offline';

  @override
  String get networkOfflineBody =>
      'Opret forbindelse til Wi-Fi eller mobildata, og prøv igen.';

  @override
  String networkNeedsWifiTitle(String provider) {
    return 'På mobildata — $provider kræver Wi-Fi';
  }

  @override
  String networkNeedsWifiBody(String provider, String host) {
    return '$provider på din computer ($host) kan kun nås på samme Wi-Fi-netværk som din computer. Opret forbindelse til det Wi-Fi, eller slå Fjernadgang til for at bruge det overalt.';
  }

  @override
  String networkLostWifiTitle(String provider) {
    return 'Mistede forbindelsen til $provider';
  }

  @override
  String get networkLostWifiBody =>
      'Din telefon forlod Wi-Fi-netværket. Opret forbindelse til samme Wi-Fi som din computer igen, eller slå Fjernadgang til for at fortsætte chatten overalt.';

  @override
  String get networkUseRemoteAccess => 'Brug Fjernadgang';

  @override
  String get networkSwitchProvider => 'Skift udbyder';

  @override
  String get messageNotDelivered => 'Ikke leveret · Tryk for at prøve igen';

  @override
  String get messageRetrying => 'Sender…';

  @override
  String get messageNotDeliveredA11y =>
      'Beskeden blev ikke leveret. Tryk for at prøve igen.';

  @override
  String get previewUserMessage =>
      'Hvilken sokkel sidder der på det her board?';

  @override
  String get bubbleAvatarSizeLabel => 'Billedstørrelse';

  @override
  String bubbleAvatarRadiusValue(int value) {
    return 'Størrelse $value';
  }

  @override
  String get userAvatarLabel => 'Dig';

  @override
  String get yourProfilePicture => 'Sådan ser du ud i chats';

  @override
  String get assistantAvatarLabel => 'AI';

  @override
  String get aiAssistantPicture => 'AI\'ens standardudseende';

  @override
  String get chatBehaviorSection => 'CHATTEKST';

  @override
  String get fontSizeLabel => 'Tekststørrelse';

  @override
  String get iconSizeLabel => 'Knapstørrelse';

  @override
  String pointsValue(int value) {
    return '$value';
  }

  @override
  String get previewLabel => 'Forhåndsvisning';

  @override
  String get previewAssistantMessage =>
      'Hej! Jeg er din AI-assistent. Hvad kan jeg hjælpe dig med i dag? Her er et ord med **fed** og lidt `inline-kode`.';

  @override
  String get readAloud => 'Læs højt';

  @override
  String appearanceActionTapped(String label) {
    return 'Trykkede på $label';
  }

  @override
  String get autoScrollStreaming => 'Følg nye svar';

  @override
  String get autoScrollStreamingSubtitle =>
      'Hold chatten ved de nyeste ord, mens de dukker op';

  @override
  String get showChatStarters => 'Forslag til ny chat';

  @override
  String get showChatStartersSubtitle =>
      'Vis rullende promptforslag i tomme chats';

  @override
  String get useLegacyComposer => 'Klassisk beskedfelt';

  @override
  String get useLegacyComposerSubtitle =>
      'Brug det klassiske kompakte beskedfelt i stedet for det nye skinnende felt';

  @override
  String get hideAvatarsLabel => 'Skjul billeder';

  @override
  String get moreSpaceForContent => 'Giver beskederne lidt mere plads';

  @override
  String get enterKeyBehaviorLabel => 'Enter-tast';

  @override
  String get enterKeyAutoDescription =>
      'Send på et computertastatur, ny linje på telefon';

  @override
  String get enterKeySendDescription =>
      'Enter sender · Shift+Enter giver ny linje';

  @override
  String get enterKeyNewlineDescription => 'Enter starter altid en ny linje';

  @override
  String get sendLabel => 'Send';

  @override
  String get newLineLabel => 'Ny linje';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Lyst';

  @override
  String get themeDark => 'Mørkt';

  @override
  String get backLabel => 'Tilbage';

  @override
  String get nextLabel => 'Næste';

  @override
  String get getStartedLabel => 'Kom i gang';

  @override
  String get connectionSuccessful => 'Forbindelsen er oprettet!';

  @override
  String get connectionFailedMessage => 'Forbindelse mislykkedes';

  @override
  String get lmStudioServerFoundNeedsKey =>
      'Server fundet! Tilføj din API-nøgle ovenfor, og tryk derefter på Test forbindelse.';

  @override
  String get lmStudioScanServerNeedsKey =>
      'Fundet — tilføj API-nøgle for at forbinde';

  @override
  String lmStudioUsingServerNeedsKey(String url) {
    return 'Bruger $url. Tilføj din API-nøgle nedenfor, og test derefter forbindelsen.';
  }

  @override
  String get lmStudioAuthDialogTitle => 'Server fundet';

  @override
  String get lmStudioAuthDialogMessage =>
      'Denne server kræver en API-nøgle. Indsæt dit LM Studio-token nedenfor for at oprette forbindelse.';

  @override
  String get lmStudioAuthHelpHint =>
      'I LM Studio: åbn Developer mode → Server settings → Manage tokens for at oprette eller kopiere din API-nøgle.';

  @override
  String get welcomeWizardThemeTitle => 'Vælg dit tema';

  @override
  String get welcomeWizardAppearanceTitle => 'Tilpas udseende';

  @override
  String get welcomeWizardAppearancePreviewMessage =>
      'Hej! Sådan kommer dine chatbeskeder til at se ud.';

  @override
  String get apiTokenOptionalLabel => 'API-token (valgfrit)';

  @override
  String get welcomeWizardExperienceTitle => 'Hvordan bruger du AI?';

  @override
  String get welcomeWizardExperienceSubtitle =>
      'Vi tilpasser anbefalingerne. Du kan ændre det hele senere.';

  @override
  String get welcomeWizardBeginnerTitle => 'Begynder';

  @override
  String get welcomeWizardBeginnerSubtitle =>
      'Hold det enkelt — mere overskuelige indstillinger, og vi foreslår en god model til din telefon.';

  @override
  String get welcomeWizardPowerTitle => 'Avanceret bruger';

  @override
  String get welcomeWizardPowerSubtitle =>
      'Alle indstillinger plus valgmuligheder — modeller på enheden og computerservere som LM Studio.';

  @override
  String get welcomeWizardSetupTitleBeginner => 'Vælg en model';

  @override
  String get welcomeWizardSetupTitlePower => 'Vælg din opsætning';

  @override
  String get welcomeWizardSetupSubtitleBeginner =>
      'Tryk på en model for at downloade. Eller forbind en computer på dit Wi‑Fi.';

  @override
  String get welcomeWizardSetupSubtitlePower =>
      'Vælg en model, eller forbind en computerserver.';

  @override
  String get welcomeWizardModelFasterBlurb =>
      'Hurtige svar. Perfekt til hverdagschat.';

  @override
  String get welcomeWizardModelBalancedBlurb =>
      'God balance mellem hastighed og kvalitet.';

  @override
  String get welcomeWizardModelBestBlurb =>
      'Den bedste kvalitet, din enhed kan køre.';

  @override
  String get welcomeWizardNameTitle => 'Hvad skal AI\'en kalde dig?';

  @override
  String get welcomeWizardNameSubtitle =>
      'Et fornavn eller kaldenavn er perfekt. Du kan springe dette over.';

  @override
  String get welcomeWizardNameHint => 'f.eks. Alex';

  @override
  String get welcomeWizardFinish => 'Afslut';

  @override
  String get welcomeWizardContinue => 'Fortsæt';

  @override
  String get welcomeWizardSkip => 'Spring over';

  @override
  String get welcomeWizardConnectLmStudio => 'Forbind LM Studio';

  @override
  String get pickColor => 'Vælg farve';

  @override
  String get hueLabel => 'Farvetone';

  @override
  String get saturationLabel => 'Mætning';

  @override
  String get lightnessLabel => 'Lysstyrke';

  @override
  String get alphaLabel => 'Alfa';

  @override
  String get hexLabel => 'Hex';

  @override
  String get personaModeLabel => 'Personatilstand';

  @override
  String get personaModeSubtitle =>
      'Tilføj avatar, accentfarve, stemme og foretrukken model til gruppechats';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get customAvatarSet => 'Tilpasset avatar valgt';

  @override
  String get noAvatar => 'Ingen avatar';

  @override
  String get accentColorLabel => 'Accentfarve';

  @override
  String get defaultLabel => 'Standard';

  @override
  String get preferredModelLabel => 'Foretrukken model';

  @override
  String get preferredModelAny => 'Ingen (brug en hvilken som helst)';

  @override
  String get personaChooseProviderTitle => 'Vælg udbyder';

  @override
  String get personaChooseProviderSubtitle =>
      'Dine konfigurerede udbydere. Tilføj flere i Indstillinger.';

  @override
  String get personaCloudProvidersSection => 'Cloududbydere';

  @override
  String get personaKokoroVoiceLabel => 'Kokoro-stemme';

  @override
  String get personaKokoroVoiceSubtitle =>
      'Stemmen, der bruges, når denne persona taler (stemmechat / højtlæsning)';

  @override
  String get personaKokoroVoiceGlobal => 'Brug global stemmeindstilling';

  @override
  String get personaKokoroVoicePickerTitle => 'Personaens stemme';

  @override
  String get personaKokoroSpeedLabel => 'Talehastighed';

  @override
  String get personaKokoroSpeedGlobal => 'Brug global hastighed';

  @override
  String personaKokoroSpeedValue(String speed) {
    return '${speed}x';
  }

  @override
  String get voiceWhisperModelLabel => 'Whisper-model';

  @override
  String get voiceWhisperModelTapToChoose =>
      'Tryk for at vælge størrelse og downloade';

  @override
  String get imageGenSeedLabel => 'Seed til billedgenerering';

  @override
  String imageGenSeedFixed(int seed) {
    return 'Fast seed: $seed';
  }

  @override
  String get imageGenSeedRandomGlobal => 'Tilfældig (brug global indstilling)';

  @override
  String get personaComfyWorkflowLabel => 'ComfyUI-workflow';

  @override
  String get personaComfyWorkflowUseGlobal => 'Brug global indstilling';

  @override
  String personaComfyWorkflowUnavailable(String path) {
    return '$path (ikke tilgængelig lige nu)';
  }

  @override
  String get personaComfyWorkflowHelper =>
      'Bruges, når udbyderen af billedgenerering er ComfyUI. Lad den stå på global for at bruge Indstillinger → Billedgenerering.';

  @override
  String get personaComfyWorkflowNotComfy =>
      'Denne tildeling gælder kun, når ComfyUI er den aktive billedudbyder.';

  @override
  String get personaComfyWorkflowRefresh => 'Opdater workflows';

  @override
  String get personaComfyWorkflowJsonLabel =>
      'Brugerdefineret workflow-JSON (valgfrit)';

  @override
  String get personaComfyWorkflowJsonHint =>
      'Lad feltet stå tomt for at bruge det globale / indbyggede workflow';

  @override
  String get personaComfyWorkflowJsonHelper =>
      'Indsæt et workflow i API-format. Understøtter %PROMPT%, %LORA%, %LORA_WEIGHT% og andre pladsholdere.';

  @override
  String get personaComfyWorkflowJsonIgnored =>
      'Ignoreres, mens et gemt workflow er valgt';

  @override
  String personaComfyWorkflowJsonActive(int count) {
    return 'Bruger brugerdefineret workflow ($count tegn)';
  }

  @override
  String get personaComfyWorkflowJsonClear => 'Ryd (brug global / standard)';

  @override
  String get comfyUiDetails => 'ComfyUI-detaljer';

  @override
  String get comfyUiDetailsTitle => 'ComfyUI-forespørgsel';

  @override
  String get comfyUiDetailsCopy => 'Kopiér JSON';

  @override
  String get comfyUiDetailsCopied => 'Kopieret til udklipsholderen';

  @override
  String get resetToGlobal => 'Nulstil til global';

  @override
  String get setSeed => 'Angiv seed';

  @override
  String get pickAccentColor => 'Vælg accentfarve';

  @override
  String get imageGenSeedDialogDescription =>
      'Angiv et fast seed, så denne persona altid genererer ensartede billeder. Lad feltet stå tomt for tilfældigt.';

  @override
  String get seedValueLabel => 'Seed-værdi';

  @override
  String get seedValueHint => 'f.eks. 42 (tomt = tilfældigt)';

  @override
  String get setLabel => 'Angiv';

  @override
  String get selectPreferredModelTitle => 'Vælg foretrukken model';

  @override
  String get branchCreated => '🔀 Forgrening oprettet';

  @override
  String get yamlFrontmatter => 'YAML-frontmatter';

  @override
  String get markdownFormat => 'Markdown';

  @override
  String get localNetworkBlocked =>
      'Adgang til det lokale netværk er muligvis blokeret';

  @override
  String get localNetworkFix =>
      'Gå til Indstillinger → LM Mini → Lokalt netværk, og slå det til.';

  @override
  String get openAppSettings => 'Åbn appindstillinger';

  @override
  String get memorySaved => 'Minde gemt';

  @override
  String get proSearch => 'Pro Search';

  @override
  String get webSearchLabel => 'Websøgning';

  @override
  String get readUrl => 'Læs URL';

  @override
  String get code => 'kode';

  @override
  String couldNotOpenFile(String error) {
    return 'Kunne ikke åbne filen: $error';
  }

  @override
  String get tapOpenExternal =>
      'Tryk på \"Åbn med ekstern app\" for at se denne fil';

  @override
  String get proSearchEnabled => 'Pro Search slået til';

  @override
  String get proSearchDisabled => 'Pro Search slået fra';

  @override
  String get thinkingEnabled => 'Tænkning slået til for denne chat';

  @override
  String get thinkingDisabled => 'Tænkning slået fra for denne chat';

  @override
  String get codeSandbox => 'Kode-sandbox';

  @override
  String get codeSandboxSubtitle =>
      'Kør Python eller JavaScript i en sikker sandbox';

  @override
  String get codeSandboxEnabled => 'Kode-sandbox slået til';

  @override
  String get codeSandboxDisabled => 'Kode-sandbox slået fra';

  @override
  String get searxngNotConfigured => 'Tilføj en SearXNG-URL for at slå til';

  @override
  String get searxngConfiguredOff =>
      'Konfigureret — tryk for at bruge i stedet for Pro Search';

  @override
  String get searxngConfigureFirst =>
      'Konfigurer en SearXNG-URL, før du slår til';

  @override
  String get editSearxng => 'Rediger SearXNG';

  @override
  String get toolCallingLabel => 'Værktøjskald';

  @override
  String get on => 'Til';

  @override
  String get off => 'Fra';

  @override
  String get aiCanUseTools => 'AI kan bruge værktøjer i denne chat';

  @override
  String get toolsDisabledChat => 'Værktøjer slået fra for denne chat';

  @override
  String get webSearchChat => 'Websøgning';

  @override
  String get aiCanSearchWeb => 'AI kan søge på nettet i denne chat';

  @override
  String get webSearchDisabledChat => 'Websøgning slået fra for denne chat';

  @override
  String get disableMemory => 'Slå minder fra';

  @override
  String memoryItemsActive(int count) {
    return '$count minder aktive';
  }

  @override
  String get memoryDisabledChat =>
      'Minder er slået fra for denne chat. AI\'en kan ikke se dine gemte elementer.';

  @override
  String get lmStudioLocal => 'LM Studio (lokal)';

  @override
  String get modelNoLongerAvailable =>
      'Den tidligere valgte model er ikke længere tilgængelig. Vælg en ny model.';

  @override
  String get noModelsForProvider =>
      'Ingen modeller fundet for denne udbyder. Tjek API-nøglen.';

  @override
  String get noModelsCheckConnection =>
      'Ingen modeller fundet. Tjek forbindelsen til LM Studio.';

  @override
  String get selectModel => 'Vælg model';

  @override
  String get goToModels => 'Gå til modeller';

  @override
  String get reviewImagePrompt => 'Gennemse billedprompt';

  @override
  String get editImagePromptHint => 'Rediger billedprompten...';

  @override
  String get generate => 'Generér';

  @override
  String get imageNotFound => 'Billedet blev ikke fundet';

  @override
  String get cameraPermissionNeeded => 'Kameratilladelse påkrævet';

  @override
  String get cameraPermissionExplain =>
      'Giv adgang til kameraet for at tage billeder til billedanalyse.';

  @override
  String get photosPermissionNeeded => 'Fototilladelse påkrævet';

  @override
  String get photosPermissionExplain =>
      'Giv adgang til dine billeder til billedanalyse.';

  @override
  String couldNotOpenFilePicker(String error) {
    return 'Kunne ikke åbne filvælgeren: $error';
  }

  @override
  String get filePickerCouldNotCopy =>
      'Filen kunne ikke kopieres. Gem den på telefonen (ikke i Drive eller Seneste), og vælg den igen.';

  @override
  String get signInToUseCloudBackup => 'Log ind for at bruge cloud-backup';

  @override
  String get cloudBackupRequiresAccount =>
      'Cloud-backup kræver en konto, så dine krypterede backups gemmes sikkert under din identitet.';

  @override
  String get arguments => 'Argumenter';

  @override
  String get selectLanguage => 'Vælg sprog';

  @override
  String get connectionPopupTitle => 'Vælg en udbyder';

  @override
  String get connectionPopupBody =>
      'Tilslut LM Studio, vælg en model på enheden, eller log ind hos en cloud-udbyder i Indstillinger.';

  @override
  String get connectionPopupDismiss => 'Senere';

  @override
  String get connectionPopupGoToSettings => 'Gå til Indstillinger';

  @override
  String get remoteAccess => 'Fjernadgang';

  @override
  String get scanQrCode => 'Scan QR-kode';

  @override
  String get connectedViaLmConnect => 'Forbundet via LM Connect';

  @override
  String get disconnectRemoteToChangeSettings =>
      'Ekstern LM Studio er parret via LM Connect';

  @override
  String get disconnect => 'Afbryd';

  @override
  String get unpair => 'Fjern parring';

  @override
  String get useRemoteConnection => 'Chat med denne Mac';

  @override
  String get useRemoteConnectionOffSubtitle =>
      'Fra — telefonen bruger sine egne modeller. Slå til for at bruge modeller på LM Mini Home.';

  @override
  String get connectedViaLmStudio => 'Forbundet via LM Studio';

  @override
  String get usingLocalServer => 'Bruger lokal server';

  @override
  String get testing => 'Tester...';

  @override
  String connectedLatency(int ms) {
    return 'Forbundet — ${ms}ms';
  }

  @override
  String get notConnected => 'Ikke forbundet';

  @override
  String get scanQrDescription =>
      'Scan en QR-kode fra LM Mini på Mac (Del med telefon) — eller det ældre LM Mini Connect — for at nå dine computermodeller overalt.';

  @override
  String get remotePaired => 'Fjernadgang parret';

  @override
  String lastConnected(String time) {
    return 'Sidst forbundet: $time';
  }

  @override
  String get reScanQrCode => 'Scan QR-kode igen';

  @override
  String get qrRequiresPro => 'Scanning af QR-koder kræver LM Mini Pro';

  @override
  String get enterUrlManually => 'Indtast URL manuelt';

  @override
  String get enterUrlManuallySubtitle =>
      'Indsæt et parringslink, hvis kameraet ikke er tilgængeligt';

  @override
  String get relayUrlHint => 'https://relay.lmmini.com/s/…';

  @override
  String get connectWithUrl => 'Forbind med URL';

  @override
  String get invalidRelayUrl =>
      'Det er ikke et gyldigt LM Mini-parringslink. Kopiér det fra Del med telefon på din Mac.';

  @override
  String get invalidQrCode =>
      'Ugyldig QR-kode. Åbn Del med telefon i LM Mini på Mac (eller det ældre Connect) for at oprette en.';

  @override
  String get pointCameraAtQr =>
      'Ret kameraet mod QR-koden, der vises i LM Mini på Mac (Del med telefon)';

  @override
  String get connectedToRemoteLmStudio => 'Forbundet til ekstern LM Studio!';

  @override
  String get failedToConnect =>
      'Kunne ikke oprette forbindelse. Sørg for, at Del med telefon er slået til i LM Mini på Mac (eller at det ældre Connect kører).';

  @override
  String get unpairRemote => 'Fjern fjernparring';

  @override
  String get unpairRemoteDescription =>
      'Dette fjerner den gemte fjernforbindelse. Du kan parre igen ved at scanne en ny QR-kode.';

  @override
  String get setupGuide => 'Opsætningsguide';

  @override
  String get downloadLmMiniConnect => 'Hent LM Mini Home';

  @override
  String get availableForPlatforms =>
      'Direkte download til Mac · Connect til Windows og Linux';

  @override
  String get setupStep1Title => 'Download LM Mini Home';

  @override
  String get setupStep1Desc =>
      'Hent LM Mini Home til Mac på lmmini.com. På Windows og Linux kan du stadig bruge LM Mini Connect.';

  @override
  String get setupStep2Title => 'Del med telefon';

  @override
  String get setupStep2Desc =>
      'Åbn Del med telefon i LM Mini Home på din Mac, og slå det til. Det forbinder til relæet med det samme.';

  @override
  String get setupStep3Title => 'Scan QR-kode';

  @override
  String get setupStep3Desc =>
      'Scan QR-koden, der vises på din Mac. Så er du i gang!';

  @override
  String minutesAgo(int count) {
    return '$count min. siden';
  }

  @override
  String hoursAgo(int count) {
    return '$count t siden';
  }

  @override
  String daysAgo(int count) {
    return '$count d siden';
  }

  @override
  String get selectAll => 'Vælg alle';

  @override
  String get moveToFolder => 'Flyt til mappe';

  @override
  String get select => 'Vælg';

  @override
  String get dismissAction => 'Luk';

  @override
  String get createNewFolder => 'Opret ny mappe';

  @override
  String deleteConversations(int count) {
    return 'Slet $count samtale(r)? Dette kan ikke fortrydes.';
  }

  @override
  String get averages => 'GENNEMSNIT';

  @override
  String get tokensPerChat => 'Tokens / chat';

  @override
  String get msgsPerChat => 'Beskeder / chat';

  @override
  String get tokensPerMsg => 'Tokens / besked';

  @override
  String get topModel => 'Mest brugte model';

  @override
  String get liveActivityTitle => 'Liveaktivitet';

  @override
  String get liveActivityTitleAndroid => 'Generering i baggrunden';

  @override
  String get liveActivityDescription =>
      'Behandl din AI-forespørgsel, selv når du forlader appen eller låser enheden';

  @override
  String get liveActivityDescriptionAndroid =>
      'Fortsæt genereringen, når du forlader appen — modeller på enheden, LM Studio og cloud-udbydere. Viser en lydløs, løbende notifikation med status og holder HTTP-streamen i live på Android.';

  @override
  String get liveActivityAndroidOnDeviceOnly =>
      'Skift til en GGUF- eller MLX-model på enheden for at bruge generering i baggrunden på Android.';

  @override
  String get liveActivityNotificationDenied =>
      'Tilladelse til notifikationer er påkrævet for generering i baggrunden på Android.';

  @override
  String get premiumRemoteAccess => 'Fjernadgang';

  @override
  String get premiumRemoteAccessTagline => 'LM Studio overalt';

  @override
  String get premiumRemoteAccessDescription =>
      'Få adgang til modellerne på din Mac eller pc overalt. På Mac bruger du LM Mini → Del med telefon. Ingen port forwarding eller VPN — scan en QR-kode for at få et krypteret relæ.';

  @override
  String get premiumLiveActivity => 'Liveaktivitet';

  @override
  String get premiumLiveActivityTagline => 'AI arbejder i baggrunden';

  @override
  String get premiumLiveActivityDescription =>
      'Behandl din AI-forespørgsel, selv når du forlader appen eller låser telefonen. Følg genereringen i realtid på låseskærmen og i Dynamic Island — se tokens tælle op og genereringshastigheden uden at skifte tilbage.';

  @override
  String get premiumWebSearchTagline => 'Ingen serveropsætning nødvendig';

  @override
  String get premiumWebSearchDescription =>
      'Søg på nettet med det samme midt i samtalen. Drevet af cloud-søge-API\'er — du behøver ikke selv hoste SearXNG eller konfigurere noget. Bare spørg, så får din model friske oplysninger fra internettet i realtid.';

  @override
  String get premiumCloudBackup => 'Krypteret cloud-backup';

  @override
  String get premiumCloudBackupTagline => 'AES-256-GCM-kryptering';

  @override
  String get premiumCloudBackupDescription =>
      'Sikkerhedskopiér alle samtaler til skyen med kryptering i militær kvalitet. Din adgangssætning forlader aldrig din enhed — ikke engang vi kan læse dine data. Gendan på enhver enhed med et enkelt tryk.';

  @override
  String get premiumUrlReader => 'URL-læser';

  @override
  String get premiumUrlReaderTagline => 'Analysér enhver webside';

  @override
  String get premiumUrlReaderDescription =>
      'Indsæt en URL, så læser din model hele sidens indhold. Opsummér artikler, analysér dokumentation, udtræk data fra tabeller — alt sammen uden at forlade samtalen.';

  @override
  String get premiumBranching => 'Forgrening af samtaler';

  @override
  String get premiumBranchingTagline => 'Udforsk alternative veje';

  @override
  String get premiumBranchingDescription =>
      'Forgren en samtale fra en hvilken som helst besked for at udforske \"hvad nu hvis\"-scenarier. Sammenlign forskellige prompts, prøv flere tilgange, og behold dine bedste tråde — alt sammen uden at miste originalen.';

  @override
  String get premiumMemory => 'Minder';

  @override
  String get premiumMemoryTagline => 'Husker dig på tværs af chats';

  @override
  String get premiumMemoryDescription =>
      'Gem fakta, præferencer og kontekst, der følger med i alle samtaler. Din model kender dit navn, din kodestil, dit foretrukne sprog og alt andet, du lærer den — hver gang du starter en ny chat.';

  @override
  String get premiumAnalytics => 'Statistikoversigt';

  @override
  String get premiumAnalyticsTagline => 'Kend dit forbrug';

  @override
  String get premiumAnalyticsDescription =>
      'Følg brugte tokens, sendte beskeder, fordeling af modelforbrug og gennemsnitlige svartider. Forstå dine AI-vaner, og optimér din arbejdsgang med flotte diagrammer.';

  @override
  String get premiumCloudApi => 'Cloud-API-udbydere';

  @override
  String get premiumCloudApiTagline => 'Mistral, Anthropic m.fl.';

  @override
  String get premiumCloudApiDescription =>
      'Forbind til cloud-LLM-udbydere side om side med dine lokale modeller. Brug Claude, Gemini og Mistral, når du har brug for topydelse — skift problemfrit mellem lokalt og cloud.';

  @override
  String get premiumExport => 'Avanceret eksport og deling';

  @override
  String get premiumExportTagline => 'Obsidian, Noter, Notion m.fl.';

  @override
  String get premiumExportDescription =>
      'Eksportér samtaler som flot formateret Markdown, PDF eller ren tekst. Del direkte til Obsidian, Apple Noter, Notion eller en hvilken som helst app. Perfekt til at gemme research og indsigter.';

  @override
  String get premiumCompactContext => 'Komprimér kontekst';

  @override
  String get premiumCompactContextTagline =>
      'Chat videre, når vinduet er fyldt';

  @override
  String get premiumCompactContextDescription =>
      'Rul ældre beskeder ud, skær midten væk, eller komprimér en lang chat til et resumé på den samme indlæste model, så et fyldt kontekstvindue ikke stopper samtalen.';

  @override
  String get premiumParamPresets => 'Parameter-presets';

  @override
  String get premiumParamPresetsTagline =>
      'Genereringsindstillinger pr. model og persona';

  @override
  String get premiumParamPresetsDescription =>
      'Gem sampler- og indlæsningsindstillinger pr. model og valgfrie brugerdefinerede parametre på en persona. Gratisversionen bruger de globale standarder, der følger med appen.';

  @override
  String get paramPresetSetFor => 'Angiv parametre for';

  @override
  String get paramPresetGlobalTab => 'Global';

  @override
  String get paramPresetScopeHelpTitle => 'Sådan anvendes parametre';

  @override
  String get paramPresetScopeHelpIntro =>
      'Det mest specifikke lag, der er slået til, vinder. Tilsidesættelser på chatniveau (hvis du angiver dem i en samtale) ligger stadig øverst.';

  @override
  String get paramPresetScopeHelpGlobal =>
      'Standarder for alle modeller, der ikke har deres eget preset. Det er dem, appen leveres med.';

  @override
  String get paramPresetScopeHelpModel =>
      'Når du ændrer indstillinger på fanen for den valgte model, gemmes et preset kun for den model. Brug globale parametre fjerner det, så modellen følger Global igen.';

  @override
  String get paramPresetScopeHelpPersonaTitle => 'Persona';

  @override
  String get paramPresetScopeHelpPersona =>
      'Hvis en persona har en foretrukken model, kan du slå Brug brugerdefinerede parametre til for at tilsidesætte modellens preset (eller Global), mens personaen er aktiv.';

  @override
  String get paramPresetSelectedModelTab => 'Valgt model';

  @override
  String get paramPresetNoModel =>
      'Vælg en model for at gemme et preset for den.';

  @override
  String get paramPresetUsingGlobal => 'Denne model bruger globale parametre.';

  @override
  String get paramPresetUsingCustom =>
      'Denne model har et brugerdefineret preset.';

  @override
  String get paramPresetUseGlobal => 'Brug globale parametre';

  @override
  String get paramPresetUseGlobalSubtitle =>
      'Fjern modellens preset, og gå tilbage til Global.';

  @override
  String get paramPresetModelLocked =>
      'Model-presets kræver Pro. Globale parametre gælder stadig for alle modeller.';

  @override
  String get personaUseCustomParams => 'Brug brugerdefinerede parametre';

  @override
  String get personaUseCustomParamsSubtitle =>
      'Tilsidesæt modellens parametre, mens personaen er aktiv';

  @override
  String get personaAdjustParams => 'Justér parametre';

  @override
  String get personaAdjustParamsSubtitle =>
      'Temperatur, kontekst og andre genereringsindstillinger';

  @override
  String get premiumOnDeviceLlm => 'På enheden Pro';

  @override
  String get premiumOnDeviceLlmTagline => 'Større katalogmodeller og HF-import';

  @override
  String get premiumOnDeviceLlmDescription =>
      'Chat på enheden er gratis med udvalgte startmodeller. Pro låser op for katalogdownloads over 3B parametre og import af dine egne GGUF- eller MLX-modeller fra Hugging Face — gennemse, vælg en kvantisering, og kør helt offline.';

  @override
  String get premiumHfBrowse => 'Hugging Face-import';

  @override
  String get premiumHfBrowseTagline => 'Hent enhver GGUF-model ind';

  @override
  String get premiumHfBrowseDescription =>
      'Søg på Hugging Face, download GGUF-modeller til din enhed eller LM Studio-server, og kør dem i LM Mini. Filtrér efter kompatibilitet, følg downloads i baggrunden, og kom ud over det gratis katalog — ingen API-nøgle påkrævet.';

  @override
  String get onDeviceProviderLabel => 'På enheden';

  @override
  String get onDeviceManageModels => 'Administrer modeller på enheden';

  @override
  String get onDeviceGeneratingHint => 'Genererer på enheden…';

  @override
  String get onDeviceEngineUnavailable =>
      'Motoren på enheden er ikke tilgængelig';

  @override
  String get onDeviceOpenBrowser => 'Åbn modeller på enheden';

  @override
  String get onDeviceManagedHere =>
      'Modeller på enheden administreres i en særskilt oversigt, hvor du kan downloade, fjerne og aktivere dem.';

  @override
  String get onDeviceRemoteImageOnly =>
      'AI på enheden er valgt — fjernadgang bruges kun til billedgenerering og Kokoro-stemme (hvis konfigureret). Chatten bliver på denne enhed.';

  @override
  String get onDeviceProOnly => 'Kun Pro';

  @override
  String get onDeviceInstalled => 'Installeret';

  @override
  String get onDeviceUseModel => 'Brug';

  @override
  String get onDeviceRemoveModel => 'Fjern';

  @override
  String get onDeviceDownloadAnyway => 'Download alligevel';

  @override
  String onDeviceNowUsing(String name) {
    return 'Bruger nu $name på enheden';
  }

  @override
  String get onDeviceEngineFllamaLabel => 'fllama (GGUF)';

  @override
  String onDeviceEngineSwitched(String engine) {
    return 'Skiftet til $engine. Den forrige model blev fjernet fra hukommelsen.';
  }

  @override
  String onDeviceEngineSwitchedCleared(String engine) {
    return 'Skiftet til $engine. Din forrige model er ikke kompatibel med denne motor og blev fravalgt — vælg en under Modeller på enheden.';
  }

  @override
  String get onDeviceImportedLabel => 'Importeret';

  @override
  String get onDeviceFreeLabel => 'Gratis';

  @override
  String get onDeviceProLabel => 'Pro';

  @override
  String get onDeviceMayCrashLabel => 'Kan gå ned';

  @override
  String get onDeviceModelMayCrashTitle => 'Denne model kan gå ned';

  @override
  String onDeviceModelMayCrashMessage(
      String name, String runtimeGb, String deviceRamGb) {
    return '$name kræver cirka $runtimeGb GB hukommelse under kørsel. Din enhed har omkring $deviceRamGb GB til rådighed for apps. Hvis du indlæser alligevel, kan appen fryse eller gå ned.';
  }

  @override
  String get onDeviceContinueLoading => 'Fortsæt indlæsning';

  @override
  String get yearly => 'Årligt';

  @override
  String get monthly => 'Månedligt';

  @override
  String get lifetime => 'Livstid';

  @override
  String get subscriptionLifetimeBadge => 'Betal én gang';

  @override
  String get subscriptionLifetimeDisclaimer =>
      'Engangskøb. Pro-funktioner på din konto, så længe LM Mini udbydes og vedligeholdes. Omfatter ikke gebyrer til tredjeparts-API\'er og omfatter muligvis ikke separat hostede tjenester — se Vilkår.';

  @override
  String subscriptionLifetimeUpgradeDisclaimer(String store) {
    return 'Livstid er et separat engangskøb. Dit nuværende abonnement opsiges ikke automatisk, og vi kan ikke refundere tidligere abonnementsbetalinger. Opsig dit abonnement i $store efter købet.';
  }

  @override
  String get subscriptionUpgradeToLifetime => 'Opgrader til Livstid';

  @override
  String subscriptionUpgradeToLifetimeSubtitle(String price) {
    return 'Betal én gang — $price';
  }

  @override
  String get duplicateSubscriptionDialogTitle => 'Opsig dit abonnement';

  @override
  String duplicateSubscriptionDialogBody(String store) {
    return 'Du har Livstid Pro og et aktivt abonnement. Livstid erstatter ikke dit abonnement automatisk, og vi kan ikke refundere abonnementsbetalinger. Opsig dit abonnement i $store for at undgå yderligere opkrævninger.';
  }

  @override
  String duplicateSubscriptionDialogManage(String store) {
    return 'Åbn $store';
  }

  @override
  String get duplicateSubscriptionDialogDismiss => 'Forstået';

  @override
  String get duplicateSubscriptionNoManageUrl =>
      'Åbn enhedens abonnementsindstillinger for at opsige.';

  @override
  String supportLifetime(String price) {
    return 'Lås op for altid — $price';
  }

  @override
  String get encryptionKey => 'Krypteringsnøgle';

  @override
  String get encryptionEnabled => 'Kryptering: Til';

  @override
  String get encryptionDisabled => 'Kryptering: Fra';

  @override
  String get encryptionKeyDescription =>
      'Nøgle til end-to-end-kryptering af fjernadgang. Skal matche nøglen i LM Mini Home på din Mac.';

  @override
  String get editEncryptionKey => 'Rediger krypteringsnøgle';

  @override
  String get enterEncryptionKey => 'Indtast krypteringsnøgle';

  @override
  String get encryptionKeyUpdated => 'Krypteringsnøgle opdateret';

  @override
  String get thankYouSupport => 'Tak for din støtte!';

  @override
  String get helpingKeepAlive => 'Du er med til at holde LM Mini i live';

  @override
  String get linkSignInMethod =>
      'Tilknyt en loginmetode, så du beholder dit abonnement, hvis du skifter enhed.';

  @override
  String get paywallLinkAccountBody =>
      'Du bruger en anonym konto. Tilknyt Apple eller Google, før du køber, så Pro synkroniseres på tværs af enheder og bevares ved geninstallation.';

  @override
  String get continueAnonymously => 'Fortsæt anonymt';

  @override
  String signedInViaMethod(String method) {
    return 'Logget ind via $method';
  }

  @override
  String get yourSubscriptionSecured => 'Dit abonnement er sikret';

  @override
  String subscriptionManagedThrough(String store) {
    return 'Abonnementet administreres via $store.';
  }

  @override
  String get subscriptionsComingSoon => 'Abonnementer kommer snart';

  @override
  String get premiumPreview =>
      'Premium-funktionerne er ved at blive færdiggjort.\nDu kan slå udviklertilstand til nedenfor for at prøve dem.';

  @override
  String get enableDeveloperPremium => 'Slå udvikler-Premium til';

  @override
  String get disableDeveloperPremium => 'Slå udvikler-Premium fra';

  @override
  String get premiumEnabled => 'Premium slået til (udviklertilsidesættelse)';

  @override
  String get premiumDisabled => 'Premium slået fra';

  @override
  String get welcomeToLmMiniPro => 'Velkommen til LM Mini Pro!';

  @override
  String get connectedRemotely => 'Fjernforbundet';

  @override
  String get pairedNotActive => 'Parret — ikke aktiv';

  @override
  String get accessLmStudioAnywhere => 'Få adgang til LM Studio overalt';

  @override
  String get appStore => 'App Store';

  @override
  String get googlePlayStore => 'Google Play Butik';

  @override
  String get starterAttach => 'Vedhæft';

  @override
  String get starterImages => 'Billeder';

  @override
  String get starterMode => 'Tilstand';

  @override
  String get newGroupChat => 'Ny gruppechat';

  @override
  String get groupChat => 'Gruppechat';

  @override
  String get groupChatMultipleModels => 'Chat med flere modeller';

  @override
  String get groupChatParticipants => 'Deltagere';

  @override
  String get groupChatTurnMode => 'Turtilstand';

  @override
  String get groupChatRoundRobin => 'På skift';

  @override
  String get groupChatManual => 'Manuel';

  @override
  String get groupChatParallelStreaming => 'Parallel streaming';

  @override
  String get groupChatAutoLoadUnload => 'Automatisk indlæsning/udlæsning';

  @override
  String get groupChatStreamAllSimultaneously =>
      'Stream alle deltagere samtidigt';

  @override
  String get groupChatAutoLoadModels =>
      'Indlæs automatisk modeller efter behov';

  @override
  String get groupChatAsk => 'Spørg:';

  @override
  String get groupChatTapToReplyNudge => 'Tryk på den, der skal svare';

  @override
  String get groupChatTrialBannerTitle => 'Gruppechat — gratis i 7 dage!';

  @override
  String get groupChatTrialBannerBody =>
      'Prøv Gruppechat gratis i 7 dage med op til 2 AI-personaer. Opgrader til LM Mini Pro for ubegrænset antal deltagere og permanent adgang.';

  @override
  String groupChatTrialDaysLeft(int days) {
    return '$days dage tilbage af din prøveperiode';
  }

  @override
  String get groupChatTrialExpired =>
      'Din 7-dages prøveperiode for Gruppechat er slut. Opgrader til Pro for at fortsætte.';

  @override
  String get groupChatTrialGetPro => 'Få Pro';

  @override
  String get groupChatTrialDismiss => 'Forstået';

  @override
  String get groupChatBetaTitle => 'Gruppechat';

  @override
  String get groupChatBetaSubtitle => 'Én samtale. Flere AI-hjerner.';

  @override
  String get groupChatBetaPremiumNote =>
      'Gruppechat er i øjeblikket i beta og er tilgængelig for alle som en gratis forhåndsvisning';

  @override
  String get groupChatBetaBugReport =>
      'Har du fundet en fejl? Gå til Indstillinger → Funktionsønsker og support for at rapportere den og få prioriteret hjælp.';

  @override
  String get groupChatBetaFreeNote =>
      'Du har 7 dages gratis adgang med op til 2 personaer. Opgrader til Pro for ubegrænset antal personaer og permanent adgang.';

  @override
  String get groupChatBetaFeaturePersona =>
      'Hver persona drives af sin egen model';

  @override
  String get groupChatBetaFeatureSystem => 'Unik personlighed pr. systemprompt';

  @override
  String get groupChatBetaFeatureConvo => 'Alt i én fælles samtale';

  @override
  String get groupChatBetaStartFree => 'Start gratis prøveperiode';

  @override
  String get groupChatBetaStartPremium => 'Prøv Gruppechat';

  @override
  String get groupChatBetaLearnMore => 'Få Pro';

  @override
  String get premiumGroupChat => 'Gruppechat';

  @override
  String get premiumGroupChatTagline => 'Samtaler med flere personaer';

  @override
  String get premiumGroupChatDescription =>
      'Chat med flere AI-personaer i én tråd — hver med sin egen model, avatar og personlighed. Opsætning er gratis; at sende beskeder kræver LM Mini Pro.';

  @override
  String get groupChatProRequiredTitle => 'Gruppechat kræver Pro';

  @override
  String get groupChatProRequiredBody =>
      'Du kan sætte Gruppechat op gratis. Opgrader til LM Mini Pro for at starte chatten og sende beskeder med flere AI-personaer.';

  @override
  String get groupChatProRequiredUpgrade => 'Opgrader til Pro';

  @override
  String get groupChatLockedBanner =>
      'Gruppechat er skrivebeskyttet uden Pro. Opgrader for at sende nye beskeder.';

  @override
  String get premiumArena => 'Arena Pro';

  @override
  String get premiumArenaTagline => 'Egne kapløb, cloud-modeller og historik';

  @override
  String get premiumArenaDescription =>
      'Det er gratis at finde din model. Pro låser op for kapløb med egne prompts, cloud-modeller i Arena og privat kapløbshistorik med diagrammer.';

  @override
  String get startLabel => 'Start';

  @override
  String groupChatInviteUpTo(int count) {
    return 'Invitér op til $count AI-modeller til at chatte sammen. Hver kan have sin egen persona, avatar og systemprompt.';
  }

  @override
  String get groupChatPremiumParticipantsNote =>
      'Premium giver op til 5 deltagere pr. gruppechat.';

  @override
  String get groupChatUserNameHint =>
      'Hvad AI\'erne skal kalde dig (f.eks. Alex)';

  @override
  String get groupChatScenarioLabel => 'Scenarie / om dig selv (valgfrit)';

  @override
  String get groupChatScenarioHint =>
      'f.eks. \"Vi er kolleger i en tech-startup. Jeg er produktchef og beder teamet om råd.\"';

  @override
  String get groupChatTurnModeRoundRobinDescription =>
      'På skift — alle modeller svarer i rækkefølge';

  @override
  String get groupChatTurnModeManualDescription =>
      'Manuel — skriv @Navn for at vælge, hvem der svarer';

  @override
  String get groupChatReplyToUserOnlyLabel => 'Svar kun til dig';

  @override
  String get groupChatReplyToUserOnlySubtitle =>
      'Hver AI ignorerer de andre AI\'er — bedst til mindre modeller';

  @override
  String get groupChatWhosInChat => 'Hvem er med i chatten?';

  @override
  String get groupChatTapToInvite =>
      'Tryk på personer nedenfor for at invitere dem';

  @override
  String get groupChatAddPeople => 'Tilføj personer';

  @override
  String get groupChatInTheRoom => 'I rummet';

  @override
  String get groupChatNeedTwo => 'Tilføj mindst 2 for at starte';

  @override
  String get groupChatTakeTurnsTitle => 'Skiftes til at svare';

  @override
  String get groupChatTakeTurnsSubtitle =>
      'Alle svarer i rækkefølge, én efter én';

  @override
  String get groupChatTalkMentionedTitle => 'Tal, når du bliver nævnt';

  @override
  String get groupChatTalkMentionedSubtitle =>
      'Hvis en AI nævner en anden, kan den person blande sig';

  @override
  String get groupChatIChooseTitle => 'Jeg vælger, hvem der taler';

  @override
  String get groupChatIChooseSubtitle => 'Kun den person, du @nævner, svarer';

  @override
  String get groupChatHowTheyTalk => 'Sådan taler de';

  @override
  String get groupChatAboutYou => 'Om dig';

  @override
  String get groupChatSceneLabel => 'Scene (valgfrit)';

  @override
  String get groupChatSceneHint =>
      'f.eks. Vi er kolleger, der brainstormer på en produktidé';

  @override
  String get groupChatAutoLoadTitle => 'Spar hukommelse med lokale modeller';

  @override
  String get groupChatAutoLoadSubtitle =>
      'Fjern én model fra hukommelsen, før den næste indlæses — nyttigt, når deltagerne bruger forskellige modeller fra LM Studio, Ollama eller på enheden';

  @override
  String get groupChatMoreOptions => 'Flere muligheder';

  @override
  String get groupChatHelpTooltip => 'Sådan fungerer Gruppechat';

  @override
  String get groupChatHelpTitle => 'Sådan fungerer Gruppechat';

  @override
  String get groupChatHelpIntro =>
      'Invitér mindst to AI-personer til én samtale. Hver kan bruge sin egen model og personlighed.';

  @override
  String get groupChatHelpTakeTurns =>
      'Skiftes til at svare: alle AI\'er svarer på din besked i rækkefølge.';

  @override
  String get groupChatHelpMentioned =>
      'Tal, når du bliver nævnt: når nogen har svaret, kan en anden AI fortsætte, hvis den blev nævnt.';

  @override
  String get groupChatHelpManual =>
      'Jeg vælger, hvem der taler: brug @Navn, så kun den person svarer.';

  @override
  String get groupChatHelpMemory =>
      'Spar hukommelse: for lokale modeller fjernes den forrige model fra hukommelsen, før den næste indlæses, så telefoner og pc\'er med mindre RAM stadig kan køre en gruppe.';

  @override
  String get groupChatHelpProvider =>
      'Tryk på en person i rummet for at skifte udbyder og model når som helst.';

  @override
  String get groupChatStartProGate => 'Pro kræves for at starte';

  @override
  String get groupChatFixBeforeStart =>
      'Ret de markerede personer, før du starter.';

  @override
  String get groupChatEditPerson => 'Rediger person';

  @override
  String get groupChatProviderAndModel => 'Udbyder og model';

  @override
  String get groupChatChooseProviderModel => 'Vælg udbyder og model';

  @override
  String get groupChatParallelEasy => 'Svar på samme tid';

  @override
  String get groupChatParallelEasySubtitle =>
      'Når flere AI\'er skal svare, streames de samtidigt';

  @override
  String get noModelsAvailableConnectLmStudio =>
      'Ingen modeller tilgængelige. Opret forbindelse til LM Studio først.';

  @override
  String get addModelLabel => 'Tilføj model';

  @override
  String modelNumber(int number) {
    return 'Model $number';
  }

  @override
  String groupChatParticipantInfo(String name, String model) {
    return '$name\nModel: $model';
  }

  @override
  String get customPromptSet => 'Brugerdefineret prompt angivet';

  @override
  String get removeLabel => 'Fjern';

  @override
  String get displayNameLabel => 'Visningsnavn';

  @override
  String get displayNameHint => 'f.eks. Professor, Koder, Kunstner';

  @override
  String get customRequestHeaders => 'Brugerdefinerede request-headere';

  @override
  String get customRequestHeadersSubtitle =>
      'Valgfrie headere, der føjes til alle LM Studio-forespørgsler';

  @override
  String get customRequestHeadersHelp =>
      'Brug dette til reverse proxies eller auth-gateways, der kræver ekstra headere (f.eks. Cloudflare Access-servicetokens, et internt token under et brugerdefineret headernavn osv.). Headerne sendes med alle forespørgsler til din LM Studio-server.';

  @override
  String get cloudflareAccessSection => 'Cloudflare Access (servicetoken)';

  @override
  String get cloudflareAccessHelp =>
      'Hvis din LM Studio ligger bag en Cloudflare Access-politik, skal du indsætte servicetokenets Client ID og Secret her. De sendes som CF-Access-Client-Id og CF-Access-Client-Secret med alle forespørgsler, så appen kan godkende uden et interaktivt SSO-login i browseren.';

  @override
  String get cfAccessClientIdLabel => 'CF-Access-Client-Id';

  @override
  String get cfAccessClientSecretLabel => 'CF-Access-Client-Secret';

  @override
  String get addHeader => 'Tilføj header';

  @override
  String get removeHeader => 'Fjern header';

  @override
  String get headerNameLabel => 'Headernavn';

  @override
  String get headerValueLabel => 'Headerværdi';

  @override
  String headersConfigured(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count headere konfigureret',
      one: '1 header konfigureret',
    );
    return '$_temp0';
  }

  @override
  String get noCustomHeaders => 'Ingen brugerdefinerede headere';

  @override
  String get comfyUiUseNegativePromptTitle => 'Brug negativ prompt';

  @override
  String get comfyUiUseNegativePromptSubtitle =>
      'Slået fra som standard for ComfyUI. Når den er slået fra, sendes ingen negativ prompt til workflowet.';

  @override
  String get documentationTitle => 'Dokumentation';

  @override
  String get documentationSubtitle =>
      'Opsætningsguides til Gruppechat, ComfyUI, tastaturadfærd og mere';

  @override
  String get changelogTitle => 'Ændringslog';

  @override
  String get changelogSubtitle => 'Versionshistorik og opdateringer';

  @override
  String get enableCustomHeaders => 'Slå brugerdefinerede headere til';

  @override
  String get enableCustomHeadersSubtitle =>
      'Føj ekstra HTTP-headere til alle LM Studio-forespørgsler';

  @override
  String deleteMemoriesCount(int count) {
    return 'Slet $count minder?';
  }

  @override
  String get deleteMemoriesConfirm => 'Disse minder fjernes permanent.';

  @override
  String get moveToCategory => 'Flyt til kategori';

  @override
  String nSelected(int count) {
    return '$count valgt';
  }

  @override
  String movedToCategory(String category) {
    return 'Flyttet til $category';
  }

  @override
  String get moveCategoryTooltip => 'Flyt kategori';

  @override
  String get memoryScreenSubtitle =>
      'Fakta, som AI\'en husker om dig på tværs af chats.';

  @override
  String get rememberMe => 'Husk mig';

  @override
  String get rememberMeSubtitle => 'Brug gemte noter i fremtidige samtaler';

  @override
  String get memoryPerPersona => 'Hold private noter adskilt';

  @override
  String get memoryPerPersonaSubtitle =>
      'Noter markeret som private bliver hos deres persona. Karakternoter holdes altid adskilt.';

  @override
  String get memoryOnDeviceExtraction => 'Lær minder på enheden';

  @override
  String get memoryOnDeviceExtractionSubtitle =>
      'Lad også den lokale model udtrække fakta. Bruger ekstra batteri.';

  @override
  String get memoryScopeGlobal => 'Alle';

  @override
  String get memoryScopeGlobalSubtitle => 'Tilgængelig i alle chats';

  @override
  String get memoryScopePrivate => 'Privat for persona';

  @override
  String get memoryScopePrivateSubtitle =>
      'Fakta om dig, som kun denne persona ser. Den kan ikke se dine delte minder';

  @override
  String get memoryScopeLore => 'Karakternoter';

  @override
  String get memoryScopeLoreSubtitle =>
      'Rollespilsdetaljer for denne karakter, som aldrig behandles som fakta om dig. Den kan ikke se dine delte minder';

  @override
  String get memoryVisibility => 'Synlighed';

  @override
  String get memoryChangeVisibility => 'Skift synlighed';

  @override
  String get memoryScopeFilterAll => 'Alle';

  @override
  String get memoryOrphaned => 'Forældreløse';

  @override
  String get memoryOrphanedHint =>
      'Disse noter tilhører en persona, der ikke længere findes, så ingen chat kan se dem. Reparér dem for at få dem tilbage.';

  @override
  String get memoryMakeGlobal => 'Gør tilgængelig for alle';

  @override
  String get memorySearchHint => 'Søg i noter';

  @override
  String memoryNoSearchResults(String query) {
    return 'Ingen noter matcher \"$query\"';
  }

  @override
  String get memoryPickPersona => 'Vælg en persona';

  @override
  String memoryMovedToScope(String scope) {
    return 'Flyttet til $scope';
  }

  @override
  String memoryCountForPersona(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minder',
      one: '1 minde',
      zero: 'Ingen minder',
    );
    return '$_temp0';
  }

  @override
  String get personaMemoryWriteScope => 'Gem nye minder som';

  @override
  String get personaMemoryWriteScopeSubtitle =>
      'Hvor fakta fra denne personas chats bliver gemt';

  @override
  String get memoryBrowseSection => 'Gennemse';

  @override
  String get memoryMultiSelectTip =>
      'Tip: hold fingeren på en note for at vælge flere.';

  @override
  String get memoryEmptyFilteredHint =>
      'Tilføj en note, eller vælg en anden kategori.';

  @override
  String get memoryEmptyHint =>
      'Gem lidt om dig selv — navn, præferencer, projekter — så chats føles personlige.';

  @override
  String get memoryShareWith => 'Del med';

  @override
  String get memoryEveryone => 'Alle';

  @override
  String get memoryEveryoneSubtitle => 'Tilgængelig i alle chats';

  @override
  String get memoryNoPersonasHint =>
      'Ingen personaer endnu. Opret en i Indstillinger → Personaer.';

  @override
  String get memoryNewNote => 'Ny note';

  @override
  String get memoryNoteHint =>
      'f.eks. Jeg foretrækker korte svar og bor i Berlin';

  @override
  String get memoryEditNote => 'Rediger note';

  @override
  String monthsAgo(int count) {
    return '$count md. siden';
  }

  @override
  String get moreTooltip => 'Mere';

  @override
  String get closeSearch => 'Luk søgning';

  @override
  String get moveTooltip => 'Flyt';

  @override
  String get chatsTab => 'Chats';

  @override
  String get groupsTab => 'Grupper';

  @override
  String get foldersTooltip => 'Mapper';

  @override
  String get newFolder => 'Ny mappe';

  @override
  String get tapToReturnToCall => 'Tryk for at vende tilbage til opkaldet';

  @override
  String get selectConversation => 'Vælg en samtale';

  @override
  String get selectConversationHint =>
      'Vælg en fra listen, eller start en ny chat.';

  @override
  String get noGroupChatsYet => 'Ingen gruppechats endnu';

  @override
  String get noGroupChatsSubtitle =>
      'Start en samtale med flere personaer for at chatte med flere AI\'er på én gang.';

  @override
  String get newPersonaShort => 'Ny';

  @override
  String get downloadOnDeviceModelTitle => 'Download en model til enheden';

  @override
  String get downloadOnDeviceModelBody =>
      'Download en model for at chatte uden en pc, eller tilslut LM Studio / Ollama.';

  @override
  String get browseModels => 'Gennemse modeller';

  @override
  String get waitingForMac => 'Venter på Mac';

  @override
  String get waitingForMacBody =>
      'Tilslut din iPhone til din Mac med et USB-kabel, åbn derefter LM Mini på Mac, og slå Del med telefon til (USB-bro).';

  @override
  String get arenaMode => 'Arena-tilstand';

  @override
  String get voiceWhisperSizeInfoTitle => 'Større modeller hører bedre';

  @override
  String get voiceWhisperSizeInfoBody =>
      'Større lyttemodeller er som regel mere præcise, især med accenter og baggrundsstøj. De bruger også mere lagerplads og kan være lidt langsommere at indlæse.';

  @override
  String get voiceRemoveListeningModelTitle => 'Fjern lyttemodel?';

  @override
  String get voiceRemoveListeningModelBody =>
      'Dette frigør lagerplads. Stemmeopkald og mikrofonen skal bruge modellen igen, før offline-lytning virker.';

  @override
  String get voiceTtsOnDeviceNeural => 'Downloadet stemme';

  @override
  String get voiceTtsPcVoice => 'Pc-stemme';

  @override
  String get voiceTtsSystemVoice => 'Systemstemme';

  @override
  String get voiceTtsOnDeviceHint =>
      'Naturlige stemmer, du downloader. Virker uden internet.';

  @override
  String get voiceTtsPcHint =>
      'Brug en stemmemodel på din computer via Del med telefon';

  @override
  String get voiceTtsSystemHint => 'Telefonens stemmer — klar med det samme';

  @override
  String get voiceSttOnDevice => 'På denne enhed';

  @override
  String get voiceSttWhisperHint => 'Offline-model — som regel mere præcis';

  @override
  String get voiceSttSystemHint => 'Indbygget genkendelse — hurtigt og enkelt';

  @override
  String get voiceSttSystemUnavailableOnMac => 'Kræver download';

  @override
  String get voiceSttMacosRequiresWhisper =>
      'App Store-versioner bruger Whisper på enheden til lytning. Download en model for at slå det til.';

  @override
  String get voiceSttMacosSystemOptionSubtitle =>
      'Download Whisper for at slå lytning til';

  @override
  String get voiceSttMacosDownloadWhisper =>
      'Download Whisper for at slå lytning til';

  @override
  String get voiceSettingsIntro =>
      'Hvordan svar læses op, og hvordan din stemme bliver forstået.';

  @override
  String get voiceSectionReady => 'Klar';

  @override
  String get voiceSectionSpeaking => 'Tale';

  @override
  String get voiceSectionListening => 'Lytning';

  @override
  String get voiceSectionConversation => 'Samtale';

  @override
  String get voiceStatusSpeaking => 'Taler';

  @override
  String get voiceStatusListening => 'Lytter';

  @override
  String get voiceHowISpeak => 'Sådan taler jeg';

  @override
  String get voiceImportPack => 'Importér stemmepakke';

  @override
  String get voiceImportPackSubtitle =>
      'Indsæt en GitHub-URL til en stemmepakke';

  @override
  String get voiceHowIHearYou => 'Sådan hører jeg dig';

  @override
  String get voiceHowIHearYouSubtitle =>
      'Vælg, hvordan din tale omdannes til tekst.';

  @override
  String get voiceListeningModel => 'Lyttemodel';

  @override
  String get voiceAboutModelSizes => 'Om modelstørrelser';

  @override
  String get voicePauseBeforeSend => 'Pause før afsendelse';

  @override
  String get voicePauseBeforeSendSubtitle =>
      'Hvor længe der ventes, efter du holder op med at tale';

  @override
  String get voiceListeningLimit => 'Lyttegrænse';

  @override
  String get voiceListeningLimitSubtitle =>
      'Længste periode, før mikrofonen genstarter';

  @override
  String get voiceQuickTip => 'Hurtigt tip';

  @override
  String get voiceQuickTipBody =>
      'Download et sprog under Stemmepakker for at få en mere naturlig stemme. Systemstemmen virker med det samme.';

  @override
  String get voiceTestSampleHint =>
      'Hør en kort prøve med dine nuværende indstillinger';

  @override
  String get voiceTestNoPackReady =>
      'Download et sprog under Stemmepakker, og prøv derefter Test stemme.';

  @override
  String get voiceChooseListeningModel => 'Tryk for at vælge en lyttemodel';

  @override
  String get voiceModelReady => 'Klar';

  @override
  String get voiceNeedsDownload => 'Kræver download';

  @override
  String get voiceDownloaded => 'Downloadet';

  @override
  String get voiceDownloadFailed => 'Download mislykkedes';

  @override
  String get voiceFinishingSetup => 'Færdiggør opsætning…';

  @override
  String get voiceDownloadingListeningModel => 'Downloader lyttemodel…';

  @override
  String get voiceDownloadingVoice => 'Downloader stemme…';

  @override
  String get voiceStartingDownload => 'Starter download…';

  @override
  String get voiceReady => 'Stemme klar';

  @override
  String get voiceWarmingUp => 'Varmer op…';

  @override
  String get voiceReadyToSpeak => 'Klar til at tale';

  @override
  String get voiceDownloadOnDevice => 'Download stemme til enheden';

  @override
  String get voiceDownloadFailedRetry =>
      'Download mislykkedes — tryk for at prøve igen';

  @override
  String get voiceSpokenReplyLanguage => 'Sprog for talte svar';

  @override
  String get voiceSpokenReplyLanguageSubtitle =>
      'Sproget, der bruges, når assistenten læser beskeder højt.';

  @override
  String get voiceRecognitionLanguage => 'Genkendelsessprog';

  @override
  String get voiceRecognitionLanguageSubtitle =>
      'Bruges til tekstmikrofonen og Stemmeopkald — kan være et andet end for talte svar.';

  @override
  String get voiceEngineTitle => 'Talestemme';

  @override
  String get voiceEngineSubtitle => 'Vælg, hvor talestemmen kommer fra.';

  @override
  String get voiceChooseAVoice => 'Vælg en stemme';

  @override
  String get voiceChooseAVoiceSubtitle =>
      'Letgenkendelige navne til tale på enheden.';

  @override
  String get voiceUseSystemDefault => 'Brug systemets standardstemme';

  @override
  String get welcomeWizardTitleGetStarted => 'Kom i gang';

  @override
  String get welcomeWizardTitleYourSetup => 'Din opsætning';

  @override
  String get welcomeWizardTitleLookAndFeel => 'Udseende';

  @override
  String get welcomeWizardTitleAlmostDone => 'Næsten færdig';

  @override
  String get welcomeWizardTitleSetup => 'Opsætning';

  @override
  String get welcomeWizardLmStudioSubtitle =>
      'Kør modeller på din Mac eller pc';

  @override
  String get welcomeWizardOllamaSubtitle => 'Populær lokal server';

  @override
  String get welcomeWizardOmlxSubtitle => 'Desktopserver til Apple Silicon';

  @override
  String get welcomeWizardJanSubtitle => 'Lokale modeller fra appen JAN AI';

  @override
  String get welcomeWizardUnslothSubtitle => 'Unsloth Desktop på din computer';

  @override
  String get welcomeWizardThemeSubtitle =>
      'Vælg et udseende, du kan lide. Du kan altid ændre det.';

  @override
  String get welcomeWizardModelReady => 'Klar';

  @override
  String get welcomeWizardConnected => 'Forbundet';

  @override
  String get welcomeWizardServerFound => 'Server fundet';

  @override
  String get welcomeWizardRequiresApiKey => 'Kræver API-nøgle';

  @override
  String welcomeWizardModelsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modeller fundet',
      one: '1 model fundet',
    );
    return '$_temp0';
  }

  @override
  String get welcomeWizardLocalNetworkTitle => 'Tillad netværksadgang';

  @override
  String get welcomeWizardLocalNetworkBody =>
      'Du bliver bedt om at tillade adgang til det lokale netværk. Tillad det, så LM Mini kan finde LM Mini Home, LM Studio eller Ollama, der kører på din computer.';

  @override
  String get welcomeWizardLocalNetworkAllow => 'Tillad';

  @override
  String get welcomeWizardDownloadKeepsGoing =>
      'Du kan forlade denne skærm — downloaden fortsætter, også hvis du forlader appen.';

  @override
  String get welcomeWizardDownloadFailed =>
      'Download mislykkedes. Tryk for at prøve igen.';

  @override
  String get welcomeWizardAiDownloadingTitle => 'AI\'en downloades';

  @override
  String get welcomeWizardAiDownloadingBody =>
      'Du kan chatte, så snart den perfekte AI til din telefon er klar. Det er en engangsdownload.';

  @override
  String get onDeviceModels => 'Modeller på enheden';

  @override
  String get transcription => 'Transskription';

  @override
  String get widgetSettings => 'Widgetindstillinger';

  @override
  String get widgetSettingsSubtitle => 'Konfigurer widgets til hjemmeskærmen';

  @override
  String get setUpShortcuts => 'Opsæt Genveje';

  @override
  String get shareArenaSpeedResults => 'Del hastighedsresultater fra Arena';

  @override
  String get browseOnDeviceModels => 'Gennemse modeller på enheden';

  @override
  String get homeDownloadModel => 'Download model';

  @override
  String get usbMode => 'USB-tilstand';

  @override
  String get usbModeHowItWorks => 'Sådan fungerer USB-tilstand';

  @override
  String get switchToUsbTitle => 'Skift fra Fjernadgang til USB?';

  @override
  String get switchLabel => 'Skift';

  @override
  String usbModeStartFailed(String error) {
    return 'Kunne ikke starte USB-tilstand: $error';
  }

  @override
  String get usbModeHowToUse => 'Sådan gør du:';

  @override
  String get openLmminiCom => 'Åbn lmmini.com';

  @override
  String get tapToUseServer => 'Tryk for at bruge denne server';

  @override
  String get memoryPersonaFallback => 'Persona';

  @override
  String get voicePickSystemVoiceSubtitle =>
      'Vælg en indbygget stemme til talte svar.';

  @override
  String get chooseFromGallery => 'Vælg fra galleri';

  @override
  String get galleryLimitsSubtitle =>
      'Billeder op til 10 MB · Videoer op til 200 MB';

  @override
  String get recordVideo => 'Optag en video';

  @override
  String attachmentsCount(int count, int max) {
    return 'Vedhæftninger ($count/$max)';
  }

  @override
  String get viewProfile => 'Se profil';

  @override
  String get personaAndModel => 'Persona og model';

  @override
  String get chatOptions => 'Chatindstillinger';

  @override
  String get chatTab => 'Chat';

  @override
  String get voiceTab => 'Stemme';

  @override
  String get craftingPersona => 'Skaber persona…';

  @override
  String get randomPersona => 'Overrask mig';

  @override
  String get savePersona => 'Gem persona';

  @override
  String get downloadFinished => 'Download færdig.';

  @override
  String get downloadCancelled => 'Download annulleret.';

  @override
  String get downloadCancelFailed =>
      'Kunne ikke annullere i LM Studio. Stop den i LM Studios liste over downloads.';

  @override
  String get newsBriefing => 'Nyhedsoverblik';

  @override
  String get refreshNow => 'Opdater nu';

  @override
  String get noBriefingYet => 'Intet overblik endnu';

  @override
  String get newsSetPromptFirst =>
      'Angiv først en prompt til nyhedswidgetten i Widgetindstillinger.';

  @override
  String get newsRefreshed => 'Nyheder opdateret.';

  @override
  String newsRefreshFailed(String error) {
    return 'Opdatering mislykkedes: $error';
  }

  @override
  String get themesTitle => 'Temaer';

  @override
  String get createLabel => 'Opret';

  @override
  String get browseLabel => 'Gennemse';

  @override
  String get signInToUploadThemes => 'Log ind for at uploade temaer';

  @override
  String get deleteThemeTitle => 'Slet tema?';

  @override
  String deleteThemeConfirm(String name) {
    return 'Fjern \"$name\" fra dine downloadede temaer?';
  }

  @override
  String get uploadToCommunity => 'Upload til fællesskabet';

  @override
  String get installedLabel => 'Installeret';

  @override
  String get getLabel => 'Hent';

  @override
  String get bestForYou => 'Bedst til dig';

  @override
  String get loadingLabel => 'Indlæser';

  @override
  String get loadedLabel => 'Indlæst';

  @override
  String get notLoadedLabel => 'Ikke indlæst';

  @override
  String get reasoningLabel => 'Ræsonnering';

  @override
  String get imagesLabel => 'Billeder';

  @override
  String get detailsTooltip => 'Detaljer';

  @override
  String get transcribeAudio => 'Transskribér lyd';

  @override
  String get transcribeAudioSubtitle =>
      'Upload lyd, og spørg AI om transskriptionen';

  @override
  String get trimSection => 'Beskær afsnit';

  @override
  String get includeTimestamps => 'Medtag tidsstempler';

  @override
  String get phrasesLabel => 'Sætninger';

  @override
  String get wordsLabel => 'Ord';

  @override
  String get transcriptionLanguage => 'Transskriptionssprog';

  @override
  String get searchLanguages => 'Søg i sprog…';

  @override
  String get transcribe => 'Transskribér';

  @override
  String get shareTranscript => 'Del transskription';

  @override
  String get transcriptionContextLargeToast =>
      'Disse transskriptioner kan være for store til modellens kontekst. Forgren fra en tidligere besked, hvis svarene bliver ufuldstændige.';

  @override
  String get transcriptionSubtitlesOn => 'Undertekster til';

  @override
  String get transcriptionSubtitlesOff => 'Undertekster fra';

  @override
  String get transcriptionFullClip => 'Hele klippet';

  @override
  String get transcriptionJobRunning => 'Transskriberer…';

  @override
  String get transcriptionJobDone => 'Transskriberet';

  @override
  String get transcriptionJobFailed => 'Transskription mislykkedes';

  @override
  String get branchFromHere => 'Forgren herfra';

  @override
  String get memoryUpdates => 'Opdateringer af minder';

  @override
  String get promptWriteEmail => 'Skriv en e-mail';

  @override
  String get promptWriteEmailBody =>
      'Hjælp mig med at skrive en klar og venlig e-mail til ';

  @override
  String get promptGiveIdeas => 'Giv mig idéer';

  @override
  String get promptGiveIdeasBody =>
      'Brainstorm kreative idéer sammen med mig om ';

  @override
  String get promptExplainSimply => 'Forklar enkelt';

  @override
  String get promptExplainSimplyBody => 'Forklar dette med enkle ord: ';

  @override
  String get promptFixWriting => 'Ret min tekst';

  @override
  String get promptFixWritingBody =>
      'Forbedr denne tekst, så den bliver klarere og får en bedre tone:\n\n';

  @override
  String get promptHelpStudy => 'Hjælp mig med at læse op';

  @override
  String get promptHelpStudyBody => 'Hjælp mig med at læse op på dette emne: ';

  @override
  String get promptPlanTrip => 'Planlæg en rejse';

  @override
  String get promptPlanTripBody => 'Hjælp mig med at planlægge en rejse til ';

  @override
  String get promptSummarize => 'Opsummér dette';

  @override
  String get promptSummarizeBody => 'Opsummér dette klart og tydeligt:\n\n';

  @override
  String get promptChecklist => 'Lav en tjekliste';

  @override
  String get promptChecklistBody => 'Lav en praktisk tjekliste til ';

  @override
  String get promptFunFact => 'Fortæl mig et sjovt faktum';

  @override
  String get promptFunFactBody => 'Fortæl mig et sjovt faktum om ';

  @override
  String get promptQuizMe => 'Quiz mig';

  @override
  String get promptQuizMeBody => 'Quiz mig i ';

  @override
  String get promptRoleplay => 'Lav rollespil med mig';

  @override
  String get promptRoleplayBody => 'Lad os lave rollespil. Du er ';

  @override
  String get promptCodeHelp => 'Hjælp til kode';

  @override
  String get promptCodeHelpBody => 'Hjælp mig med dette kodeproblem:\n\n';

  @override
  String get promptDraftReply => 'Skriv et svar';

  @override
  String get promptDraftReplyBody => 'Skriv et høfligt svar på dette:\n\n';

  @override
  String get promptPracticeInterview => 'Øv jobsamtale';

  @override
  String get promptPracticeInterviewBody =>
      'Øv jobsamtalespørgsmål med mig til ';

  @override
  String get promptMealIdeas => 'Madidéer';

  @override
  String get promptMealIdeasBody => 'Foreslå retter, jeg kan lave med ';

  @override
  String get promptWorkoutPlan => 'Træningsplan';

  @override
  String get promptWorkoutPlanBody => 'Lav en enkel træningsplan til ';

  @override
  String get promptTranslateCasually => 'Oversæt uformelt';

  @override
  String get promptTranslateCasuallyBody =>
      'Oversæt dette i en uformel tone:\n\n';

  @override
  String get promptNameIdeas => 'Navneidéer';

  @override
  String get promptNameIdeasBody => 'Brainstorm navneidéer til ';

  @override
  String get promptProsCons => 'Fordele og ulemper';

  @override
  String get promptProsConsBody => 'Oplist fordele og ulemper ved ';

  @override
  String get promptRewriteShorter => 'Skriv kortere';

  @override
  String get promptRewriteShorterBody =>
      'Omskriv dette, så det bliver kortere og klarere:\n\n';

  @override
  String get promptTeachVocab => 'Lær mig ord';

  @override
  String get promptTeachVocabBody => 'Lær mig nyttige ord og udtryk om ';

  @override
  String get promptStoryTime => 'Historietid';

  @override
  String get promptStoryTimeBody => 'Fortæl en kort historie om ';

  @override
  String get promptDebugWithMe => 'Fejlfind med mig';

  @override
  String get promptDebugWithMeBody => 'Hjælp mig med at fejlfinde dette:\n\n';

  @override
  String get promptDailyMotivation => 'Dagens motivation';

  @override
  String get promptDailyMotivationBody =>
      'Giv mig et kort motiverende skub om ';

  @override
  String get promptPlayDnd => 'Spil DnD';

  @override
  String get promptPlayDndBody => 'Lad os spille et kort D&D-eventyr. Jeg er ';

  @override
  String get promptWordChain => 'Ordkæde';

  @override
  String get promptWordChainBody => 'Lad os lege ordkæde. Start med: ';

  @override
  String get promptRiddleDuel => 'Gådeduel';

  @override
  String get promptRiddleDuelBody => 'Giv mig en gåde, jeg skal løse.';

  @override
  String get promptWouldYouRather => 'Hvad vil du helst';

  @override
  String get promptWouldYouRatherBody =>
      'Stil mig et sjovt hvad-vil-du-helst-spørgsmål.';

  @override
  String get promptEscapeRoom => 'Escape room';

  @override
  String get promptEscapeRoomBody =>
      'Start en kort tekstbaseret escape room-gåde til mig.';

  @override
  String get promptTriviaBattle => 'Triviadyst';

  @override
  String get promptTriviaBattleBody => 'Quiz mig med paratviden om ';

  @override
  String get promptStoryRpg => 'Historie-RPG';

  @override
  String get promptStoryRpgBody =>
      'Start et kort historie-RPG. Min karakter er ';

  @override
  String get promptGuessNumber => 'Gæt tallet';

  @override
  String get promptGuessNumberBody =>
      'Lad os lege gæt tallet. Tænk på et tal mellem 1 og 100.';

  @override
  String get promptTwoTruths => 'To sandheder og en løgn';

  @override
  String get promptTwoTruthsBody =>
      'Lad os lege to sandheder og en løgn. Du starter.';

  @override
  String get promptReadMyFile => 'Læs min fil';

  @override
  String get promptWhatIsImage => 'Hvad viser billedet';

  @override
  String get promptTakePhoto => 'Tag et billede';

  @override
  String get promptTranscribeAudio => 'Transskribér lyd';

  @override
  String get promptPersonaGenerator => 'Persona-generator';

  @override
  String get personaShareMemoryCategoriesLabel => 'Kategorier, der deles';

  @override
  String get personaShareMemoryCategoriesSubtitle =>
      'Vælg, hvilke typer minder denne persona kan bruge i chats.';

  @override
  String get chooseFaceForBubbles => 'Vælg ansigt til bobler';

  @override
  String get moveMemories => 'Flyt minder';

  @override
  String get deletePersonaAndMemories => 'Slet persona + minder';

  @override
  String get moveMemoriesTo => 'Flyt minder til…';

  @override
  String get globalSharedMemories => 'Global (deles med alle personaer)';

  @override
  String personaMemoriesAssignedHint(int count, String name) {
    return '$count minde(r) er knyttet til \"$name\".\nVælg, hvad der skal ske med dem:';
  }

  @override
  String get homeSyncTitle => 'Hold chats synkroniseret?';

  @override
  String homeSyncBodyBoth(int phoneChats, int macChats) {
    return 'Denne telefon har $phoneChats chats, og LM Mini Home har $macChats. Slå synkronisering til for at flette samtaler og mapper, så du kan fortsætte på begge enheder. Bruger dit eksisterende krypterede relæ.';
  }

  @override
  String get homeSyncBodyPhoneOnly =>
      'Kopiér chats og mapper fra denne telefon til LM Mini Home, og hold dem derefter synkroniseret via dit krypterede relæ.';

  @override
  String get homeSyncBodyMacOnly =>
      'Hent chats og mapper fra LM Mini Home til denne telefon, og hold dem derefter synkroniseret via dit krypterede relæ.';

  @override
  String get homeSyncBodyGeneric =>
      'Flet samtaler og mapper mellem denne telefon og LM Mini Home, så du kan fortsætte på begge enheder. Bruger dit eksisterende krypterede relæ.';

  @override
  String get homeSyncEnable => 'Slå synkronisering til';

  @override
  String get homeSyncNotNow => 'Ikke nu';

  @override
  String get homeSyncSettingsTitle => 'Synkroniser chats med Home';

  @override
  String get homeSyncSettingsSubtitle =>
      'Kopiér chats og mapper mellem denne telefon og din Mac';

  @override
  String get homeSyncMergedToast => 'Chats og mapper er nu synkroniseret';

  @override
  String get homeSyncFailedToast =>
      'Kunne ikke synkronisere. Åbn Del med telefon på din Mac, og prøv igen.';

  @override
  String get homeSyncPersonasTitle => 'Synkroniser personaer';

  @override
  String get homeSyncPersonasSubtitle =>
      'Kopiér dem, du vælger, inklusive billeder og minder';

  @override
  String get homeSyncPersonasPickTitle => 'Vælg personaer';

  @override
  String get homeSyncPersonasPickSubtitle =>
      'Markerede personaer kopieres mellem denne enhed og Home med deres billede og minder.';

  @override
  String get homeSyncPersonasSave => 'Gem og synkroniser';

  @override
  String get homeSyncPersonasSavedToast => 'Personaer er nu synkroniseret';

  @override
  String get homeSyncPersonasEmpty => 'Ingen personaer at kopiere endnu.';

  @override
  String get homeSyncPersonasUnreachable =>
      'Kan ikke nå Home. Åbn Del med telefon på din Mac, og prøv igen.';

  @override
  String get homeSyncPersonasOnBoth => 'På begge enheder';

  @override
  String get homeSyncPersonasOnHome => 'LM Mini Home';

  @override
  String get homeSyncPersonasOnPhone => 'din telefon';

  @override
  String get homeSyncPersonasThisPhone => 'denne telefon';

  @override
  String homeSyncPersonasOnDevice(String device) {
    return 'På $device';
  }

  @override
  String homeSyncPersonasMemoryCount(int count) {
    return '$count minder';
  }

  @override
  String get homeSyncPersonasNoMemories => 'Ingen minder endnu';

  @override
  String get reportToSupport => 'Send til support';

  @override
  String get localhostConnectionHelp =>
      'Kan ikke oprette forbindelse til localhost. På en telefon eller tablet betyder localhost denne enhed — ikke din computer. Brug i stedet din computers IP-adresse i Indstillinger (for eksempel http://192.168.1.10:1234), og hold begge på det samme Wi‑Fi.';

  @override
  String get lmStudioPcNotAllowingTitle => 'Din pc tillader ikke forbindelser';

  @override
  String get lmStudioPcNotAllowingBody =>
      'Åbn Developer → Server Settings i LM Studio på din computer, og slå Serve on Local Network til.';

  @override
  String get lmStudioHostDownTitle => 'Kan ikke nå din pc';

  @override
  String get lmStudioHostDownStep1 =>
      'Sørg for, at computeren er tændt — ikke i dvale eller slukket.';

  @override
  String get lmStudioHostDownStep2 =>
      'Åbn Developer → Server Settings i LM Studio, og slå Serve on Local Network til.';

  @override
  String get cantReachMacTitle => 'Kan ikke nå din Mac';

  @override
  String get cantReachMacStep1 =>
      'Åbn Del med telefon i LM Mini Home på din Mac.';

  @override
  String get cantReachMacStep2 =>
      'Vent, til der står Forbundet, og prøv så igen.';

  @override
  String get lmStudioServerSettingsImageLabel =>
      'LM Studio Developer → Server Settings. Serve on Local Network skal være slået til.';

  @override
  String get modelMissingTitle => 'Denne model findes ikke på din pc';

  @override
  String get modelMissingBody =>
      'Den valgte model er ikke tilgængelig. Vælg en anden under Modelvalg.';

  @override
  String modelMissingBodyNamed(String model) {
    return '“$model” findes ikke på din computer. Vælg en anden under Modelvalg.';
  }

  @override
  String get outputTokensExhaustedTitle => 'Modellen løb tør for output-tokens';

  @override
  String get outputTokensExhaustedBody =>
      'Der var ikke nok output-tokens tilbage til at skrive et svar. Øg maks. tokens, og prøv igen.';

  @override
  String get thinkingBudgetRetryTitle => 'Tænkning brugte hele outputgrænsen';

  @override
  String get thinkingBudgetRetryBody =>
      'Høj tænkning fyldte outputgrænsen, så dette svar bruger lav tænkning. Hæv maks. tokens for at beholde høj tænkning.';

  @override
  String get adjustMaxTokens => 'Justér maks. tokens';

  @override
  String get ggmlSchedulerCrashBody =>
      'Modelserveren gik ned (llama.cpp-scheduler). Det skyldes ikke Mini. Sænk kontekstlængden og maks. tokens — meget store værdier (for eksempel 128k kontekst) er ofte årsagen.';

  @override
  String get generationTerminatedBody =>
      'LM Studio stoppede genereringen på din computer (processen blev afsluttet).';

  @override
  String generationTerminatedHugeImageBody(String size) {
    return 'LM Studio stoppede genereringen på din computer. Dit vedhæftede billede er sandsynligvis meget stort ($size) — komprimér det, og send igen.';
  }

  @override
  String get compressAndResendImages => 'Komprimér billede, og send igen';

  @override
  String get imageCompressFailed =>
      'Kunne ikke formindske det vedhæftede billede. Prøv et mindre billede.';

  @override
  String get droppedChatBodyHelp =>
      'Mini sendte denne chat, men den nåede aldrig frem til LM Studio. Hvis du har en proxy, en tunnel eller en ekstra URL foran LM Studio, så prøv uden — eller peg Mini direkte mod LM Studio (din computers IP, USB eller Connect).';

  @override
  String get comfyUiNoCheckpointsTitle => 'ComfyUI har ingen billedmodel';

  @override
  String get comfyUiNoCheckpointsBody =>
      'ComfyUI har intet checkpoint at indlæse. Læg en .safetensors-fil i ComfyUI’s mappe models/checkpoints, og vælg den derefter i indstillingerne for Billedgenerering.';

  @override
  String get comfyUiNoCheckpointSelectedBody =>
      'Der er ikke valgt nogen billedmodel. Åbn indstillingerne for Billedgenerering, og vælg et checkpoint.';

  @override
  String comfyUiUnknownCheckpointBody(String name) {
    return 'ComfyUI har ikke checkpointet “$name”. Vælg et andet i indstillingerne for Billedgenerering.';
  }

  @override
  String get comfyUiWorkflowRejectedBody =>
      'ComfyUI afviste workflowet. Tjek indstillingerne for Billedgenerering.';

  @override
  String get comfyUiDiffusionOnlyTitle =>
      'Denne graf kræver dit ComfyUI-workflow';

  @override
  String get comfyUiDiffusionOnlyBody =>
      'Minis indbyggede workflow indlæser et klassisk SD-checkpoint. Din Comfy Desktop-graf bruger en diffusionsmodel (UNET) plus CLIP og VAE. Eksportér den som API Format (Workflow → Export), og vælg filen under Billedgenerering.';

  @override
  String get openImageSettings => 'Billedindstillinger';

  @override
  String imageGenUnreachableTitle(String name) {
    return 'Kan ikke nå $name';
  }

  @override
  String imageGenUnreachableBody(String name, String url) {
    return 'Der er intet, der svarer på $url. Start $name på din computer, og bliv på det samme Wi‑Fi.';
  }

  @override
  String get imageGenUnreachableNoUrlBody =>
      'Der er ikke angivet en server til billedgenerering. Tilføj ComfyUI eller AUTOMATIC1111 i indstillingerne for Billedgenerering.';

  @override
  String get sharedHostUpdateImageTitle => 'Opdater også billedgenerering?';

  @override
  String sharedHostUpdateChatTitle(String name) {
    return 'Opdater også $name?';
  }

  @override
  String sharedHostUpdateBody(
      String changedName, String peerName, String oldHost, String newUrl) {
    return '$changedName og $peerName lå begge på $oldHost. Opdater $peerName til $newUrl?';
  }

  @override
  String get sharedHostUpdateConfirm => 'Opdater og test';

  @override
  String get sharedHostUpdateSkip => 'Behold nuværende';

  @override
  String sharedHostTesting(String name) {
    return 'Tester $name…';
  }

  @override
  String get sharedHostTestSuccessTitle => 'Forbundet';

  @override
  String sharedHostTestSuccessBody(String name, String url) {
    return 'Nåede $name på $url.';
  }

  @override
  String get sharedHostTestFailTitle => 'Kunne ikke oprette forbindelse';

  @override
  String sharedHostTestFailBody(String name, String url, String error) {
    return '$name blev opdateret til $url, men Mini kunne ikke nå den. $error';
  }

  @override
  String get supportTicketTitle => 'Rapportér et problem';

  @override
  String get supportTicketPrefillDescription =>
      'En logfil med fejloplysningerne er vedhæftet. Tilføj gerne andet, der kan hjælpe:';

  @override
  String get supportTicketSubmitted => 'Tak — din rapport er sendt.';

  @override
  String get supportTicketAlreadyOpen =>
      'Du har allerede en åben rapport om denne fejl.';

  @override
  String get supportTicketViewExisting => 'Se rapport';

  @override
  String get supportTicketAlreadySending =>
      'Denne fejl er allerede ved at blive rapporteret.';

  @override
  String get supportUnavailable =>
      'Support er ikke tilgængelig lige nu. Prøv igen, når du er online.';

  @override
  String get somethingWentWrong => 'Noget gik galt';

  @override
  String get uncaughtErrorSnack => 'Noget gik galt.';

  @override
  String get errorLogLabel => 'LOG';

  @override
  String get appLock => 'Applås';

  @override
  String get appLockSubtitleOff => 'Kræv en PIN-kode, efter appen er lukket';

  @override
  String appLockSubtitleOn(String duration) {
    return 'Spørger igen efter $duration';
  }

  @override
  String get appLockUnlockTitle => 'LM Mini er låst';

  @override
  String get appLockDescription =>
      'Beskyt chats på denne enhed med en numerisk PIN-kode og valgfrit Face ID. PIN-koden bliver på denne enhed og synkroniseres aldrig.';

  @override
  String get appLockEnable => 'Lås med PIN-kode';

  @override
  String get appLockEnableSubtitle =>
      'Bed om din PIN-kode, når du vender tilbage';

  @override
  String get appLockPinLength4 => '4 cifre';

  @override
  String get appLockPinLength6 => '6 cifre';

  @override
  String get appLockRequireAfter => 'Spørg igen efter';

  @override
  String get appLockTimeoutImmediate => 'Med det samme';

  @override
  String get appLockTimeout15s => '15 sekunder';

  @override
  String get appLockTimeout1m => '1 minut';

  @override
  String get appLockTimeout5m => '5 minutter';

  @override
  String get appLockTimeout15m => '15 minutter';

  @override
  String get appLockTimeout1h => '1 time';

  @override
  String get appLockChangePin => 'Skift PIN-kode';

  @override
  String get appLockEnterCurrentPin => 'Indtast nuværende PIN-kode';

  @override
  String get appLockChooseNewPin => 'Vælg en PIN-kode';

  @override
  String get appLockConfirmPin => 'Bekræft PIN-kode';

  @override
  String get appLockPinsDontMatch => 'PIN-koderne var ikke ens. Prøv igen.';

  @override
  String get appLockWrongPin => 'Forkert PIN-kode. Prøv igen.';

  @override
  String appLockTooManyAttempts(int seconds) {
    return 'For mange forsøg. Prøv igen om $seconds sek.';
  }

  @override
  String get appLockForgotHint =>
      'Hvis du glemmer din PIN-kode, kan du nulstille den med en bekræftelsesmail til den konto, du er logget ind med. Log ind, før du mister PIN-koden, ellers kan du ikke gendanne den.';

  @override
  String get appLockProRequired => 'Applås er en Pro-funktion';

  @override
  String get appLockEnabledToast => 'Applås er slået til';

  @override
  String get appLockDisabledToast => 'Applås er slået fra';

  @override
  String get appLockChangedToast => 'PIN-kode opdateret';

  @override
  String appLockBiometricsToggle(String method) {
    return 'Lås op med $method';
  }

  @override
  String get appLockBiometricsSubtitle =>
      'Brug Face ID, Touch ID eller fingeraftryk i stedet for din PIN-kode.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFace => 'Ansigtsoplåsning';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricFingerprint => 'Fingeraftryk';

  @override
  String get appLockBiometricGeneric => 'biometri';

  @override
  String appLockUnlockWithBiometrics(String method) {
    return 'Lås op med $method';
  }

  @override
  String appLockBiometricsFailed(String method) {
    return 'Kunne ikke låse op med $method. Brug din PIN-kode.';
  }

  @override
  String get appLockSignInToRecover =>
      'Log ind, ellers kan du ikke gendanne Applås, hvis denne PIN-kode går tabt.';

  @override
  String appLockSignInToRecoverBound(String email) {
    return 'Log ind som $email, ellers kan du ikke gendanne Applås, hvis denne PIN-kode går tabt.';
  }

  @override
  String get appLockNotSignedInNoRecovery =>
      'Du er ikke logget ind. Du kan ikke gendanne denne PIN-kode, hvis den går tabt.';

  @override
  String get appLockForgotPin => 'Glemt PIN-kode?';

  @override
  String get appLockSendRecoveryEmail => 'Send et bekræftelseslink på e-mail';

  @override
  String appLockRecoveryEmailSent(String email) {
    return 'Vi har sendt en bekræftelsesmail til $email. Åbn den, og kom så tilbage hertil.';
  }

  @override
  String get appLockRecoveryIVerified => 'Jeg har bekræftet — fortsæt';

  @override
  String get appLockRecoveryResend => 'Send e-mail igen';

  @override
  String get appLockRecoveryReauth =>
      'Log ind igen for at nulstille din PIN-kode';

  @override
  String appLockRecoveryWrongAccount(String email) {
    return 'Denne PIN-kode er knyttet til $email. Log ind med den konto for at gendanne den.';
  }

  @override
  String get appLockRecoveryUnavailable =>
      'Gendannelse af PIN-kode er ikke sat op. Du skal bruge denne PIN-kode eller geninstallere LM Mini.';

  @override
  String get appLockRecoveryFailed =>
      'Kunne ikke bekræfte din konto. Prøv igen.';

  @override
  String get appLockRecoveryNoEmail =>
      'Denne konto har ingen e-mailadresse, som et bekræftelseslink kan sendes til.';

  @override
  String get appLockRecoveryTooMany =>
      'For mange e-mails. Vent et minut, og prøv igen.';

  @override
  String get appLockRecoverySetPin => 'Vælg en ny PIN-kode';

  @override
  String get appLockContinueWithEmail => 'Fortsæt med e-mail';

  @override
  String appLockSignedInRecoverHint(String email) {
    return 'Hvis du glemmer denne PIN-kode, kan vi sende et bekræftelseslink til $email.';
  }

  @override
  String get appLockRecoveryAccount => 'Gendannelse af PIN-kode';

  @override
  String appLockRecoveryAccountOn(String email) {
    return 'Bekræftelsesmails sendes til $email';
  }

  @override
  String get appLockRecoveryAccountOff =>
      'Log ind, så du kan gendanne en mistet PIN-kode';

  @override
  String get appLockRecoveryAccountOffSubtitle =>
      'Uden en konto, du er logget ind på, kan en mistet PIN-kode kun fjernes ved at geninstallere appen.';

  @override
  String get appLockBackToPin => 'Brug PIN-kode';

  @override
  String get premiumAppLock => 'Applås';

  @override
  String get premiumAppLockTagline => 'Beskyt appen med PIN-kode';

  @override
  String get premiumAppLockDescription =>
      'Vælg en PIN-kode på 4 eller 6 cifre, lås op med Face ID, og gendan en mistet PIN-kode med en bekræftelsesmail. PIN-koden bliver på denne enhed.';

  @override
  String spritePanelShow(String name) {
    return 'Vis udtrykket for $name';
  }

  @override
  String get personaExpressionsTitle => 'Udtryk';

  @override
  String get appearancePersonaSection => 'Persona';

  @override
  String get outfitStoryAskShort => 'Spørg først';

  @override
  String get outfitStoryAutoShort => 'Automatisk';

  @override
  String chatOutfitChanged(String name) {
    return 'Skiftede til $name';
  }

  @override
  String get chatOutfitChangedDefault => 'Tilbage til standardoutfittet';

  @override
  String get chatOutfitUndo => 'Fortryd';

  @override
  String chatOutfitWants(String persona, String outfit) {
    return '$persona vil have et nyt outfit: $outfit';
  }

  @override
  String get chatOutfitCreate => 'Opret';

  @override
  String chatOutfitCreating(String outfit) {
    return 'Opretter $outfit…';
  }

  @override
  String chatWardrobeTitle(String name) {
    return 'Outfits for $name';
  }

  @override
  String get appearanceOutfitFromStory => 'Outfitskift';

  @override
  String get appearanceOutfitFromStorySubtitle =>
      'Karakteren skifter tøj, når historien lægger op til det';

  @override
  String get outfitStoryOff => 'Fra';

  @override
  String get outfitStoryAsk => 'Spørg før nye';

  @override
  String get outfitStoryAuto => 'Opret nye';

  @override
  String get appearanceSendLook => 'Vis karakteren dens eget udseende';

  @override
  String get appearanceSendLookSubtitle =>
      'Deler personaens billede med AI-modellen. Vision-modeller får det, når en chat starter, og når outfittet skifter';

  @override
  String get spriteGenerateFullBodyOutfitHelp =>
      'Fra top til tå. Fra beholder beskæringen fra standardsættet.';

  @override
  String get personaOutfitExpressions => 'Udtryk, der skal laves';

  @override
  String get personaOutfitNeutralOnly => 'Kun outfit';

  @override
  String get personaOutfitSamePoses => 'Samme positurer som standardsættet';

  @override
  String get personaOutfitSamePosesHelp =>
      'Hvert standardudtryk får det nye tøj på. Slå fra for at få nye positurer i dette outfit.';

  @override
  String get spriteGenerateFullBody => 'Hele kroppen';

  @override
  String get spriteGenerateFullBodyHelp =>
      'Fra top til tå. Fra beskærer nye billeder som karakterens eget billede.';

  @override
  String get spriteJobsBusy =>
      'Noget er allerede ved at blive genereret. Vent, til det er færdigt, eller stop det først.';

  @override
  String get spriteJobsQueued =>
      'Føjet til køen. Det starter, når det igangværende er færdigt.';

  @override
  String get spriteRegenerateWordsLabel => 'Udtryk og positur';

  @override
  String get spriteRegenerateWordsHelp =>
      'Ændr ordene for at få et andet resultat kun for dette billede.';

  @override
  String spriteJobsWaiting(int count) {
    return '$count mere venter';
  }

  @override
  String get spriteJobsScene => 'Genererer scene…';

  @override
  String get spriteJobsSceneDone => 'Scene klar';

  @override
  String get personaOutfitsTitle => 'Outfits';

  @override
  String get personaLookTitle => 'Udseende i chat';

  @override
  String personaExpressionsCountOf(int have, int total) {
    return '$have af $total';
  }

  @override
  String get personaSceneShort => 'Billede bag denne karakters chats';

  @override
  String get personaExpressionsAvatarFramingHelp =>
      'Zoom den lille chatavatar ind på ansigtet';

  @override
  String get personaExpressionsAbout => 'Om udtryk';

  @override
  String get spriteGenerateKeepHead => 'Hold hovedet på plads';

  @override
  String get spriteGenerateKeepHeadHelp =>
      'Nødvendigt for, at én beskæring af beskedavataren passer til alle udtryk. Slå fra for friere positurer og kropssprog.';

  @override
  String get spritePromptFreePose =>
      'Ansigt og fri positur (redigeringsmodeller)';

  @override
  String get spriteJobsStop => 'Stop generering';

  @override
  String get imageServerInvalidAddress =>
      'Adressen er ikke gyldig. Den skal ligne http://192.168.1.50:8188';

  @override
  String get imageServerUnreachable =>
      'Kan ikke nå en server på denne adresse. Tjek, at den kører og er på samme netværk, eller brug Find på netværket.';

  @override
  String get imageServerOtherProblem =>
      'Noget svarede på denne adresse, men ikke som denne type billedserver. Tjek backend og port.';

  @override
  String get imageServerFind => 'Find på netværket';

  @override
  String get imageServerScanning => 'Søger på dit netværk…';

  @override
  String get imageServerNoneFound =>
      'Ingen ComfyUI eller AUTOMATIC1111 fundet. Tjek, at den kører og er startet med --listen, så andre enheder kan nå den.';

  @override
  String get imageServerThisComputer => 'Denne computer';

  @override
  String get imageServerNeedsLogin => 'Kræver login';

  @override
  String get spriteGenerateSmall => 'Mindre, hurtigere billeder';

  @override
  String get spriteGenerateSmallHelp =>
      'Cirka halv tid pr. billede, lidt mindre skarpt.';

  @override
  String get spriteJobsStarted =>
      'Genererer i baggrunden. Du kan blive ved med at bruge appen.';

  @override
  String spriteJobsProgress(int done, int total) {
    return '$done af $total udtryk';
  }

  @override
  String spriteJobsFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count udtryk mislykkedes',
      one: '1 udtryk mislykkedes',
    );
    return '$_temp0';
  }

  @override
  String get spriteGenerateAppearanceNeeded =>
      'Beskriv karakterens udseende, eller start fra et billede.';

  @override
  String get spriteGenerateAppearanceOptional =>
      'Valgfrit. Billedet viser allerede udseendet.';

  @override
  String get spriteGeneratePoses => 'Skift også positur';

  @override
  String get spriteGeneratePosesHelp => 'Arme og krop følger stemningen.';

  @override
  String get personaOutfitDefault => 'Standard';

  @override
  String get personaOutfitNew => 'Nyt outfit';

  @override
  String get personaOutfitPicture => 'Brug et billede af tøjet';

  @override
  String get personaOutfitPictureHelp =>
      'Outfittet kopieres fra dette billede. Teksten ovenfor er valgfri.';

  @override
  String get personaOutfitPreviewButton => 'Forhåndsvis';

  @override
  String get personaOutfitPreviewMaking => 'Laver en forhåndsvisning…';

  @override
  String get personaOutfitPreviewHelp =>
      'Tilfreds? Brug det, og vælg derefter de udtryk, der skal laves.';

  @override
  String get personaOutfitPreviewChange => 'Hvad skal ændres (valgfrit)';

  @override
  String get personaOutfitPreviewChangeHint =>
      'f.eks. længere ærmer, hænderne i siden';

  @override
  String get personaOutfitPreviewUse => 'Brug dette';

  @override
  String get personaOutfitPreviewStale =>
      'Tryk på Generér igen for at anvende ændringerne.';

  @override
  String get personaOutfitName => 'Navn';

  @override
  String get personaOutfitNameHint => 'Aften, Rustning, Strand…';

  @override
  String get personaOutfitDescription => 'Tøj';

  @override
  String get personaOutfitDescriptionHint => 'en elegant rød aftenkjole';

  @override
  String get personaOutfitNeedsPicture =>
      'Tilføj først et neutralt udtryk eller en avatar, så der er en karakter at klæde på.';

  @override
  String get personaOutfitDelete => 'Slet outfit';

  @override
  String personaOutfitDeleteConfirm(String name) {
    return 'Slet outfittet $name og dets udtryk?';
  }

  @override
  String get spritePromptsTitle => 'Prompts til udtryk';

  @override
  String get spritePromptsSubtitle =>
      'Instruktioner, der bruges til at generere udtryk, positurer og outfits';

  @override
  String get spritePromptsHelp =>
      'Ordene i krøllede parenteser udfyldes for hvert billede. En hvid baggrund tilføjes, når Fjern baggrund er slået til. Ryd et felt for at gå tilbage til standarden.';

  @override
  String get spritePromptFace => 'Kun ansigt (redigeringsmodeller)';

  @override
  String get spritePromptPose => 'Ansigt og positur (redigeringsmodeller)';

  @override
  String get spritePromptPortrait => 'Fra avataren (redigeringsmodeller)';

  @override
  String get spritePromptOutfit => 'Outfit (redigeringsmodeller)';

  @override
  String get spritePromptOutfitPose =>
      'Outfit med ny positur (redigeringsmodeller)';

  @override
  String get spritePromptDescription => 'Andre modeller';

  @override
  String get teaserSpritesTitle => 'Karakterer, der reagerer';

  @override
  String get teaserSpritesPoint1 =>
      'Generér et helt sæt udtryk og positurer ud fra ét billede';

  @override
  String get teaserSpritesPoint2 => 'Giv den samme karakter nye outfits på';

  @override
  String get teaserSpritesPoint3 => 'Generér en scene bag chatten';

  @override
  String get teaserSpritesDemoMsg1 => 'Jeg fik jobbet!';

  @override
  String get teaserSpritesDemoMsg2 => 'De aflyste vores rejse.';

  @override
  String get teaserSpritesChipExpressions => 'Udtryk';

  @override
  String get teaserSpritesChipOutfits => 'Outfits';

  @override
  String get teaserSpritesChipScenes => 'Scener';

  @override
  String get premiumCharacterSprites => 'Karaktersprites';

  @override
  String get premiumCharacterSpritesTagline => 'Udtryk, outfits og scener';

  @override
  String get premiumCharacterSpritesDescription =>
      'Generér udtryk, positurer, outfits og scener til en karakter ud fra ét billede med din egen billedserver.';

  @override
  String get personaSceneTitle => 'Scene';

  @override
  String get personaSceneSubtitle =>
      'Billede bag denne karakters chats. En baggrund, der er valgt til en enkelt chat, har stadig forrang.';

  @override
  String get personaSceneChoose => 'Vælg billede';

  @override
  String get personaSceneGenerateTitle => 'Generér scene';

  @override
  String get personaScenePrompt => 'Beskriv stedet';

  @override
  String get spriteGenerateFromPicture => 'Start fra karakterens billede';

  @override
  String get spriteGenerateFromPictureHelp =>
      'Bevarer samme ansigt og outfit på tværs af udtryk.';

  @override
  String get spriteGenerateRemoveBackground => 'Fjern baggrund';

  @override
  String get spriteGeneratePictureIgnored =>
      'Din billedserver kunne ikke bruge karakterens billede, så disse er kun lavet ud fra beskrivelsen.';

  @override
  String get appearanceSpriteAutoGenerate =>
      'Opret manglende udtryk, mens du chatter';

  @override
  String get appearanceSpriteAutoGenerateSubtitle =>
      'Pro · Efter et svar med en ny stemning laver din billedserver det udtryk';

  @override
  String spritePanelCreating(String label) {
    return 'Opretter $label…';
  }

  @override
  String get characterCardAddExpressionsTitle => 'Tilføj udtryk?';

  @override
  String characterCardAddExpressionsBody(String name) {
    return 'Ansigtet på $name kan skifte med stemningen i hvert svar. Importér et spritesæt, eller generér et nu.';
  }

  @override
  String get characterCardAddExpressionsLater => 'Ikke nu';

  @override
  String get appearanceSpriteSize => 'Sprite-størrelse';

  @override
  String get appearanceSpritePosition => 'Sprite-placering';

  @override
  String get spriteSizeSmall => 'Lille';

  @override
  String get spriteSizeMedium => 'Mellem';

  @override
  String get spriteSizeLarge => 'Stor';

  @override
  String get spritePositionLeft => 'Venstre';

  @override
  String get spritePositionCenter => 'Midten';

  @override
  String get spritePositionRight => 'Højre';

  @override
  String get personaExpressionsAvatarFraming => 'Beskæring af beskedavatar';

  @override
  String get personaExpressionsNone => 'Ingen endnu';

  @override
  String personaExpressionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count udtryk',
      one: '1 udtryk',
    );
    return '$_temp0';
  }

  @override
  String get personaExpressionsSubtitle =>
      'Karaktersprites, der skifter med stemningen i hvert svar. Navngiv billederne efter udtrykket, f.eks. joy.png eller anger.png, eller importér en SillyTavern-sprite-zip.';

  @override
  String get personaExpressionsImport => 'Importér sprites';

  @override
  String get personaExpressionsRemoveAll => 'Fjern alle';

  @override
  String personaExpressionsRemoveAllConfirm(String name) {
    return 'Fjern alle udtrykssprites fra $name?';
  }

  @override
  String get personaExpressionsReplace => 'Erstat billede';

  @override
  String get personaExpressionsRemove => 'Fjern';

  @override
  String personaExpressionsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sprites tilføjet',
      one: '1 sprite tilføjet',
      zero: 'Ingen sprites tilføjet',
    );
    return '$_temp0';
  }

  @override
  String personaExpressionsUnmatched(String files) {
    return 'Sprunget over (ikke et udtryksnavn): $files';
  }

  @override
  String get personaExpressionsMissing => 'Mangler';

  @override
  String get characterCardImport => 'Importér karakterkort';

  @override
  String characterCardImportedOne(String name) {
    return 'Importerede $name';
  }

  @override
  String characterCardImportedMany(int count) {
    return 'Importerede $count karakterer';
  }

  @override
  String characterCardImportFailed(String file, String reason) {
    return 'Kunne ikke importere $file: $reason';
  }

  @override
  String characterCardLoreSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lorebook-poster med nøgleord blev ikke importeret',
      one: '1 lorebook-post med nøgleord blev ikke importeret',
    );
    return '$_temp0';
  }

  @override
  String get appearanceExpressionSprites => 'Karakterudtryk';

  @override
  String get appearanceExpressionSpritesSubtitle =>
      'Til personaer med udtrykssprites';

  @override
  String get expressionSpriteModeOff => 'Fra';

  @override
  String get expressionSpriteModePanel => 'Stor sprite';

  @override
  String get expressionSpriteModeAvatar => 'Beskedavatar';

  @override
  String get expressionSpriteModeBoth => 'Begge';

  @override
  String get spriteGenerateButton => 'Generér';

  @override
  String get spriteGenerateTitle => 'Generér udtryk';

  @override
  String get spriteGenerateAppearance => 'Udseende';

  @override
  String get spriteGenerateAppearanceHint => 'Hår, øjne, tøj og tegnestil';

  @override
  String get spriteGenerateSeed => 'Seed';

  @override
  String get spriteGenerateSeedHelp =>
      'Samme seed får karakteren til at ligne sig selv på tværs af udtryk.';

  @override
  String get spriteGenerateCore => '8 grundlæggende';

  @override
  String get spriteGenerateAll => 'Alle 28';

  @override
  String get spriteGenerateOnlyMissing => 'Kun manglende udtryk';

  @override
  String spriteGenerateStart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Generér $count billeder',
      one: 'Generér 1 billede',
    );
    return '$_temp0';
  }

  @override
  String spriteGenerateProgress(int current, int total, String label) {
    return 'Genererer $current af $total: $label';
  }

  @override
  String get spriteGenerateNeedsImageGen =>
      'Sæt først billedgenerering op i Indstillinger → Billedgenerering.';

  @override
  String spriteGenerateDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count udtryk genereret',
      one: '1 udtryk genereret',
    );
    return '$_temp0';
  }

  @override
  String spriteGenerateFailed(String label, String error) {
    return 'Stoppede ved $label: $error';
  }

  @override
  String get personaGreetingLabel => 'Første besked (valgfrit)';

  @override
  String get personaGreetingHint =>
      'Hvad karakteren siger, når en ny chat starter';

  @override
  String get personaMemoryOwnOnlyNote =>
      'Denne persona har sine egne minder: den ser kun det, den har lært i sine egne chats, aldrig dine delte minder.';

  @override
  String get remoteAccessSwitchTitle => 'Brug Fjernadgang';

  @override
  String get remoteAccessSwitchOnSubtitle => 'Til: nå din computer overalt.';

  @override
  String get remoteAccessSwitchOffSubtitle =>
      'Fra: bruger serveren på dit hjemmenetværk. Din parring bevares.';

  @override
  String get remoteAccessSwitchConnecting => 'Forbinder til din computer…';

  @override
  String get remoteAccessUnreachable =>
      'Fjernadgang er slået til, men din computer svarer ikke. Sørg for, at den er vågen og deler.';

  @override
  String get remoteAccessTurnOnFailed =>
      'Kunne ikke slå Fjernadgang til. Prøv igen.';

  @override
  String get remoteAccessTurnOff => 'Slå Fjernadgang fra';

  @override
  String get remoteAccessTurnOffFailed =>
      'Kunne ikke slå Fjernadgang fra. Prøv igen.';

  @override
  String get appleIntelligenceBadge => 'Indbygget i denne enhed';

  @override
  String get appleIntelligenceSubtitle =>
      'Ingen download · privat · virker offline';

  @override
  String get appleIntelligenceUse => 'Brug';

  @override
  String get appleIntelligenceInUse => 'I brug';

  @override
  String get appleIntelligenceTurnOn =>
      'Slå Apple Intelligence til i Indstillinger for at bruge det';

  @override
  String get appleIntelligenceGettingReady =>
      'Apple Intelligence er stadig ved at blive klar på denne enhed';

  @override
  String get appleIntelligenceNowUsing => 'Chatter nu med Apple Intelligence';

  @override
  String get onboardingOrDownloadModel => 'Eller download en model';

  @override
  String get homeRunOnboarding => 'Kør introduktionen';

  @override
  String get onboardingDownloadModelTitle => 'Download en model';

  @override
  String get onboardingDownloadModelSubtitle =>
      'Kører på denne enhed · privat · virker offline';

  @override
  String get onboardingConnectComputerTitle => 'Tilslut din computer';

  @override
  String get onboardingConnectComputerSubtitle =>
      'LM Studio, Ollama, Unsloth m.fl.';

  @override
  String onboardingServersFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servere fundet på dit Wi‑Fi',
      one: '1 server fundet på dit Wi‑Fi',
    );
    return '$_temp0';
  }

  @override
  String onboardingModelReady(String name) {
    return '$name er klar';
  }

  @override
  String onboardingModelDownloading(String name, int percent) {
    return 'Downloader $name · $percent%';
  }

  @override
  String get onboardingChatStyleTitle => 'Chatstil';

  @override
  String get onboardingChatStyleFullWidth => 'Fuld bredde';

  @override
  String get onboardingChatStyleFullWidthHint => 'Svar bruger hele skærmen';

  @override
  String get onboardingChatStyleBubbles => 'Bobler';

  @override
  String get onboardingChatStyleBubblesHint => 'Som at skrive sms\'er';

  @override
  String get firstChatNameQuestion => 'Hej! Hvad skal jeg kalde dig?';

  @override
  String get firstChatNameHint => 'Dit navn eller et kaldenavn';

  @override
  String get firstChatNameSave => 'Gem';

  @override
  String get firstChatNameSkip => 'Ikke nu';

  @override
  String firstChatNameSaved(String name) {
    return 'Rart at møde dig, $name! Det vil jeg huske.';
  }

  @override
  String get firstChatNameMemoryChip => 'Gemt i Minder';

  @override
  String get paywallHeadline => 'Lås op for LM Mini Pro';

  @override
  String get paywallSubtitle =>
      'Websøgning, cloud-modeller, minder, fjernadgang og mere.';

  @override
  String paywallFeatureIsPro(String feature) {
    return '$feature er en Pro-funktion';
  }

  @override
  String get paywallAlsoIncluded => 'Pro indeholder også:';

  @override
  String paywallMoreFeatures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count Pro-funktioner mere',
      one: '+1 Pro-funktion mere',
    );
    return '$_temp0';
  }

  @override
  String get paywallShowLess => 'Vis mindre';

  @override
  String get paywallGetPro => 'Få Pro';

  @override
  String paywallPerMonth(String price) {
    return '$price/md.';
  }

  @override
  String aiModelsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count AI-modeller',
      one: '1 AI-model',
    );
    return '$_temp0';
  }

  @override
  String modelFamilyOnDevice(int count) {
    return '$count på denne enhed';
  }

  @override
  String get modelRecommended => 'Bedste kvalitet';

  @override
  String get olderModelsTitle => 'Ældre modeller';

  @override
  String get olderModelsSubtitle => 'Downloadet før opdateringen';

  @override
  String get lockedSearchChip => 'Søgning';

  @override
  String get lockedCodeChip => 'Kode';

  @override
  String get premiumCodeSandboxTagline => 'Præcise svar fra rigtig kode';

  @override
  String get teaserSearchTitle => 'Lad din model søge på nettet';

  @override
  String get teaserSearchPoint1 =>
      'Din model slår aktuelle oplysninger op for dig: nyheder, priser, vejr, sport.';

  @override
  String get teaserSearchPoint2 =>
      'Kun søgeordene sendes til nettet, aldrig din chat.';

  @override
  String get teaserSearchPoint3 =>
      'Ingen opsætning: ingen API-nøgler eller søgeserver. Svarene kommer med kilder.';

  @override
  String get teaserSearchDemoQuery => 'Vejret i Tokyo i dag?';

  @override
  String get teaserSearchDemoResult1 => 'AccuWeather · Vejrudsigt for Tokyo';

  @override
  String get teaserSearchDemoResult2 => 'timeanddate.com · I dag i Tokyo';

  @override
  String get teaserSearchDemoResult3 => 'Japan Meteorological Agency';

  @override
  String get teaserSandboxTitle => 'Lad din model køre kode';

  @override
  String get teaserSandboxPoint1 =>
      'Din model skriver Python eller JavaScript og kører det for at få præcise svar.';

  @override
  String get teaserSandboxPoint2 =>
      'Godt til matematik, data, enhedsomregning og til at tjekke sit eget arbejde.';

  @override
  String get teaserSandboxPoint3 =>
      'Koden kører i en lukket sandbox, aldrig på din enhed.';

  @override
  String get teaserSandboxDemoSafe => 'Sandbox';

  @override
  String get teaserSandboxDemoExact => 'præcist svar';

  @override
  String get teaserExportTitle => 'Gem chats der, hvor du har dine noter';

  @override
  String get teaserExportPoint1 =>
      'Eksportér en chat som Markdown direkte til din Obsidian-vault.';

  @override
  String get teaserExportPoint2 =>
      'Eller gem den som PDF, tekst eller JSON, eller del den til en hvilken som helst app.';

  @override
  String get teaserExportPoint3 =>
      'Tænkning, kode og billeder følger med, pænt formateret.';

  @override
  String get teaserExportDemoFiles => 'Filer';

  @override
  String get teaserGroupTitle => 'Chat med flere AI\'er på én gang';

  @override
  String get teaserGroupPoint1 =>
      'Føj personaer og modeller til én chat, og lad dem svare på skift.';

  @override
  String get teaserGroupPoint2 =>
      'Bland modeller: en lokal på din telefon, LM Studio eller en cloud-model.';

  @override
  String get teaserGroupPoint3 =>
      'Godt til en ekstra vurdering, debatter, rollespil og brainstorming.';

  @override
  String get teaserGroupDemoQuestion => 'Bedste by til en weekendtur?';

  @override
  String get teaserGroupDemoReply1 =>
      'Lissabon: solrig, nem at gå rundt i, god mad.';

  @override
  String get teaserGroupDemoReply2 =>
      'Jeg ville vælge Kyoto for templer og haver.';

  @override
  String get teaserGroupDemoReply3 =>
      'Begge er gode. Lissabon er billigere om efteråret.';

  @override
  String get teaserGroupDemoTag => '3 AI\'er, én chat';

  @override
  String get newPersonaLabel => 'Ny persona';

  @override
  String get personaReorderTitle => 'Omarranger personaer';

  @override
  String get personaReorderHelp =>
      'Træk en persona for at ændre dens plads på startskærmen.';

  @override
  String get personaReorderButton => 'Omarranger';

  @override
  String get fabChatLabel => 'Chat';

  @override
  String get fabGroupLabel => 'Gruppe';

  @override
  String get groupAutonomousPaused =>
      'Autonome svar er sat på pause. Send en besked, eller tryk på et navn for at fortsætte.';

  @override
  String get teaserRemoteTitle => 'Brug din computers AI overalt';

  @override
  String get teaserRemotePoint1 =>
      'Chat med LM Studio, Ollama og dine andre servere på mobildata eller et hvilket som helst Wi‑Fi.';

  @override
  String get teaserRemotePoint2 =>
      'Forbindelsen er krypteret, og kun din parrede telefon kan komme ind. Andre på samme Wi‑Fi kan ikke læse den.';

  @override
  String get teaserRemotePoint3 =>
      'Relæet sender beskederne videre uden at gemme dem. Par én gang med en QR-kode i LM Mini Connect.';

  @override
  String get teaserRemoteDemoPhone => 'Telefon';

  @override
  String get teaserRemoteDemoRelay => 'Sikkert relæ';

  @override
  String get teaserRemoteDemoTag => 'Virker, når du ikke er hjemme';

  @override
  String get teaserLiveTitle => 'Svar fortsætter, når du forlader appen';

  @override
  String get teaserLivePoint1 =>
      'Skift app, eller lås telefonen: svaret bliver ved med at blive genereret.';

  @override
  String get teaserLivePoint2 => 'Følg med på låseskærmen og i Dynamic Island.';

  @override
  String get teaserLivePoint3 => 'Få besked, i det øjeblik svaret er klar.';

  @override
  String get teaserLiveDemoWorking => 'LM Mini skriver et svar…';

  @override
  String get teaserLiveDemoDone => 'Svar klar';

  @override
  String get teaserCompactTitle => 'Ram aldrig kontekstgrænsen';

  @override
  String get teaserCompactPoint1 =>
      'Når en chat bliver for lang til modellen, opsummerer Komprimér den ældste del.';

  @override
  String get teaserCompactPoint2 =>
      'Chat videre i den samme samtale uden at miste tråden.';

  @override
  String get teaserCompactPoint3 => 'Ét tryk, og måleren falder igen.';

  @override
  String get teaserCompactDemoSummary =>
      'Resumé af den tidligere chat: din rejseplan, dit budget og dine datoer.';

  @override
  String get teaserRemoteDemoServer => 'Hjemmeserver';

  @override
  String get teaserRemoteDemoQuestion => 'Opsummér mine noter';

  @override
  String get teaserRemoteDemoAnswer => 'Sendt hjemmefra';

  @override
  String get teaserRemoteDemoBlocked => 'Blokeret';

  @override
  String get teaserRemoteDemoEncrypted => 'Krypteret';

  @override
  String get teaserRemoteDemoPaired => 'Kun parret telefon';

  @override
  String get teaserRemoteDemoNotStored => 'Gemmes ikke';

  @override
  String get teaserLiveDemoIsland => 'Svarer';

  @override
  String get teaserLockTitle => 'Hold dine chats private';

  @override
  String teaserLockPoint1(String method) {
    return 'LM Mini låser, når du forlader appen, og åbner med $method eller din PIN-kode.';
  }

  @override
  String get teaserLockPoint2 =>
      'Den, der tager din telefon, ser en lås, ikke dine chats.';

  @override
  String get teaserLockPoint3 =>
      'Vælg, hvor hurtigt den låser igen: med det samme eller efter et par minutter.';

  @override
  String get teaserLockDemoUnlocked => 'Låst op';

  @override
  String get teaserLockDemoFingerprint => 'Fingeraftryk';

  @override
  String appLockSubtitleBiometric(String method) {
    return 'Kræv $method eller en PIN-kode, efter appen er lukket';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'fingeraftryk';

  @override
  String get biometricFaceUnlock => 'ansigtsoplåsning';

  @override
  String get teaserBranchTitle => 'Prøv en anden vej uden at miste denne';

  @override
  String get teaserBranchPoint1 =>
      'Forgren fra en hvilken som helst besked for at udforske et andet spørgsmål eller svar.';

  @override
  String get teaserBranchPoint2 =>
      'Den oprindelige samtale forbliver præcis, som den var.';

  @override
  String get teaserBranchPoint3 =>
      'Skift mellem forgreninger når som helst for at sammenligne.';

  @override
  String get teaserBranchDemoQuestion => 'Planlæg en 3-dages rejse';

  @override
  String get teaserBranchDemoA => 'Gren A';

  @override
  String get teaserBranchDemoB => 'Gren B';

  @override
  String get teaserBranchDemoReplyA => 'Stranddage i Lissabon';

  @override
  String get teaserBranchDemoReplyB => 'Vandring i Alperne';

  @override
  String get teaserStatsTitle => 'Se, hvordan dine modeller reelt klarer sig';

  @override
  String get teaserStatsPoint1 =>
      'Hastighed, tid til første token og antal tokens for alle de modeller, du bruger.';

  @override
  String get teaserStatsPoint2 =>
      'Find den hurtigste model på din telefon eller computer med et enkelt blik.';

  @override
  String get teaserStatsPoint3 =>
      'Gemt privat på din konto, så de følger med til en ny enhed.';

  @override
  String get teaserStatsDemoMessages => 'beskeder';

  @override
  String get teaserStatsDemoFirstToken => 'første token';

  @override
  String get teaserBackupTitle => 'Sikkerhedskopiér dine chats privat';

  @override
  String get teaserBackupPoint1 =>
      'Chats krypteres på din telefon med din egen adgangssætning, før de uploades.';

  @override
  String get teaserBackupPoint2 => 'Ikke engang vi kan læse dem.';

  @override
  String get teaserBackupPoint3 =>
      'Gendan alt på en ny telefon med din adgangssætning.';

  @override
  String get teaserBackupDemoThis => 'Denne telefon';

  @override
  String get teaserBackupDemoNew => 'Ny telefon';

  @override
  String get teaserBackupDemoRestored => 'Chats gendannet';

  @override
  String get teaserHfTitle => 'Kør enhver model fra Hugging Face';

  @override
  String get teaserHfPoint1 =>
      'Søg blandt tusindvis af GGUF-modeller. Det er gratis at kigge.';

  @override
  String get teaserHfPoint2 =>
      'Vælg den størrelse, der passer til din telefon; vi tjekker, at den kan køre.';

  @override
  String get teaserHfPoint3 =>
      'Download én gang, og chat derefter helt offline.';

  @override
  String get teaserHfDemoFits => 'Passer';

  @override
  String get teaserHfDemoReady => 'Klar offline';

  @override
  String get teaserMemoryTitle => 'Chats, der husker dig';

  @override
  String get teaserMemoryPoint1 =>
      'Sig det én gang: dit navn, din kost, det projekt, du arbejder på.';

  @override
  String get teaserMemoryPoint2 =>
      'Hver ny chat ved allerede, hvad der er vigtigt.';

  @override
  String get teaserMemoryPoint3 =>
      'Gemt på denne enhed. Se, rediger eller slet ethvert minde.';

  @override
  String get teaserMemoryDemoTell => 'Jeg er vegetar og bor i Lissabon.';

  @override
  String get teaserMemoryDemoFact1 => 'Vegetar';

  @override
  String get teaserMemoryDemoFact2 => 'Bor i Lissabon';

  @override
  String get teaserMemoryDemoNewChat => 'Ny chat';

  @override
  String get teaserMemoryDemoAsk => 'Idéer til aftensmad i aften?';

  @override
  String get teaserMemoryDemoReply =>
      'Her er 3 vegetarsteder i nærheden af dig i Lissabon…';

  @override
  String get chatUnavailable => 'Denne chat er ikke længere tilgængelig.';

  @override
  String get chatUnavailableBack => 'Tilbage til chats';

  @override
  String get connectionSecurity => 'Forbindelsessikkerhed';

  @override
  String get connectionSecuritySubtitle =>
      'Krypteret under overførsel (HTTPS). Chats går gennem LM Mini-relæet og er ikke end-to-end-krypteret.';

  @override
  String nudgeProPitch(int count) {
    return 'Pro tilføjer $count funktioner, blandt andet websøgning, minder og fjernadgang til dine modeller overalt, ikke kun på Wi-Fi derhjemme. Alt andet forbliver gratis.';
  }

  @override
  String get nudgeProPitchShort =>
      'Pro tilføjer websøgning, minder og fjernadgang til dine modeller overalt, ikke kun på Wi-Fi derhjemme. Alt andet forbliver gratis.';

  @override
  String nudgeGetProPerMonth(String price) {
    return 'Få Pro for $price/md.';
  }

  @override
  String nudgeBilledYearly(String price) {
    return 'Opkræves årligt med $price';
  }

  @override
  String get imagePromptStyleTitle => 'Stil for billedprompts';

  @override
  String imagePromptStyleHelp(String server) {
    return 'Hvordan AI\'en skriver billedprompts til $server. Lad feltet stå tomt for kommaseparerede tags. Til Flux eller Krea kan du prøve: one natural English sentence describing the scene.';
  }

  @override
  String get aboutYouTitle => 'Om dig';

  @override
  String get aboutYouSubtitle => 'Dit navn, og hvad AI\'en skal vide om dig';

  @override
  String get aboutYouIntro =>
      'Gemmes på denne enhed og sendes med hver chat, så du ikke behøver at præsentere dig selv hver gang.';

  @override
  String get aboutYouNameLabel => 'Dit navn';

  @override
  String get aboutYouNameHint => 'Hvad AI\'en skal kalde dig';

  @override
  String get aboutYouAboutLabel => 'Om dig';

  @override
  String get aboutYouAboutHint =>
      'For eksempel: hvad du laver, hvad du kan lide, hvordan du vil have svar.';

  @override
  String get storage => 'Lagerplads';

  @override
  String get storageSettingsSubtitle => 'Se, hvad der fylder, og ryd op';

  @override
  String get storageUsedByApp => 'Brugt af LM Mini på denne enhed';

  @override
  String get storageMeasuring => 'Måler…';

  @override
  String storageFreeUpTitle(String size) {
    return 'Frigør $size';
  }

  @override
  String get storageFreeUpBody =>
      'Rester fra slettede chats, ubrugte filer og midlertidige filer. Dine chats, modeller og personaer forbliver, som de er.';

  @override
  String get storageCleanUp => 'Ryd op';

  @override
  String storageFreed(String size) {
    return 'Frigjorde $size';
  }

  @override
  String get storageAllClean => 'Intet at rydde op';

  @override
  String get storageWhatTakesSpace => 'Hvad der fylder';

  @override
  String get storageSectionChats => 'Chats';

  @override
  String get storageSectionModels => 'Modeller på enheden';

  @override
  String get storageSectionImageModels => 'Billedmodeller';

  @override
  String get storageSectionVoices => 'Stemmer';

  @override
  String get storageSectionSpeech => 'Talegenkendelse';

  @override
  String get storageSectionGeneratedImages => 'Genererede billeder';

  @override
  String get storageSectionAttachments => 'Vedhæftede filer';

  @override
  String get storageSectionTranscriptions => 'Transskriptionsoptagelser';

  @override
  String get storageSectionLeftovers => 'Rester';

  @override
  String get storageSectionTemporary => 'Midlertidige filer';

  @override
  String get storageAboutChats =>
      'Beskeder og de billeder, der er sendt i dem. Når du sletter en chat, fjernes den permanent fra denne enhed.';

  @override
  String get storageAboutModels =>
      'AI-modeller, der er downloadet for at køre på denne enhed. Du kan downloade dem igen senere.';

  @override
  String get storageAboutImageModels =>
      'Modeller, der bruges til at lave billeder på denne enhed. Du kan downloade dem igen senere.';

  @override
  String get storageAboutVoices =>
      'Stemmepakker til oplæsning af svar. Du kan downloade dem igen i stemmeindstillingerne.';

  @override
  String get storageAboutSpeech =>
      'Modeller, der omdanner din tale til tekst. Du kan downloade dem igen i stemmeindstillingerne.';

  @override
  String get storageAboutGeneratedImages =>
      'Billeder og videoer, der er lavet i dine chats. Når du sletter et, fjernes billedet; chatteksten bliver.';

  @override
  String get storageAboutAttachments =>
      'Dokumenter, du har vedhæftet beskeder. Chatten beholder den tekst, den læste fra dem.';

  @override
  String get storageAboutTranscriptions =>
      'Lyd, der er gemt sammen med dine transskriptioner. Når du sletter en, fjernes transskriptionen også.';

  @override
  String get storageAboutLeftovers =>
      'Data, som intet i appen bruger længere. Det er sikkert at slette.';

  @override
  String get storageAboutTemporary =>
      'Filer, der er lavet under eksport, oplæsning af svar eller fejlrapportering. Det er sikkert at slette.';

  @override
  String get storageItemDeletedChatMessages => 'Beskeder fra slettede chats';

  @override
  String get storageItemUnusedAttachments => 'Filer fra slettede beskeder';

  @override
  String get storageItemUnusedImages => 'Billeder, der ikke længere bruges';

  @override
  String get storageItemModelLeftovers => 'Filer fra fjernede modeller';

  @override
  String get storageItemExports => 'Eksporterede chats';

  @override
  String get storageItemErrorLogs => 'Fejllogs';

  @override
  String get storageItemSpeechAudio => 'Lyd fra oplæste svar';

  @override
  String get storageItemOtherTemp => 'Andre midlertidige filer';

  @override
  String get storageUnfinishedDownload => 'Ufuldført download';

  @override
  String storageMessageCount(int count) {
    return 'Beskeder: $count';
  }

  @override
  String storageFileCount(int count) {
    return 'Filer: $count';
  }

  @override
  String storageItemCount(int count) {
    return 'Elementer: $count';
  }

  @override
  String storageDeleteSelected(String size) {
    return 'Slet $size';
  }

  @override
  String storageDeleteConfirmTitle(int count) {
    return 'Slet $count elementer?';
  }

  @override
  String storageDeleteConfirmBody(String size) {
    return 'Dette frigør $size. Det kan ikke fortrydes.';
  }

  @override
  String get storageEmptySection => 'Intet her';

  @override
  String get premiumStorage => 'Lagerplads';

  @override
  String get premiumStorageTagline => 'Se og frigør plads';

  @override
  String get premiumStorageDescription =>
      'Se, hvor meget plads dine chats, modeller, billeder og filer bruger, og slet det hele eller kun det, du vælger.';

  @override
  String get teaserStorageTitle => 'Se, hvad der fylder på din enhed';

  @override
  String get teaserStoragePoint1 =>
      'Se pladsen, der bruges af chats, modeller, billeder og filer';

  @override
  String get teaserStoragePoint2 =>
      'Ryd op i rester og midlertidige filer med ét tryk';

  @override
  String get teaserStoragePoint3 =>
      'Vælg præcis, hvad der skal slettes, største først';

  @override
  String get agentMode => 'Opgave';

  @override
  String get agentModeEnabled =>
      'Opgavetilstand slået til: modellen planlægger og arbejder trin for trin';

  @override
  String get agentModeDisabled => 'Opgavetilstand slået fra';

  @override
  String get agentTaskTitle => 'Opgave';

  @override
  String get agentTasksTitle => 'Opgaver i denne chat';

  @override
  String get agentHint => 'Beskriv en opgave…';

  @override
  String get agentWorking => 'Arbejder…';

  @override
  String get agentFinished => 'Færdig';

  @override
  String get agentStopped => 'Stoppet';

  @override
  String agentBrowserOpening(String site) {
    return 'Åbner $site';
  }

  @override
  String agentBrowserSearching(String query) {
    return 'Søger efter $query';
  }

  @override
  String agentBrowserClicking(String label) {
    return 'Klikker på $label';
  }

  @override
  String get agentBrowserClickingPlain => 'Klikker';

  @override
  String agentBrowserTyping(String text) {
    return 'Skriver $text';
  }

  @override
  String get agentBrowserScrolling => 'Ruller';

  @override
  String get agentBrowserReading => 'Læser siden';

  @override
  String get agentBrowserTakeOver =>
      'Her kan du selv bruge siden, for eksempel for at logge ind.';

  @override
  String get agentBrowserDone =>
      'Opgaven er færdig. Luk browseren, når du er klar.';

  @override
  String get agentBrowserOpenExternal => 'Åbn i din browser';

  @override
  String get agentBrowserSmaller => 'Gør mindre';

  @override
  String get agentBrowserLarger => 'Gør større';

  @override
  String agentBrowsedPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Besøgte $count sider',
      one: 'Besøgte 1 side',
    );
    return '$_temp0';
  }

  @override
  String agentBrowsedActions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count handlinger',
      one: '1 handling',
    );
    return '$_temp0';
  }

  @override
  String get modelNoToolSupport =>
      'Denne model understøtter ikke brug af værktøjer.';

  @override
  String get serverRunOnDevice => 'Kør AI på denne enhed';

  @override
  String get serverWorksOffline => 'Virker offline — ingen computer nødvendig';

  @override
  String serverWorksOfflineOn(String machine) {
    return 'Virker offline på denne $machine';
  }

  @override
  String serverEngine(String name) {
    return 'Motor: $name';
  }

  @override
  String get serverOnYourComputer => 'På din computer';

  @override
  String get serverCantReachComputer => 'Kan ikke nå din computer';

  @override
  String get serverPairedTapToUse => 'Parret · tryk for at bruge';

  @override
  String serverNameVia(String name, String transport) {
    return '$name via $transport';
  }

  @override
  String serverPairedVia(String transport) {
    return 'Parret via $transport';
  }

  @override
  String serverImageGenPairedVia(String transport) {
    return 'Billedgenerering · parret via $transport';
  }

  @override
  String get serverMore => 'Flere servere';

  @override
  String get serverMoreRemoteSubtitle =>
      'Cloud-udbydere og gemte telefonservere';

  @override
  String get serverMoreSubtitle =>
      'Tilføj, omdøb eller administrer alle servere';

  @override
  String get serverAdd => 'Tilføj server';

  @override
  String get serverAddRemoteSubtitle =>
      'Cloud-API\'er — lokale apps bliver på Connect';

  @override
  String get serverTestAll => 'Test servere';

  @override
  String get settingsTranscriptionSubtitle =>
      'Whisper-downloads og transskriberede filer';

  @override
  String get settingsAppleWatchSubtitle =>
      'Personaer på urets startskærm, og om assistentens svar vises i en boble.';

  @override
  String get settingsSiriShortcuts => 'Siri og Genveje';

  @override
  String get settingsSiriShortcutsSubtitle =>
      'Stemmesøgning, stemmechat, eksempler på genveje og URL-skemaet lmmini://.';

  @override
  String get arenaShareSpeedSubtitle =>
      'Kun anonym enhed + model + hastighed. Ingen prompts eller svar.';

  @override
  String get chatGreetingTitle => 'Hej!';

  @override
  String get chatGreetingSubtitle => 'Hvad kan jeg hjælpe dig med i dag?';

  @override
  String get starterChatFiles => 'Chat med filer';

  @override
  String get starterTranslate => 'Oversæt';

  @override
  String get starterTranslateSubtitle => 'Indsæt tekst og oversæt';

  @override
  String get starterTranscribe => 'Transskriber';

  @override
  String get starterTranscribeSubtitle => 'Lyd → tekst + spørgsmål';

  @override
  String get starterNewPersona => 'Ny persona';

  @override
  String get starterNewPersonaSubtitle => 'AI-avatar + prompt';

  @override
  String get starterCreate => 'Opret';

  @override
  String get starterAudioChat => 'Lydchat';

  @override
  String get starterImagesTitle => 'Billeder';

  @override
  String get composerAttach => 'Vedhæft';

  @override
  String get composerPaste => 'Indsæt';
}
