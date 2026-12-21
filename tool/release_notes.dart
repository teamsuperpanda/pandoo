// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

// Writes the Play changelog and the App Store release note for the current
// build number from release_notes.json, and validates store metadata.
// Run from the repository root:
//
//   dart run tool/release_notes.dart          # write store files
//   dart run tool/release_notes.dart --check  # validate metadata and notes
//   dart run tool/release_notes.dart --tag v3.0.0
//
// release_notes.json keys are Google Play locale codes. Play folders use those
// codes directly, while App Store folders use App Store Connect shortcodes, so
// iosLocales maps each Play code to its App Store locale. Pandoo's primary App
// Store locale is en-AU, so the en-US note maps to en-AU.
//
// When release_notes.json has no en-US entry, the newest `## ` section of
// CHANGELOG.md supplies en-US copy, truncated to Play's 500 character limit.
// An explicit en-US entry in release_notes.json overrides that fallback.
//
// Only locales that already have a store directory are written, so the script
// never invents a locale the stores do not publish. A language with no entry in
// release_notes.json falls back to the en-US text when writing, while --check
// requires every store locale to have its own note.

import 'dart:convert';
import 'dart:io';

/// Brand name used in every store listing.
const String storeBrand = 'Pandoo';

/// release_notes.json (Play locale code) to Google Play metadata locale.
const Map<String, String> playLocales = {
  'ar': 'ar',
  'cs-CZ': 'cs-CZ',
  'da-DK': 'da-DK',
  'de-DE': 'de-DE',
  'en-GB': 'en-GB',
  'en-US': 'en-US',
  'es-419': 'es-419',
  'es-ES': 'es-ES',
  'fi-FI': 'fi-FI',
  'fr-FR': 'fr-FR',
  'hi-IN': 'hi-IN',
  'hu-HU': 'hu-HU',
  'id': 'id',
  'it-IT': 'it-IT',
  'iw-IL': 'iw-IL',
  'ja-JP': 'ja-JP',
  'ko-KR': 'ko-KR',
  'nl-NL': 'nl-NL',
  'no-NO': 'no-NO',
  'pl-PL': 'pl-PL',
  'pt-BR': 'pt-BR',
  'pt-PT': 'pt-PT',
  'ro': 'ro',
  'ru-RU': 'ru-RU',
  'sk': 'sk',
  'sv-SE': 'sv-SE',
  'th': 'th',
  'tr-TR': 'tr-TR',
  'uk': 'uk',
  'vi': 'vi',
  'zh-CN': 'zh-CN',
  'zh-TW': 'zh-TW',
};

/// release_notes.json (Play locale code) to App Store metadata locale.
const Map<String, String> iosLocales = {
  'ar': 'ar-SA',
  'cs-CZ': 'cs',
  'da-DK': 'da',
  'de-DE': 'de-DE',
  'en-GB': 'en-GB',
  'en-US': 'en-AU',
  'es-419': 'es-MX',
  'es-ES': 'es-ES',
  'fi-FI': 'fi',
  'fr-FR': 'fr-FR',
  'hi-IN': 'hi',
  'hu-HU': 'hu',
  'id': 'id',
  'it-IT': 'it',
  'iw-IL': 'he',
  'ja-JP': 'ja',
  'ko-KR': 'ko',
  'nl-NL': 'nl-NL',
  'no-NO': 'no',
  'pl-PL': 'pl',
  'pt-BR': 'pt-BR',
  'pt-PT': 'pt-PT',
  'ro': 'ro',
  'ru-RU': 'ru',
  'sk': 'sk',
  'sv-SE': 'sv',
  'th': 'th',
  'tr-TR': 'tr',
  'uk': 'uk',
  'vi': 'vi',
  'zh-CN': 'zh-Hans',
  'zh-TW': 'zh-Hant',
};

const String _androidMetadata = 'android/fastlane/metadata/android';
const String _iosMetadata = 'ios/fastlane/metadata';
const String _emDash = '\u2014';

final RegExp _versionLine = RegExp(
  r'^version:\s*\d+\.\d+\.\d+\+(\d+)\s*$',
  multiLine: true,
);

class ReleaseNote {
  const ReleaseNote({required this.language, required this.text});

  final String language;
  final String text;
}

