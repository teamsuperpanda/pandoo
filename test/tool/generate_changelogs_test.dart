// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/generate_changelogs.dart';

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
    test('rejects empty, duplicate, over-limit and em-dash notes', () {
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
        const ReleaseNote(language: 'ar-SA', text: 'جديد في 3.0.0'),
      ];
      expect(
        () => validateReleaseNotes(
          notes,
          version: '3.0.0',
          androidFolders: ['en-US', 'ar'],
          iosFolders: ['en-US', 'ar-SA'],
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
          iosFolders: ['en-US', 'id'],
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
          iosFolders: ['en-US'],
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

    void writeIosLocale(String locale, {String? skip}) {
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
        if (skip == entry.key) continue;
        File('${dir.path}/${entry.key}').writeAsStringSync(entry.value);
      }
    }

    test('accepts complete iOS metadata and optional fields', () {
      writeIosLocale('en-US');
      writeIosLocale('es-MX');
      File(
        '${temp.path}/ios/en-US/promotional_text.txt',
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
      writeIosLocale('en-US', skip: 'keywords.txt');
      expect(
        () => validateIosMetadata(Directory('${temp.path}/ios')),
        throwsFormatException,
      );
    });

    test('rejects missing iOS release notes unless generating', () {
      writeIosLocale('en-US', skip: 'release_notes.txt');
      final root = Directory('${temp.path}/ios');
      expect(() => validateIosMetadata(root), throwsFormatException);
      expect(
        () => validateIosMetadata(root, requireReleaseNotes: false),
        returnsNormally,
      );
    });

    test('rejects over-limit iOS fields', () {
      writeIosLocale('en-US');
      final root = Directory('${temp.path}/ios');
      File('${root.path}/en-US/name.txt').writeAsStringSync('x' * 31);
      expect(() => validateIosMetadata(root), throwsFormatException);

      File('${root.path}/en-US/name.txt').writeAsStringSync('Pandoo');
      File('${root.path}/en-US/keywords.txt').writeAsStringSync('x' * 101);
      expect(() => validateIosMetadata(root), throwsFormatException);

      File('${root.path}/en-US/keywords.txt').writeAsStringSync('todo');
      File(
        '${root.path}/en-US/promotional_text.txt',
      ).writeAsStringSync('x' * 171);
      expect(() => validateIosMetadata(root), throwsFormatException);
    });

    test('rejects non-brand iOS names and em dashes', () {
      writeIosLocale('en-US');
      final root = Directory('${temp.path}/ios');
      File('${root.path}/en-US/name.txt').writeAsStringSync('Todo');
      expect(() => validateIosMetadata(root), throwsFormatException);

      File('${root.path}/en-US/name.txt').writeAsStringSync('Pandoo');
      File(
        '${root.path}/en-US/description.txt',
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
    test('maps the codes whose store directory differs from the note', () {
      expect(playLocales['it'], 'it-IT');
      expect(playLocales['ja'], 'ja-JP');
      expect(playLocales['ko'], 'ko-KR');
      expect(playLocales['hi'], 'hi-IN');
      expect(playLocales['ru'], 'ru-RU');
      expect(playLocales['sv'], 'sv-SE');
      expect(playLocales['tr'], 'tr-TR');
      expect(playLocales['pl'], 'pl-PL');
      expect(playLocales['zh-Hans'], 'zh-CN');
      expect(playLocales['zh-Hant'], 'zh-TW');
      expect(playLocales['ar-SA'], 'ar');
      expect(playLocales['es-MX'], 'es-419');
      expect(iosLocales['es-MX'], 'es-MX');
    });

    test('never maps two languages onto one store locale', () {
      expect(playLocales.values.toSet(), hasLength(playLocales.length));
      expect(iosLocales.values.toSet(), hasLength(iosLocales.length));
    });

    test('matches the committed release notes and store directories', () {
      final languages = parseReleaseNotes(
        File('release_notes.json').readAsStringSync(),
      ).map((note) => note.language);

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

  group('writeChangelogs', () {
    late Directory root;

    setUp(() {
      root = Directory.systemTemp.createTempSync('pandoo_changelogs_');
      for (final path in [
        'android/fastlane/metadata/android/en-US',
        'android/fastlane/metadata/android/es-419',
        'ios/fastlane/metadata/en-US',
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
          ReleaseNote(language: 'es-MX', text: 'Español'),
        ],
        versionCode: 15,
      );

      expect(
        written,
        unorderedEquals([
          'android/fastlane/metadata/android/en-US/changelogs/15.txt',
          'android/fastlane/metadata/android/es-419/changelogs/15.txt',
          'ios/fastlane/metadata/en-US/release_notes.txt',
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

      final file = File(
        '${root.path}/android/fastlane/metadata/android/es-419/changelogs/7.txt',
      );
      expect(file.readAsStringSync(), 'English\n');
    });

    test('throws when there is no en-US note to fall back on', () {
      expect(
        () => writeChangelogs(
          root: root,
          notes: const [ReleaseNote(language: 'ja', text: 'こんにちは')],
          versionCode: 15,
        ),
        throwsFormatException,
      );
    });
  });
}
