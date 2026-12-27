import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/l10n/app_localizations.dart';
import 'package:lm_mini/utils/web_search_sources.dart';
import 'package:lm_mini/widgets/search_source_pile.dart';

/// Ticket: "Invalid argument(s): 80.0" in portrait on iPhone. With less
/// than 80 of room the pile called `clamp(80, maxWidth)` and threw.
void main() {
  const sources = [
    WebSearchSource(
        title: 'A', url: 'https://a.example', snippet: '', host: 'a.example',
        siteName: 'A'),
    WebSearchSource(
        title: 'B', url: 'https://b.example', snippet: '', host: 'b.example',
        siteName: 'B'),
  ];

  for (final width in [40.0, 79.0, 200.0]) {
    testWidgets('source icons build and expand in $width of room',
        (tester) async {
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: width,
              child: const ClipRect(
                child: SearchSourcePile(
                    sources: sources, textColor: Colors.black, compact: true),
              ),
            ),
          ),
        ),
      ));
      expect(tester.takeException(), isNull);
      await tester.tap(find.byType(SearchSourcePile), warnIfMissed: false);
      await tester.pump();
      final e = tester.takeException();
      expect(e is ArgumentError, isFalse, reason: '$e');
    });
  }
}
