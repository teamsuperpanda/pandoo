// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

// Fails when a new English string is added without a translation, or when a
// non-English ARB keeps an English value that is not a deliberate exception.
//
// Flutter writes lib/l10n/untranslated.json during `flutter gen-l10n`. The
// committed tool/l10n_baseline.json records the gaps that already existed when
// the gate was introduced. Any new (locale, key) pair fails CI. Removing a gap
// from the baseline is encouraged; adding one is not.

import 'dart:convert';
import 'dart:io';

// Values that legitimately match English in the listed locales; '*' means any.
const _allowedEnglish = <String, Set<String>>{
  'appTitle': {'*'},
  'appStore': {'*'},
  'googlePlay': {'*'},
  'agendaTitle': {
    'af',
    'ca',
    'de',
    'es',
    'es_419',
    'eu',
    'fil',
    'fr',
    'fr_CA',
    'fr_FR',
    'id',
    'it',
    'ms',
    'nb',
    'nl',
    'pt',
    'pt_BR',
    'pt_PT',
  },
  'animateAddButton': {'da', 'de', 'fr', 'fr_CA', 'fr_FR', 'sv'},
  'pin': {'ms'},
  'accentOrange': {'da', 'de', 'fr', 'fr_CA', 'fr_FR', 'sv'},
  'archive': {'fil'},
  'listColor': {'ca', 'es', 'es_419'},
  'listColorAmber': {'af', 'fil', 'nl'},
  'listColorIndigo': {
    'af',
    'da',
    'de',
    'et',
    'eu',
    'fi',
    'fil',
    'fr',
    'fr_CA',
    'fr_FR',
    'hr',
    'lt',
    'lv',
    'nb',
    'nl',
    'ro',
    'sl',
    'sq',
    'sv',
  },
  'listDefault': {'fil', 'id'},
  'note': {'da', 'fr', 'fr_CA', 'fr_FR'},
  'passphrase': {'de', 'fil', 'it'},
  'privacy': {'fil', 'it', 'nl'},
  'sourceCode': {'fil'},
  'system': {'da', 'de', 'fil', 'nb', 'pl', 'sv'},
  'tags': {'de'},
  'versionLabel': {'da', 'de', 'fr', 'fr_CA', 'fr_FR', 'sv'},
};

void main() {
  final current = _readMap('lib/l10n/untranslated.json');
  final baseline = _readMap('tool/l10n_baseline.json');
  final failures = <String>[
    ...missingKeyFailures(current, baseline),
    ...englishValueFailures(
      _readTemplate('lib/l10n/app_en.arb'),
      _readTranslations('lib/l10n'),
    ),
  ];

  if (failures.isEmpty) {
    stdout.writeln('l10n gate: no untranslated keys');
    return;
  }
  stderr.writeln('l10n gate: ${failures.length} untranslated key(s)');
  for (final failure in failures) {
    stderr.writeln('  - $failure');
  }
  stderr.writeln(
    'Add the translation to the ARB file, or document why the English '
    'fallback is acceptable and update the baseline or allowlist.',
  );
  exitCode = 1;
}

List<String> missingKeyFailures(
  Map<String, List<String>> current,
  Map<String, List<String>> baseline,
) {
  final failures = <String>[];
  current.forEach((locale, keys) {
    final allowed = baseline[locale] ?? const <String>[];
    for (final key in keys) {
      if (!allowed.contains(key)) {
        failures.add('$locale is missing "$key"');
      }
    }
  });
  return failures;
}

List<String> englishValueFailures(
  Map<String, String> template,
  Map<String, Map<String, String>> translations,
) {
  final failures = <String>[];
  translations.forEach((locale, values) {
    template.forEach((key, english) {
      if (values[key] != english) return;
      if (_isAllowedEnglish(locale, key)) return;
      failures.add('$locale has "$key" identical to English');
    });
  });
  return failures;
}

bool _isAllowedEnglish(String locale, String key) {
  final locales = _allowedEnglish[key];
  return locales != null && (locales.contains('*') || locales.contains(locale));
}

Map<String, String> _readTemplate(String path) => {
  for (final entry in _readJson(path).entries)
    if (!entry.key.startsWith('@') && entry.value is String)
      entry.key: entry.value as String,
};

Map<String, Map<String, String>> _readTranslations(String directory) {
  final translations = <String, Map<String, String>>{};
  for (final entity in Directory(directory).listSync()) {
    final name = entity.uri.pathSegments.last;
    if (!name.startsWith('app_') || !name.endsWith('.arb')) continue;
    final locale = name.substring('app_'.length, name.length - '.arb'.length);
    if (locale == 'en' || locale.startsWith('en_')) continue;
    final json = _readJson(entity.path);
    translations[locale] = {
      for (final entry in json.entries)
        if (!entry.key.startsWith('@') && entry.value is String)
          entry.key: entry.value as String,
    };
  }
  return translations;
}

Map<String, List<String>> _readMap(String path) => {
  for (final entry in _readJson(path).entries)
    entry.key: (entry.value as List).cast<String>(),
};

Map<String, dynamic> _readJson(String path) {
  final file = File(path);
  if (!file.existsSync()) {
    stderr.writeln('l10n gate: missing $path (run flutter gen-l10n)');
    exit(1);
  }
  final decoded = jsonDecode(file.readAsStringSync());
  if (decoded is! Map<String, dynamic>) {
    stderr.writeln('l10n gate: $path is not a JSON object');
    exit(1);
  }
  return decoded;
}