List<ReleaseNote> parseReleaseNotes(String json) {
  final decoded = jsonDecode(json);
  if (decoded is! List) {
    throw const FormatException('release_notes.json must be a JSON array');
  }

  final notes = <ReleaseNote>[];
  final seen = <String>{};
  for (final entry in decoded) {
    if (entry is! Map ||
        entry['language'] is! String ||
        entry['text'] is! String) {
      throw FormatException(
        'release_notes.json entry is not {language, text}: $entry',
      );
    }
    final language = entry['language'] as String;
    final text = entry['text'] as String;
    if (seen.contains(language)) {
      throw FormatException('release note for $language is duplicated.');
    }
    if (text.trim().isEmpty) {
      throw FormatException('release note for $language is empty.');
    }
    if (text.length > 500) {
      throw FormatException(
        'release note for $language is ${text.length} characters; '
        'Play allows 500.',
      );
    }
    seen.add(language);
    notes.add(ReleaseNote(language: language, text: text));
  }
  return notes;
}

int parseVersionCode(String pubspec) {
  final build = _versionLine.firstMatch(pubspec)?.group(1);
  if (build == null) {
    throw const FormatException('pubspec.yaml has no version: x.y.z+build');
  }
  return int.parse(build);
}

String parseVersionName(String pubspec) {
  final match = RegExp(
    r'^version:\s*([0-9]+\.[0-9]+\.[0-9]+)\+[0-9]+\s*$',
    multiLine: true,
  ).firstMatch(pubspec);
  if (match == null) {
    throw const FormatException('pubspec.yaml has no version: x.y.z+build');
  }
  return match.group(1)!;
}

void validateTag(String tag, String version) {
  final match = RegExp(r'^v([0-9]+\.[0-9]+\.[0-9]+)$').firstMatch(tag);
  if (match == null) {
    throw FormatException(
      'Tag "$tag" is invalid. Use vMAJOR.MINOR.PATCH, for example '
      'v$version. The build number lives in pubspec.yaml.',
    );
  }
  if (match.group(1) != version) {
    throw FormatException(
      'Tag "$tag" does not match pubspec version $version. '
      'Bump pubspec.yaml or retag.',
    );
  }
}

/// Adds an `en-US` note derived from the newest [changelog] section when
/// [notes] has no explicit `en-US` entry.
List<ReleaseNote> withEnglishFallback(
  List<ReleaseNote> notes, {
  required String changelog,
  required String version,
}) {
  if (notes.any((note) => note.language == 'en-US')) return notes;
  final generated = latestChangelogEntry(changelog);
  if (generated.isEmpty) return notes;
  return [
    ...notes,
    ReleaseNote(
      language: 'en-US',
      text: truncateStoreNote("What's new in $version:\n$generated"),
    ),
  ];
}

/// Extracts the newest `## ` section of CHANGELOG.md as plain store copy.
String latestChangelogEntry(String changelog) {
  final lines = changelog.split('\n');
  final start = lines.indexWhere((line) => line.startsWith('## '));
  if (start < 0) return '';
  var end = lines.indexWhere((line) => line.startsWith('## '), start + 1);
  if (end < 0) end = lines.length;
  final buffer = StringBuffer();
  for (var i = start + 1; i < end; i++) {
    var line = lines[i].trimRight();
    if (line.trim().isEmpty) continue;
    if (line.startsWith('### ')) {
      if (buffer.isNotEmpty) buffer.writeln();
      buffer.writeln('${line.substring(4).trim()}:');
      continue;
    }
    line = line.replaceAllMapped(
      RegExp(r'\[([^\]]+)\]\([^)]+\)'),
      (match) => match.group(1)!,
    );
    if (line.startsWith('* ')) {
      line = '• ${line.substring(2)}';
    }
    buffer.writeln(line);
  }
  return buffer.toString().trim();
}

/// Truncates generated store copy to the 500 character Play limit.
String truncateStoreNote(String text, {int maxLength = 500}) {
  if (text.length <= maxLength) return text;
  final cut = text.lastIndexOf('\n', maxLength - 1);
  final trimmed =
      (cut > 0 ? text.substring(0, cut) : text.substring(0, maxLength - 1))
          .trimRight();
  return '$trimmed…';
}

String renderChangelog(ReleaseNote note) => '${note.text}\n';

/// Writes one file per existing store locale below [root] and returns the
/// paths it wrote, relative to [root].
List<String> writeChangelogs({
  required Directory root,
  required List<ReleaseNote> notes,
  required int versionCode,
}) {
  final texts = {for (final note in notes) note.language: note.text};
  final fallback = texts['en-US'];
  if (fallback == null) {
    throw const FormatException('release_notes.json has no en-US note');
  }

  final written = <String>[];
  void write(String metadata, MapEntry<String, String> locale, String file) {
    final directory = '${root.path}/$metadata/${locale.value}';
    if (!Directory(directory).existsSync()) {
      return;
    }
    File('$directory/$file')
      ..createSync(recursive: true)
      ..writeAsStringSync('${texts[locale.key] ?? fallback}\n');
    written.add('$metadata/${locale.value}/$file');
  }

  for (final locale in playLocales.entries) {
    write(_androidMetadata, locale, 'changelogs/$versionCode.txt');
  }
  for (final locale in iosLocales.entries) {
    write(_iosMetadata, locale, 'release_notes.txt');
  }
  return written;
}

