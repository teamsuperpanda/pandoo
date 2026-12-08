import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/language_options.dart';

void main() {
  test('offers exactly one option per supported locale', () {
    final options = languageOptionsFor(AppLocalizations.supportedLocales);

    expect(options, hasLength(AppLocalizations.supportedLocales.length));
    expect(
      options.map((option) => option.tag),
      containsAll(AppLocalizations.supportedLocales.map(tagFromLocale)),
    );
  });

  test('names every supported locale instead of showing its tag', () {
    for (final option in languageOptionsFor(
      AppLocalizations.supportedLocales,
    )) {
      expect(option.displayName, isNot(option.tag), reason: option.tag);
    }
  });

  test('offers regional variants for languages that have them', () {
    final tags = languageOptionsFor(
      AppLocalizations.supportedLocales,
    ).map((option) => option.tag);

    expect(tags, containsAll(['pt', 'pt-BR', 'pt-PT']));
    expect(tags, containsAll(['en', 'en-GB', 'en-AU']));
    expect(tags, containsAll(['fr', 'fr-CA', 'fr-FR']));
    expect(tags, containsAll(['es', 'es-419']));
    expect(tags, containsAll(['zh', 'zh-CN', 'zh-HK', 'zh-TW']));
  });

  test('keeps the locale behind each option', () {
    final options = languageOptionsFor([
      const Locale('pt', 'BR'),
      const Locale('de'),
    ]);

    expect(options.first.tag, 'pt-BR');
    expect(options.first.locale, const Locale('pt', 'BR'));
    expect(options.last.locale, const Locale('de'));
  });

  test('falls back to the tag for a locale with no known name', () {
    final options = languageOptionsFor([const Locale('xx')]);

    expect(options.single.displayName, 'xx');
  });

  test('parses regional tags into a locale', () {
    expect(localeFromTag('pt-BR'), const Locale('pt', 'BR'));
    expect(localeFromTag('zh-TW'), const Locale('zh', 'TW'));
    expect(localeFromTag('de'), const Locale('de'));
  });

  test('round-trips a locale back to a tag', () {
    expect(tagFromLocale(const Locale('pt', 'BR')), 'pt-BR');
    expect(tagFromLocale(const Locale('de')), 'de');
  });
}
