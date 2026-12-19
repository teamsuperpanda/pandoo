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
