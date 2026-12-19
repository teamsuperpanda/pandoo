// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

// Writes the Play changelog and the App Store release note for the current
// build number from release_notes.json.
// Run from the repository root: dart run tool/generate_changelogs.dart
//
// Only locales that already have a store directory are written, so the script
// never invents a locale the stores do not publish. A language with no entry in
// release_notes.json falls back to the en-US text.
//
// Play has no es-MX locale (supply uses es-419 for Latin American Spanish), so
// es-MX publishes to es-419 instead of a locale Play would reject.

import 'dart:convert';
import 'dart:io';

/// release_notes.json language to Google Play metadata locale.
const Map<String, String> playLocales = {
  'en-US': 'en-US',
  'en-GB': 'en-GB',
  'es-ES': 'es-ES',
  'es-MX': 'es-419',
  'fr-FR': 'fr-FR',
  'de-DE': 'de-DE',
  'pt-BR': 'pt-BR',
  'pt-PT': 'pt-PT',
  'it': 'it-IT',
  'ja': 'ja-JP',
  'ko': 'ko-KR',
  'zh-Hans': 'zh-CN',
  'zh-Hant': 'zh-TW',
  'ru': 'ru-RU',
  'tr': 'tr-TR',
  'nl-NL': 'nl-NL',
  'sv': 'sv-SE',
  'pl': 'pl-PL',
  'ar-SA': 'ar',
  'hi': 'hi-IN',
  'id': 'id',
  'vi': 'vi',
};

/// release_notes.json language to App Store metadata locale.
const Map<String, String> iosLocales = {
  'en-US': 'en-US',
  'en-GB': 'en-GB',
  'es-ES': 'es-ES',
  'es-MX': 'es-MX',
  'fr-FR': 'fr-FR',
  'de-DE': 'de-DE',
  'pt-BR': 'pt-BR',
  'pt-PT': 'pt-PT',
  'it': 'it',
  'ja': 'ja',
  'ko': 'ko',
  'zh-Hans': 'zh-Hans',
  'zh-Hant': 'zh-Hant',
  'ru': 'ru',
  'tr': 'tr',
  'nl-NL': 'nl-NL',
  'sv': 'sv',
  'pl': 'pl',
  'ar-SA': 'ar-SA',
  'hi': 'hi',
  'id': 'id',
  'vi': 'vi',
};

const String _androidMetadata = 'android/fastlane/metadata/android';
const String _iosMetadata = 'ios/fastlane/metadata';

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
  for (final entry in decoded) {
    if (entry is! Map ||
        entry['language'] is! String ||
        entry['text'] is! String) {
      throw FormatException(
        'release_notes.json entry is not {language, text}: $entry',
      );
    }
    notes.add(
      ReleaseNote(
        language: entry['language'] as String,
        text: entry['text'] as String,
      ),
    );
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
    r'^version:\s*(\d+\.\d+\.\d+)\+\d+\s*$',
    multiLine: true,
  ).firstMatch(pubspec);
  if (match == null) {
    throw const FormatException('pubspec.yaml has no version: x.y.z+build');
  }
  return match.group(1)!;
}

/// Rejects anything that is not `vMAJOR.MINOR.PATCH` matching pubspec.
void validateTag(String tag, String versionName) {
  final match = RegExp(r'^v([0-9]+\.[0-9]+\.[0-9]+)$').firstMatch(tag);
  if (match == null) {
    throw FormatException(
      'Tag "$tag" is invalid. Use vMAJOR.MINOR.PATCH, for example '
      'v$versionName. The build number lives in pubspec.yaml.',
    );
  }
  if (match.group(1) != versionName) {
    throw FormatException(
      'Tag "$tag" does not match pubspec version $versionName. '
      'Bump pubspec.yaml or retag.',
    );
  }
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

void main(List<String> args) {
  final pubspec = File('pubspec.yaml').readAsStringSync();
  final versionCode = parseVersionCode(pubspec);
  final tagIndex = args.indexOf('--tag');
  if (tagIndex >= 0 && tagIndex + 1 < args.length) {
    final tag = args[tagIndex + 1];
    final versionName = parseVersionName(pubspec);
    validateTag(tag, versionName);
    stdout.writeln('Tag $tag matches pubspec version $versionName.');
    return;
  }
  final notes = parseReleaseNotes(
    File('release_notes.json').readAsStringSync(),
  );
  final written = writeChangelogs(
    root: Directory.current,
    notes: notes,
    versionCode: versionCode,
  );
  stdout.writeln(
    'Wrote ${written.length} changelog files for versionCode $versionCode',
  );
}
