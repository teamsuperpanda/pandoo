// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';

import '../../tool/tool_utils.dart';

void main() {
  group('argValue', () {
    test('returns the value after a flag', () {
      expect(argValue(['--tag', 'v3.0.0'], '--tag'), 'v3.0.0');
      expect(argValue(const [], '--tag'), isNull);
    });

    test('throws when a flag has no value', () {
      expect(() => argValue(['--tag'], '--tag'), throwsFormatException);
    });
  });

  group('parsePubspecVersionLine', () {
    test('reads the version name and build number', () {
      final version = parsePubspecVersionLine('version: 3.0.0+15\n');
      expect(version?.name, '3.0.0');
      expect(version?.build, 15);
      expect(parsePubspecVersionLine('version: 3.0.0'), isNull);
    });
  });
}
