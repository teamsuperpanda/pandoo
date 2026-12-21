// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/changelog_entry.dart';
import 'package:pandoo/services/changelog_data.dart';

import '../../tool/build_changelog.dart';

void main() {
  group('parseChangelog', () {
    test('reads versions, groups and clean bullet items', () {
      const markdown = '''
# Changelog

## [3.0.0](https://example.com/compare/v2.5.0...v3.0.0) (2026-12-21)

### Features

* add reminders ([#87](https://example.com/87))
* keep offline data safe (abc1234)

### Bug Fixes

* stop a crash on launch

## 2.5.0

* old release
''';
      final entries = parseChangelog(markdown);
      expect(entries, hasLength(2));
      expect(entries.first.version, '3.0.0');
      expect(entries.first.groups.map((group) => group.title), [
        'Features',
        'Bug fixes',
      ]);
      expect(entries.first.groups.first.items, [
        'add reminders',
        'keep offline data safe',
      ]);
      expect(entries.last.version, '2.5.0');
      expect(entries.last.groups.single.title, 'Changes');
    });

    test('returns no entry for a version without content', () {
      expect(parseChangelog('## 3.0.0\n\n## 2.5.0\n\n* item'), hasLength(1));
    });

    test('cleans links and issue references', () {
      expect(
        cleanItem('add [Widgets](https://example.com) (#12)'),
        'add Widgets',
      );
      expect(cleanItem('plain text'), 'plain text');
    });
  });

  group('pubspec version', () {
    test('reads the version name and requires a build number', () {
      expect(parsePubspecVersion('name: pandoo\nversion: 3.0.0+14\n'), '3.0.0');
      expect(parsePubspecVersion('version: 3.0.0'), isNull);
    });
  });

  group('renderChangelogData', () {
    test('escapes strings and writes a typed list', () {
      final generated = renderChangelogData(const [
        ChangelogEntry(
          version: '3.0.0',
          groups: [
            ChangelogGroup(title: 'Lists', items: [r"it's a $test"]),
          ],
        ),
      ]);
      expect(
        generated,
        contains("import 'package:pandoo/models/changelog_entry.dart';"),
      );
      expect(generated, contains("version: '3.0.0',"));
      expect(generated, contains(r"'it\'s a \$test',"));
    });

    test('generated data matches the bundled changelog', () {
      expect(changelogEntries, isNotEmpty);
      expect(changelogEntries.first.version, '3.0.0');
      expect(changelogEntries.first.groups, isNotEmpty);
    });
  });
}