/// Validates release notes for the next release.
///
/// Every note must mention [version] and fit the 500 character Play limit.
/// When store folders are supplied, every folder must have a note and every
/// note must map to an existing folder for both stores.
void validateReleaseNotes(
  List<ReleaseNote> notes, {
  required String version,
  Iterable<String> androidFolders = const [],
  Iterable<String> iosFolders = const [],
}) {
  if (notes.isEmpty) {
    throw const FormatException('No store release notes are configured.');
  }
  final seen = <String>{};
  for (final note in notes) {
    if (!seen.add(note.language)) {
      throw FormatException('release note for ${note.language} is duplicated.');
    }
    if (note.text.trim().isEmpty) {
      throw FormatException('release note for ${note.language} is empty.');
    }
    if (note.text.length > 500) {
      throw FormatException(
        'release note for ${note.language} is ${note.text.length} characters; '
        'Play allows 500.',
      );
    }
    if (!note.text.contains(version)) {
      throw FormatException(
        'release note for ${note.language} does not mention $version. '
        'Update release_notes.json for this release.',
      );
    }
    if (note.text.contains(_emDash)) {
      throw FormatException(
        'release note for ${note.language} contains an em dash (U+2014); '
        'use a hyphen, comma or parentheses instead.',
      );
    }
    if (!playLocales.containsKey(note.language)) {
      throw FormatException(
        'release note language "${note.language}" has no Google Play locale '
        'mapping.',
      );
    }
    if (!iosLocales.containsKey(note.language)) {
      throw FormatException(
        'release note language "${note.language}" has no App Store locale '
        'mapping.',
      );
    }
  }

  final androidSet = androidFolders.toSet();
  final iosSet = iosFolders.toSet();
  for (final note in notes) {
    final playLocale = playLocales[note.language]!;
    if (androidSet.isNotEmpty && !androidSet.contains(playLocale)) {
      throw FormatException(
        'Release note for ${note.language} maps to Play locale "$playLocale" '
        'but that metadata folder does not exist.',
      );
    }
    final iosLocale = iosLocales[note.language]!;
    if (iosSet.isNotEmpty && !iosSet.contains(iosLocale)) {
      throw FormatException(
        'Release note for ${note.language} maps to App Store locale '
        '"$iosLocale" but that metadata folder does not exist.',
      );
    }
  }
  final notePlayLocales = notes.map((note) => playLocales[note.language]!);
  for (final locale in androidSet) {
    if (!notePlayLocales.contains(locale)) {
      throw FormatException(
        'Android store locale "$locale" has no release note in '
        'release_notes.json.',
      );
    }
  }
  final noteIosLocales = notes.map((note) => iosLocales[note.language]!);
  for (final locale in iosSet) {
    if (!noteIosLocales.contains(locale)) {
      throw FormatException(
        'iOS store locale "$locale" has no release note in '
        'release_notes.json.',
      );
    }
  }
}

/// Validates every App Store metadata folder under [root].
///
/// Each locale folder must contain non-empty name, subtitle, description,
/// keywords, support URL and privacy URL files, plus release notes unless
/// [requireReleaseNotes] is false because they will be generated. Store copy
/// must fit App Store limits, keep the brand name and avoid em dashes.
void validateIosMetadata(Directory root, {bool requireReleaseNotes = true}) {
  final fields = <({String name, int? maxLength, bool? brand})>[
    (name: 'name.txt', maxLength: 30, brand: true),
    (name: 'subtitle.txt', maxLength: 30, brand: null),
    (name: 'description.txt', maxLength: 4000, brand: null),
    (name: 'keywords.txt', maxLength: 100, brand: null),
    (name: 'support_url.txt', maxLength: null, brand: null),
    (name: 'privacy_url.txt', maxLength: null, brand: null),
    if (requireReleaseNotes)
      (name: 'release_notes.txt', maxLength: 4000, brand: null),
  ];
  final locales = storeLocales(root);
  for (final locale in locales) {
    for (final field in fields) {
      final text = _validateMetadataFile(
        '${root.path}/$locale/${field.name}',
        maxLength: field.maxLength,
      );
      if (field.brand == true && text != storeBrand) {
        throw FormatException(
          'App Store name must be "$storeBrand": '
          '${root.path}/$locale/${field.name}.',
        );
      }
    }
    _validateOptionalMetadataFile(
      '${root.path}/$locale/promotional_text.txt',
      maxLength: 170,
    );
    _validateOptionalMetadataFile(
      '${root.path}/$locale/marketing_url.txt',
      maxLength: null,
    );
  }
}

