// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/generate_changelogs.dart';

void main() {
  group('parseReleaseNotes', () {
    test('reads every language in the committed release_notes.json', () {
      final notes = parseReleaseNotes(
        File('release_notes.json').readAsStringSync(),
      );

      expect(notes, hasLength(22));
      expect(
        notes.map((note) => note.language),
        containsAll(<String>['en-US', 'es-MX', 'zh-Hant']),
      );
      for (final note in notes) {
        expect(note.text.trim(), isNotEmpty, reason: note.language);
      }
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

    test('matches the committed pubspec', () {
      expect(parseVersionCode(File('pubspec.yaml').readAsStringSync()), 15);
    });
  });

  group('locale mappings', () {
    test('covers every language in release_notes.json on both stores', () {
      final languages = parseReleaseNotes(
        File('release_notes.json').readAsStringSync(),
      ).map((note) => note.language);

      expect(languages, everyElement(isIn(playLocales.keys)));
      expect(languages, everyElement(isIn(iosLocales.keys)));
      expect(playLocales, hasLength(22));
      expect(iosLocales, hasLength(22));
    });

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

    test('targets the version code and the store layout', () {
      expect(
        playChangelogPath(language: 'en-US', versionCode: 15),
        'android/fastlane/metadata/android/en-US/changelogs/15.txt',
      );
      expect(
        playChangelogPath(language: 'ja', versionCode: 42),
        'android/fastlane/metadata/android/ja-JP/changelogs/42.txt',
      );
      expect(
        iosReleaseNotesPath('zh-Hans'),
        'ios/fastlane/metadata/zh-Hans/release_notes.txt',
      );
    });

    test('rejects an unmapped language instead of skipping it', () {
      expect(
        () => playChangelogPath(language: 'xx', versionCode: 15),
        throwsArgumentError,
      );
      expect(() => iosReleaseNotesPath('xx'), throwsArgumentError);
    });
  });

  group('renderChangelog', () {
    test('keeps the note text verbatim and ends with a newline', () {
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
    });

    tearDown(() {
      if (root.existsSync()) {
        root.deleteSync(recursive: true);
      }
    });

    test('writes one Play changelog and one App Store note per language', () {
      final notes = parseReleaseNotes(
        File('release_notes.json').readAsStringSync(),
      );

      final written = writeChangelogs(
        root: root,
        notes: notes,
        versionCode: 15,
      );

      expect(written, hasLength(44));
      for (final note in notes) {
        final playPath = playChangelogPath(
          language: note.language,
          versionCode: 15,
        );
        final playFile = File('${root.path}/$playPath');
        expect(playFile.existsSync(), isTrue, reason: note.language);
        expect(playFile.readAsStringSync(), '${note.text}\n');

        final iosFile = File(
          '${root.path}/${iosReleaseNotesPath(note.language)}',
        );
        expect(iosFile.existsSync(), isTrue, reason: note.language);
        expect(iosFile.readAsStringSync(), '${note.text}\n');
      }
    });

    test('creates a locale directory that does not exist yet', () {
      final written = writeChangelogs(
        root: root,
        notes: const [ReleaseNote(language: 'ar-SA', text: 'مرحبا')],
        versionCode: 7,
      );

      expect(written, hasLength(2));
      expect(
        File(
          '${root.path}/android/fastlane/metadata/android/ar/changelogs/7.txt',
        ).readAsStringSync(),
        'مرحبا\n',
      );
    });
  });
}
