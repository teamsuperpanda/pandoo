// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../tool/release_notes.dart';
import '../tool/release_notes.dart' as release_notes;

void main() {
  group('parseReleaseNotes', () {
    test('reads language and text pairs', () {
      final notes = parseReleaseNotes(
        '[{"language": "en-US", "text": "Hi"}, '
        '{"language": "ja", "text": "こんにちは"}]',
      );

      expect(notes, hasLength(2));
      expect(notes.first.language, 'en-US');
      expect(notes.last.text, 'こんにちは');
    });

    test('rejects a document that is not a list of notes', () {
      expect(
        () => parseReleaseNotes('{"language": "en-US", "text": "x"}'),
        throwsFormatException,
      );
      expect(
        () => parseReleaseNotes('[{"language": "en-US"}]'),
        throwsFormatException,
      );
      expect(
        () => parseReleaseNotes('[{"language": 1, "text": "x"}]'),
        throwsFormatException,
      );
      expect(() => parseReleaseNotes('not json'), throwsFormatException);
    });
  });

  group('parseVersionCode', () {
    test('reads the build number from the version line', () {
      expect(parseVersionCode('name: pandoo\nversion: 3.0.0+15\n'), 15);
      expect(parseVersionCode('version: 1.2.3+7'), 7);
    });

    test('fails when the version has no build number', () {
      expect(() => parseVersionCode('name: pandoo\n'), throwsFormatException);
      expect(() => parseVersionCode('version: 3.0.0'), throwsFormatException);
    });
  });

  group('parseVersionName', () {
    test('reads the version name from the version line', () {
      expect(parseVersionName('name: pandoo\nversion: 3.0.0+15\n'), '3.0.0');
      expect(parseVersionName('version: 1.2.3+7'), '1.2.3');
    });

    test('fails when the version has no build number', () {
      expect(() => parseVersionName('name: pandoo\n'), throwsFormatException);
      expect(() => parseVersionName('version: 3.0.0'), throwsFormatException);
    });
  });

  group('validateTag', () {
    test('accepts a matching vMAJOR.MINOR.PATCH tag', () {
      expect(() => validateTag('v3.0.0', '3.0.0'), returnsNormally);
    });

    test('rejects a tag without the v prefix or build-free name', () {
      expect(() => validateTag('3.0.0', '3.0.0'), throwsFormatException);
      expect(() => validateTag('v3.0.0+15', '3.0.0'), throwsFormatException);
    });

    test('rejects a tag that does not match the pubspec version', () {
      expect(() => validateTag('v3.0.1', '3.0.0'), throwsFormatException);
    });
  });

  group('release note validation', () {
    test('rejects empty, duplicate and over-limit notes', () {
      expect(
        () => parseReleaseNotes('[{"language": "en-US", "text": "  "}]'),
        throwsFormatException,
      );
      expect(
        () => parseReleaseNotes(
          '[{"language": "en-US", "text": "One"}, '
          '{"language": "en-US", "text": "Two"}]',
        ),
        throwsFormatException,
      );
      expect(
        () => parseReleaseNotes(
          '[{"language": "en-US", "text": "${'x' * 501}"}]',
        ),
        throwsFormatException,
      );
    });

    test('validates version, locale coverage and em dashes', () {
      final notes = [
        const ReleaseNote(language: 'en-US', text: 'New in 3.0.0'),
        const ReleaseNote(language: 'ar', text: 'جديد في 3.0.0'),
      ];
      expect(
        () => validateReleaseNotes(
          notes,
          version: '3.0.0',
          androidFolders: ['en-US', 'ar'],
          iosFolders: ['en-AU', 'ar-SA'],
        ),
        returnsNormally,
      );
      expect(
        () => validateReleaseNotes(notes, version: '3.1.0'),
        throwsFormatException,
      );
      expect(
        () => validateReleaseNotes(
          notes,
          version: '3.0.0',
          androidFolders: ['en-US', 'ar', 'ja-JP'],
        ),
        throwsFormatException,
      );
      expect(
        () => validateReleaseNotes(
          notes,
          version: '3.0.0',
          iosFolders: ['en-AU', 'id'],
        ),
        throwsFormatException,
      );
      expect(
        () => validateReleaseNotes(
          notes,
          version: '3.0.0',
          iosFolders: ['en-US', 'ar-SA'],
        ),
        throwsFormatException,
      );
      expect(
        () => validateReleaseNotes([
          const ReleaseNote(language: 'en-US', text: 'New in 3.0.0 \u2014'),
        ], version: '3.0.0'),
        throwsFormatException,
      );
      expect(
        () => validateReleaseNotes(const [], version: '3.0.0'),
        throwsFormatException,
      );
      expect(
        () => validateReleaseNotes([
          const ReleaseNote(language: 'xx', text: 'New in 3.0.0'),
        ], version: '3.0.0'),
        throwsFormatException,
      );
    });

    test('rejects notes that map to missing store folders', () {
      expect(
        () => validateReleaseNotes(
          [const ReleaseNote(language: 'en-US', text: 'New in 3.0.0')],
          version: '3.0.0',
          androidFolders: ['ar'],
          iosFolders: ['en-AU'],
        ),
        throwsFormatException,
      );
      expect(
        () => validateReleaseNotes(
          [const ReleaseNote(language: 'en-US', text: 'New in 3.0.0')],
          version: '3.0.0',
          androidFolders: ['en-US'],
          iosFolders: ['ar-SA'],
        ),
        throwsFormatException,
      );
      expect(
        () => validateReleaseNotes(
          [const ReleaseNote(language: 'en-US', text: 'New in 3.0.0')],
          version: '3.0.0',
          androidFolders: ['en-US'],
          iosFolders: ['en-US'],
        ),
        throwsFormatException,
      );
    });
  });

  group('store metadata validation', () {
    late Directory temp;

    setUp(() {
      temp = Directory.systemTemp.createTempSync('pandoo_metadata_test_');
    });

    tearDown(() {
      if (temp.existsSync()) {
        temp.deleteSync(recursive: true);
      }
    });

    void writeIosLocale(String locale, {String? omitFile}) {
      final dir = Directory('${temp.path}/ios/$locale')
        ..createSync(recursive: true);
      final files = {
        'name.txt': 'Pandoo',
        'subtitle.txt': 'Private offline todo list',
        'description.txt': 'A private local-first todo list.',
        'keywords.txt': 'todo,list,tasks',
        'support_url.txt': 'https://www.teamsuperpanda.com',
        'privacy_url.txt': 'https://teamsuperpanda.com/policy/pandoo/',
        'release_notes.txt': "What's new in Pandoo 3.0.0",
      };
      for (final entry in files.entries) {
        if (omitFile == entry.key) continue;
        File('${dir.path}/${entry.key}').writeAsStringSync(entry.value);
      }
    }

    test('accepts complete iOS metadata and optional fields', () {
      writeIosLocale('en-AU');
      writeIosLocale('es-MX');
      File(
        '${temp.path}/ios/en-AU/promotional_text.txt',
      ).writeAsStringSync('Local-first todo lists.');
      expect(
        () => validateIosMetadata(Directory('${temp.path}/ios')),
        returnsNormally,
      );
      expect(
        () => validateIosMetadata(
          Directory('${temp.path}/ios'),
          requireReleaseNotes: false,
        ),
        returnsNormally,
      );
    });

    test('rejects missing iOS metadata files', () {
      writeIosLocale('en-AU', omitFile: 'keywords.txt');
      expect(
        () => validateIosMetadata(Directory('${temp.path}/ios')),
        throwsFormatException,
      );
    });

    test('rejects missing iOS release notes unless generating', () {
      writeIosLocale('en-AU', omitFile: 'release_notes.txt');
      final root = Directory('${temp.path}/ios');
      expect(() => validateIosMetadata(root), throwsFormatException);
      expect(
        () => validateIosMetadata(root, requireReleaseNotes: false),
        returnsNormally,
      );
    });

    test('rejects over-limit iOS fields', () {
      writeIosLocale('en-AU');
      final root = Directory('${temp.path}/ios');
      File('${root.path}/en-AU/name.txt').writeAsStringSync('x' * 31);
      expect(() => validateIosMetadata(root), throwsFormatException);

      File('${root.path}/en-AU/name.txt').writeAsStringSync('Pandoo');
      File('${root.path}/en-AU/keywords.txt').writeAsStringSync('x' * 101);
      expect(() => validateIosMetadata(root), throwsFormatException);

      File('${root.path}/en-AU/keywords.txt').writeAsStringSync('todo');
      File(
        '${root.path}/en-AU/promotional_text.txt',
      ).writeAsStringSync('x' * 171);
      expect(() => validateIosMetadata(root), throwsFormatException);
    });

    test('rejects non-brand iOS names and em dashes', () {
      writeIosLocale('en-AU');
      final root = Directory('${temp.path}/ios');
      File('${root.path}/en-AU/name.txt').writeAsStringSync('Todo');
      expect(() => validateIosMetadata(root), throwsFormatException);

      File('${root.path}/en-AU/name.txt').writeAsStringSync('Pandoo');
      File(
        '${root.path}/en-AU/description.txt',
      ).writeAsStringSync('Local-first \u2014 private.');
      expect(() => validateIosMetadata(root), throwsFormatException);
    });

    void writePlayLocale(String locale) {
      final dir = Directory('${temp.path}/android/$locale')
        ..createSync(recursive: true);
      File('${dir.path}/title.txt').writeAsStringSync('Pandoo');
      File(
        '${dir.path}/short_description.txt',
      ).writeAsStringSync('Private offline todo lists');
      File(
        '${dir.path}/full_description.txt',
      ).writeAsStringSync('A private local-first todo list.');
    }

    test('accepts complete Play metadata', () {
      writePlayLocale('en-US');
      writePlayLocale('es-419');
      expect(
        () => validateAndroidMetadata(Directory('${temp.path}/android')),
        returnsNormally,
      );
    });

    test('rejects missing, over-limit, non-brand and em-dash Play fields', () {
      writePlayLocale('en-US');
      final root = Directory('${temp.path}/android');
      final dir = '${root.path}/en-US';
      final full = File('$dir/full_description.txt');
      full.deleteSync();
      expect(() => validateAndroidMetadata(root), throwsFormatException);

      full.writeAsStringSync('x' * 4001);
      expect(() => validateAndroidMetadata(root), throwsFormatException);

      full.writeAsStringSync('A private local-first todo list.');
      File('$dir/short_description.txt').writeAsStringSync('x' * 81);
      expect(() => validateAndroidMetadata(root), throwsFormatException);

      File('$dir/short_description.txt').writeAsStringSync('Todo list');
      File('$dir/title.txt').writeAsStringSync('Pandoo Todo');
      expect(() => validateAndroidMetadata(root), throwsFormatException);

      File('$dir/title.txt').writeAsStringSync('Pandoo');
      File(
        '$dir/full_description.txt',
      ).writeAsStringSync('A list \u2014 private.');
      expect(() => validateAndroidMetadata(root), throwsFormatException);
    });
  });

  group('locale mappings', () {
    test('keys Play locales by Play locale codes', () {
      expect(playLocales, hasLength(32));
      for (final entry in playLocales.entries) {
        expect(entry.value, entry.key);
      }
    });

    test('maps Play codes to App Store locale shortcodes', () {
      expect(iosLocales, hasLength(32));
      expect(iosLocales['en-US'], 'en-AU');
      expect(iosLocales['ar'], 'ar-SA');
      expect(iosLocales['cs-CZ'], 'cs');
      expect(iosLocales['da-DK'], 'da');
      expect(iosLocales['es-419'], 'es-MX');
      expect(iosLocales['fi-FI'], 'fi');
      expect(iosLocales['hi-IN'], 'hi');
      expect(iosLocales['hu-HU'], 'hu');
      expect(iosLocales['it-IT'], 'it');
      expect(iosLocales['iw-IL'], 'he');
      expect(iosLocales['ja-JP'], 'ja');
      expect(iosLocales['ko-KR'], 'ko');
      expect(iosLocales['no-NO'], 'no');
      expect(iosLocales['pl-PL'], 'pl');
      expect(iosLocales['ru-RU'], 'ru');
      expect(iosLocales['sk'], 'sk');
      expect(iosLocales['sv-SE'], 'sv');
      expect(iosLocales['th'], 'th');
      expect(iosLocales['tr-TR'], 'tr');
      expect(iosLocales['uk'], 'uk');
      expect(iosLocales['zh-CN'], 'zh-Hans');
      expect(iosLocales['zh-TW'], 'zh-Hant');
      expect(iosLocales.keys.toSet(), playLocales.keys.toSet());
    });

    test('keeps matching codes unchanged for both stores', () {
      for (final locale in [
        'en-GB',
        'de-DE',
        'es-ES',
        'id',
        'fr-FR',
        'nl-NL',
        'pt-BR',
        'pt-PT',
        'ro',
        'sk',
        'th',
        'uk',
        'vi',
      ]) {
        expect(iosLocales[locale], locale);
      }
    });

    test('never maps two languages onto one store locale', () {
      expect(playLocales.values.toSet(), hasLength(playLocales.length));
      expect(iosLocales.values.toSet(), hasLength(iosLocales.length));
    });

    test('matches the committed release notes and store directories', () {
      final notes = parseReleaseNotes(
        File('release_notes.json').readAsStringSync(),
      );
      final languages = notes.map((note) => note.language);

      expect(notes, hasLength(32));
      expect(languages, everyElement(isIn(playLocales.keys)));
      expect(languages, everyElement(isIn(iosLocales.keys)));
      for (final locale in playLocales.values) {
        expect(
          Directory('android/fastlane/metadata/android/$locale').existsSync(),
          isTrue,
          reason: 'Play locale $locale has no metadata directory',
        );
      }
      for (final locale in iosLocales.values) {
        expect(
          Directory('ios/fastlane/metadata/$locale').existsSync(),
          isTrue,
          reason: 'App Store locale $locale has no metadata directory',
        );
      }
    });
  });

  group('renderChangelog', () {
    test('keeps the note text verbatim and ends with one newline', () {
      const note = ReleaseNote(
        language: 'en-US',
        text: 'Pandoo is open source.\n\n• Pin a list.',
      );

      expect(
        renderChangelog(note),
        'Pandoo is open source.\n\n• Pin a list.\n',
      );
    });
  });

  group('changelog fallback', () {
    const changelog = '''
# Changelog

## [3.0.0](https://example.com/compare/v2.5.0...v3.0.0) (2026-12-21)

### Features

* add reminders ([#87](https://example.com/87))
* keep offline data safe

## [2.5.0](https://example.com/compare/v2.4.0...v2.5.0) (2026-11-01)

* old release
''';

    test('builds plain store copy from the newest changelog entry', () {
      final entry = latestChangelogEntry(changelog);
      expect(entry, startsWith('Features:'));
      expect(entry, contains('• add reminders (#87)'));
      expect(entry, contains('• keep offline data safe'));
      expect(entry, isNot(contains('old release')));
      expect(entry, isNot(contains('https://example.com')));
    });

    test('returns an empty string when there is no changelog section', () {
      expect(latestChangelogEntry('# Changelog\n\nNo releases yet.'), '');
    });

    test('truncates generated store copy to the Play limit', () {
      final long = List.filled(60, '• a release note line').join('\n');
      final note = truncateStoreNote(long);
      expect(note.length, lessThanOrEqualTo(500));
      expect(note.endsWith('…'), isTrue);
      expect(truncateStoreNote('short note'), 'short note');
    });

    test('derives en-US from the changelog when it is missing', () {
      final notes = withEnglishChangelog(
        const [ReleaseNote(language: 'ar', text: 'جديد في Pandoo 3.0.0')],
        changelog: changelog,
        version: '3.0.0',
      );
      expect(notes, hasLength(2));
      final english = notes.singleWhere((note) => note.language == 'en-US');
      expect(english.text, startsWith("What's new in 3.0.0:\nFeatures:"));
      expect(english.text.length, lessThanOrEqualTo(500));
      expect(
        () => validateReleaseNotes(
          notes,
          version: '3.0.0',
          androidFolders: ['ar', 'en-US'],
          iosFolders: ['ar-SA', 'en-AU'],
        ),
        returnsNormally,
      );
    });

    test('prefers the changelog over an explicit en-US note', () {
      final notes = withEnglishChangelog(
        const [
          ReleaseNote(language: 'en-US', text: 'Custom 3.0.0 note'),
          ReleaseNote(language: 'ar', text: 'جديد في Pandoo 3.0.0'),
        ],
        changelog: changelog,
        version: '3.0.0',
      );
      expect(notes, hasLength(2));
      final english = notes.singleWhere((note) => note.language == 'en-US');
      expect(english.text, startsWith("What's new in 3.0.0:\nFeatures:"));
      expect(english.text, isNot(contains('Custom 3.0.0 note')));
      expect(
        notes.singleWhere((note) => note.language == 'ar').text,
        'جديد في Pandoo 3.0.0',
      );
    });

    test('keeps an explicit en-US note when the changelog has no entry', () {
      final notes = withEnglishChangelog(
        const [ReleaseNote(language: 'en-US', text: 'Custom 3.0.0 note')],
        changelog: '# Changelog\n',
        version: '3.0.0',
      );
      expect(notes, hasLength(1));
      expect(notes.single.text, 'Custom 3.0.0 note');
    });

    test('adds nothing when the changelog has no entry to derive', () {
      final notes = withEnglishChangelog(
        const [ReleaseNote(language: 'ar', text: 'جديد في Pandoo 3.0.0')],
        changelog: '# Changelog\n',
        version: '3.0.0',
      );
      expect(notes, hasLength(1));
      expect(notes.single.language, 'ar');
    });
  });

  group('release_notes tool', () {
    late Directory root;
    late Directory original;

    setUp(() {
      original = Directory.current;
      root = Directory.systemTemp.createTempSync('pandoo_release_notes_tool_');
      Directory.current = root;
    });

    tearDown(() {
      Directory.current = original;
      if (root.existsSync()) {
        root.deleteSync(recursive: true);
      }
      exitCode = 0;
    });

    void writeStoreFixture({
      required String releaseNotesJson,
      String? changelog,
    }) {
      File('${root.path}/pubspec.yaml')
        ..createSync(recursive: true)
        ..writeAsStringSync('name: pandoo\nversion: 3.0.0+14\n');
      File(
        '${root.path}/release_notes.json',
      ).writeAsStringSync(releaseNotesJson);
      if (changelog != null) {
        File('${root.path}/CHANGELOG.md').writeAsStringSync(changelog);
      }
      final android = Directory(
        '${root.path}/android/fastlane/metadata/android/en-US',
      )..createSync(recursive: true);
      File('${android.path}/title.txt').writeAsStringSync('Pandoo');
      File(
        '${android.path}/short_description.txt',
      ).writeAsStringSync('Private offline todo lists');
      File(
        '${android.path}/full_description.txt',
      ).writeAsStringSync('A private local-first todo list.');
      final ios = Directory('${root.path}/ios/fastlane/metadata/en-AU')
        ..createSync(recursive: true);
      final iosFiles = {
        'name.txt': 'Pandoo',
        'subtitle.txt': 'Private offline todo list',
        'description.txt': 'A private local-first todo list.',
        'keywords.txt': 'todo,list,tasks',
        'support_url.txt': 'https://www.teamsuperpanda.com',
        'privacy_url.txt': 'https://teamsuperpanda.com/policy/pandoo/',
      };
      for (final entry in iosFiles.entries) {
        File('${ios.path}/${entry.key}').writeAsStringSync(entry.value);
      }
    }

    String playChangelog() => File(
      '${root.path}/android/fastlane/metadata/android/en-US/changelogs/14.txt',
    ).readAsStringSync();

    String iosReleaseNotes() => File(
      '${root.path}/ios/fastlane/metadata/en-AU/release_notes.txt',
    ).readAsStringSync();

    const staticNotes = '[{"language": "en-US", "text": "Static 3.0.0 note"}]';

    test('writes changelog copy over an explicit en-US note', () async {
      writeStoreFixture(
        releaseNotesJson: staticNotes,
        changelog: '# Changelog\n\n## [3.0.0]\n\n* add reminders\n',
      );
      await release_notes.main(const []);
      expect(exitCode, 0);
      expect(playChangelog(), contains('• add reminders'));
      expect(playChangelog(), isNot(contains('Static 3.0.0 note')));
      expect(iosReleaseNotes(), playChangelog());
    });

    test('truncates the generated Play changelog to 500 characters', () async {
      final longEntry = List.filled(60, '* a release note line').join('\n');
      writeStoreFixture(
        releaseNotesJson: staticNotes,
        changelog: '# Changelog\n\n## [3.0.0]\n\n$longEntry\n',
      );
      await release_notes.main(const []);
      expect(exitCode, 0);
      final play = playChangelog().trim();
      expect(play.length, lessThanOrEqualTo(500));
      expect(play.endsWith('…'), isTrue);
    });

    test('falls back to release_notes.json without CHANGELOG.md', () async {
      writeStoreFixture(releaseNotesJson: staticNotes);
      await release_notes.main(const []);
      expect(exitCode, 0);
      expect(playChangelog(), 'Static 3.0.0 note\n');
      expect(iosReleaseNotes(), 'Static 3.0.0 note\n');
    });

    test('falls back to release_notes.json for an empty changelog', () async {
      writeStoreFixture(
        releaseNotesJson: staticNotes,
        changelog: '# Changelog\n\nNo releases yet.\n',
      );
      await release_notes.main(const []);
      expect(exitCode, 0);
      expect(playChangelog(), 'Static 3.0.0 note\n');
    });

    test('validates --tag without reading CHANGELOG.md', () async {
      File('${root.path}/pubspec.yaml')
        ..createSync(recursive: true)
        ..writeAsStringSync('name: pandoo\nversion: 3.0.0+14\n');
      await release_notes.main(const ['--tag', 'v3.0.0']);
      expect(exitCode, 0);
    });
  });

  group('writeChangelogs', () {
    late Directory root;

    setUp(() {
      root = Directory.systemTemp.createTempSync('pandoo_changelogs_');
      for (final path in [
        'android/fastlane/metadata/android/en-US',
        'android/fastlane/metadata/android/es-419',
        'ios/fastlane/metadata/en-AU',
        'ios/fastlane/metadata/es-MX',
      ]) {
        Directory('${root.path}/$path').createSync(recursive: true);
      }
    });

    tearDown(() {
      if (root.existsSync()) {
        root.deleteSync(recursive: true);
      }
    });

    test('writes one file per existing locale only', () {
      final written = writeChangelogs(
        root: root,
        notes: const [
          ReleaseNote(language: 'en-US', text: 'English'),
          ReleaseNote(language: 'es-419', text: 'Español'),
        ],
        versionCode: 15,
      );

      expect(
        written,
        unorderedEquals([
          'android/fastlane/metadata/android/en-US/changelogs/15.txt',
          'android/fastlane/metadata/android/es-419/changelogs/15.txt',
          'ios/fastlane/metadata/en-AU/release_notes.txt',
          'ios/fastlane/metadata/es-MX/release_notes.txt',
        ]),
      );
      expect(
        File(
          '${root.path}/android/fastlane/metadata/android/ja-JP/changelogs/15.txt',
        ).existsSync(),
        isFalse,
      );
      expect(
        File(
          '${root.path}/android/fastlane/metadata/android/es-419/changelogs/15.txt',
        ).readAsStringSync(),
        'Español\n',
      );
      expect(
        File(
          '${root.path}/ios/fastlane/metadata/en-AU/release_notes.txt',
        ).readAsStringSync(),
        'English\n',
      );
      expect(
        File(
          '${root.path}/ios/fastlane/metadata/es-MX/release_notes.txt',
        ).readAsStringSync(),
        'Español\n',
      );
    });

    test('falls back to the en-US text for a missing language', () {
      writeChangelogs(
        root: root,
        notes: const [ReleaseNote(language: 'en-US', text: 'English')],
        versionCode: 7,
      );

      final playFile = File(
        '${root.path}/android/fastlane/metadata/android/es-419/changelogs/7.txt',
      );
      expect(playFile.readAsStringSync(), 'English\n');
      final iosFile = File(
        '${root.path}/ios/fastlane/metadata/es-MX/release_notes.txt',
      );
      expect(iosFile.readAsStringSync(), 'English\n');
    });

    test('throws when there is no en-US note to fall back on', () {
      expect(
        () => writeChangelogs(
          root: root,
          notes: const [ReleaseNote(language: 'ja-JP', text: 'こんにちは')],
          versionCode: 15,
        ),
        throwsFormatException,
      );
    });
  });
}