/// Validates every Google Play listing folder under [root].
///
/// Each locale folder must contain non-empty title, short description and full
/// description files within Play limits, with the brand name and no em dashes.
void validateAndroidMetadata(Directory root) {
  final fields = <({String name, int? maxLength, bool? brand})>[
    (name: 'title.txt', maxLength: 30, brand: true),
    (name: 'short_description.txt', maxLength: 80, brand: null),
    (name: 'full_description.txt', maxLength: 4000, brand: null),
  ];
  for (final locale in storeLocales(root)) {
    for (final field in fields) {
      final text = _validateMetadataFile(
        '${root.path}/$locale/${field.name}',
        maxLength: field.maxLength,
      );
      if (field.brand == true && text != storeBrand) {
        throw FormatException(
          'Play title must be "$storeBrand": '
          '${root.path}/$locale/${field.name}.',
        );
      }
    }
  }
}

String _validateMetadataFile(String path, {required int? maxLength}) {
  final file = File(path);
  if (!file.existsSync()) {
    throw FormatException('Missing store metadata file: $path.');
  }
  final text = file.readAsStringSync().trim();
  if (text.isEmpty) {
    throw FormatException('Store metadata file is empty: $path.');
  }
  if (text.contains(_emDash)) {
    throw FormatException(
      'Store metadata file contains an em dash (U+2014); use a hyphen, comma '
      'or parentheses instead: $path.',
    );
  }
  if (maxLength != null && text.length > maxLength) {
    throw FormatException(
      'Store metadata file is ${text.length} characters; limit is '
      '$maxLength: $path.',
    );
  }
  return text;
}

void _validateOptionalMetadataFile(String path, {required int? maxLength}) {
  if (!File(path).existsSync()) return;
  _validateMetadataFile(path, maxLength: maxLength);
}

/// Sorted locale directory names under [root].
List<String> storeLocales(Directory root) {
  if (!root.existsSync()) return const [];
  return root
      .listSync()
      .whereType<Directory>()
      .map((dir) => dir.path.replaceAll(r'\', '/').split('/').last)
      .toList()
    ..sort();
}

Future<void> main(List<String> args) async {
  try {
    final root = Directory.current;
    final pubspec = File('${root.path}/pubspec.yaml').readAsStringSync();
    final version = parseVersionName(pubspec);
    final tag = _arg(args, '--tag');
    if (tag != null) {
      validateTag(tag, version);
      stdout.writeln('Tag $tag matches pubspec version $version.');
      if (!args.contains('--check')) return;
    }

    var notes = parseReleaseNotes(
      File('${root.path}/release_notes.json').readAsStringSync(),
    );
    if (!notes.any((note) => note.language == 'en-US')) {
      final changelogFile = File('${root.path}/CHANGELOG.md');
      if (changelogFile.existsSync()) {
        notes = withEnglishFallback(
          notes,
          changelog: changelogFile.readAsStringSync(),
          version: version,
        );
      }
    }
    final androidMetadata = Directory('${root.path}/$_androidMetadata');
    final iosMetadata = Directory('${root.path}/$_iosMetadata');
    final androidLocales = storeLocales(androidMetadata);
    final iosLocalesFound = storeLocales(iosMetadata);

    if (args.contains('--check')) {
      validateReleaseNotes(
        notes,
        version: version,
        androidFolders: androidLocales,
        iosFolders: iosLocalesFound,
      );
      validateIosMetadata(iosMetadata);
      validateAndroidMetadata(androidMetadata);
      stdout.writeln(
        'Store metadata OK: ${notes.length} locales for $version '
        '(${androidLocales.length} Play, ${iosLocalesFound.length} App Store).',
      );
      return;
    }

    validateReleaseNotes(
      notes,
      version: version,
      androidFolders: androidLocales,
      iosFolders: iosLocalesFound,
    );
    validateIosMetadata(iosMetadata, requireReleaseNotes: false);
    validateAndroidMetadata(androidMetadata);

    final versionCode = parseVersionCode(pubspec);
    final written = writeChangelogs(
      root: root,
      notes: notes,
      versionCode: versionCode,
    );
    stdout.writeln(
      'Wrote ${written.length} changelog files for versionCode $versionCode '
      '(${notes.length} locales).',
    );
  } on FormatException catch (error) {
    stderr.writeln('Store metadata check failed: ${error.message}');
    exitCode = 1;
  }
}

String? _arg(List<String> args, String name) {
  final index = args.indexOf(name);
  if (index < 0 || index == args.length - 1) return null;
  return args[index + 1];
}
