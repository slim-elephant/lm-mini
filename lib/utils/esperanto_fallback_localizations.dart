import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// Flutter ships no Esperanto text for its own widgets (date pickers, "Copy",
/// "Paste", tooltips). Without these, choosing Esperanto would leave every
/// Material widget without localizations and throw. LM Mini's own text is
/// in `app_eo.arb`; Flutter's built-in bits fall back to English.
const List<LocalizationsDelegate<dynamic>> esperantoFallbackDelegates = [
  _EoFallback<MaterialLocalizations>(GlobalMaterialLocalizations.delegate),
  _EoFallback<CupertinoLocalizations>(GlobalCupertinoLocalizations.delegate),
  _EoFallback<WidgetsLocalizations>(GlobalWidgetsLocalizations.delegate),
];

class _EoFallback<T> extends LocalizationsDelegate<T> {
  const _EoFallback(this._inner);

  final LocalizationsDelegate<T> _inner;

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'eo';

  @override
  Future<T> load(Locale locale) => _inner.load(const Locale('en'));

  @override
  bool shouldReload(_EoFallback<T> old) => false;
}
