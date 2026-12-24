import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/settings_model.dart';

void main() {
  group('Settings', () {
    test('creates settings with default values', () {
      final settings = Settings();

      expect(settings.locale, isNull);
      expect(settings.accent, equals('green'));
      expect(settings.hapticsEnabled, isTrue);
    });

    test('settings can be created with custom values', () {
      final settings = Settings(
        locale: const Locale('fr'),
        accent: 'blue',
        hapticsEnabled: false,
      );

      expect(settings.locale, equals(const Locale('fr')));
      expect(settings.accent, equals('blue'));
      expect(settings.hapticsEnabled, isFalse);
    });
  });
}
