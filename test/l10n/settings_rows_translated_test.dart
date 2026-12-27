import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';

/// Rows of the main Settings page and the empty chat that used to be
/// written in English in the code, so they stayed English in every language.
void main() {
  final en = lookupAppLocalizations(const Locale('en'));

  List<String> rows(AppLocalizations l) => [
        l.serverRunOnDevice,
        l.serverWorksOffline,
        l.serverOnYourComputer,
        l.serverCantReachComputer,
        l.serverPairedTapToUse,
        l.serverPairedVia('Home'),
        l.serverImageGenPairedVia('Home'),
        l.serverMore,
        l.serverAdd,
        l.serverAddRemoteSubtitle,
        l.serverTestAll,
        l.settingsTranscriptionSubtitle,
        l.settingsAppleWatchSubtitle,
        l.settingsSiriShortcutsSubtitle,
        l.arenaShareSpeedSubtitle,
        l.chatGreetingSubtitle,
        l.starterChatFiles,
        l.starterTranslateSubtitle,
        l.starterNewPersona,
        l.composerAttach,
      ];

  for (final code in ['da', 'de', 'eo', 'es', 'fr', 'ru', 'zh']) {
    test('$code has its own text for the Settings and empty-chat rows', () {
      final l = lookupAppLocalizations(Locale(code));
      final english = rows(en);
      final local = rows(l);
      for (var i = 0; i < local.length; i++) {
        expect(local[i], isNot(english[i]), reason: '$code row $i');
        expect(local[i].trim(), isNotEmpty);
      }
      expect(l.serverNameVia('LM Studio', 'Home'), contains('LM Studio'));
      expect(l.serverNameVia('LM Studio', 'Home'), contains('Home'));
      expect(l.serverEngine('MLX'), contains('MLX'));
      expect(l.serverWorksOfflineOn('Mac'), contains('Mac'));
    });
  }
}
