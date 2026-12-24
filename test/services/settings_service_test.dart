import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/services/settings_service.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('SettingsService', () {
    late SettingsService settingsService;
    Directory? hiveDir;

    setUpAll(() async {
      hiveDir = await initializeHiveForTesting();
      if (!Hive.isAdapterRegistered(2)) {
        Hive.registerAdapter(SettingsAdapter());
      }
      if (Hive.isBoxOpen('settings_db')) {
        await Hive.box<Settings>('settings_db').close();
      }
    });

    setUp(() async {
      await Hive.deleteBoxFromDisk('settings_db');
      settingsService = SettingsService();
      await settingsService.init();
    });

    tearDownAll(() async {
      await Hive.close();
      hiveDir?.deleteSync(recursive: true);
    });

    test('initializes with default settings', () {
      expect(settingsService.getLocale(), isNull);
      expect(settingsService.getFabAnimation(), isTrue);
      expect(settingsService.getAccent(), AppAccent.green);
      expect(settingsService.getHapticsEnabled(), isTrue);
    });

    test('can set and get haptics', () async {
      await settingsService.setHapticsEnabled(false);
      expect(settingsService.getHapticsEnabled(), isFalse);

      await settingsService.setHapticsEnabled(true);
      expect(settingsService.getHapticsEnabled(), isTrue);
    });

    test('can set and get the accent', () async {
      await settingsService.setAccent(AppAccent.purple);
      expect(settingsService.getAccent(), AppAccent.purple);

      await settingsService.setAccent(AppAccent.blue);
      expect(settingsService.getAccent(), AppAccent.blue);
    });

    test('can set and get locale', () async {
      const locale = Locale('es', 'ES');
      await settingsService.setLocale(locale);
      expect(settingsService.getLocale(), equals(locale));

      await settingsService.setLocale(null);
      expect(settingsService.getLocale(), isNull);
    });

    test('persists settings across instances', () async {
      await settingsService.setLocale(const Locale('fr', 'FR'));

      // Create new instance (simulating app restart)
      final newService = SettingsService();
      await newService.init();

      expect(newService.getLocale(), equals(const Locale('fr', 'FR')));
    });

    test('persists FAB animation across a Hive restart', () async {
      await settingsService.setFabAnimation(false);
      await Hive.box<Settings>('settings_db').close();

      final restartedService = SettingsService();
      await restartedService.init();

      expect(restartedService.getFabAnimation(), isFalse);
    });

    test('persists haptics across a Hive restart', () async {
      await settingsService.setHapticsEnabled(false);
      await Hive.box<Settings>('settings_db').close();

      final restartedService = SettingsService();
      await restartedService.init();

      expect(restartedService.getHapticsEnabled(), isFalse);
    });

    test('concurrent setters preserve every setting', () async {
      await Future.wait([
        settingsService.setAccent(AppAccent.purple),
        settingsService.setLocale(const Locale('de', 'DE')),
        settingsService.setFabAnimation(false),
      ]);

      expect(settingsService.getAccent(), AppAccent.purple);
      expect(settingsService.getLocale(), const Locale('de', 'DE'));
      expect(settingsService.getFabAnimation(), isFalse);

      final stored = Hive.box<Settings>('settings_db').get('app_settings');
      expect(stored?.accent, AppAccent.purple.name);
      expect(stored?.locale, const Locale('de', 'DE'));
      expect(stored?.fabAnimation, isFalse);
    });

    test('a failed mutation does not poison the queue', () async {
      final box = _FailOnceSettingsBox(
        Settings(locale: const Locale('en', 'AU'), fabAnimation: false),
      );
      SettingsService.setTestInstance(box);
      settingsService = SettingsService();

      await expectLater(
        settingsService.setAccent(AppAccent.blue),
        throwsStateError,
      );
      await settingsService.setLocale(const Locale('fr', 'FR'));

      expect(box.stored.accent, 'green');
      expect(box.stored.locale, const Locale('fr', 'FR'));
      expect(box.stored.fabAnimation, isFalse);
      expect(settingsService.getAccent(), AppAccent.green);
      expect(settingsService.getLocale(), const Locale('fr', 'FR'));
    });

    test('locale, accent and FAB animation survive a restart', () async {
      await settingsService.setLocale(const Locale('pt', 'BR'));
      await settingsService.setFabAnimation(false);
      await settingsService.setAccent(AppAccent.orange);
      await Hive.box<Settings>('settings_db').close();

      final restarted = SettingsService();
      await restarted.init();

      expect(restarted.getLocale(), const Locale('pt', 'BR'));
      expect(restarted.getFabAnimation(), isFalse);
      expect(restarted.getAccent(), AppAccent.orange);
    });

    test('reads the legacy theme saved by an older build', () async {
      await Hive.box<Settings>(
        'settings_db',
      ).put('app_settings', Settings(legacyTheme: ThemeMode.dark));
      await Hive.box<Settings>('settings_db').close();

      final restarted = SettingsService();
      await restarted.init();

      expect(restarted.getLegacyTheme(), ThemeMode.dark);
    });

    test(
      'clearing the legacy theme keeps other settings across restart',
      () async {
        await Hive.box<Settings>('settings_db').put(
          'app_settings',
          Settings(
            locale: const Locale('es', 'ES'),
            accent: AppAccent.purple.name,
            legacyTheme: ThemeMode.dark,
          ),
        );
        await Hive.box<Settings>('settings_db').close();

        final service = SettingsService();
        await service.init();
        await service.clearLegacyTheme();

        expect(service.getLegacyTheme(), isNull);
        expect(service.getLocale(), const Locale('es', 'ES'));
        expect(service.getAccent(), AppAccent.purple);

        await Hive.box<Settings>('settings_db').close();
        final restarted = SettingsService();
        await restarted.init();

        expect(restarted.getLegacyTheme(), isNull);
        expect(restarted.getLocale(), const Locale('es', 'ES'));
        expect(restarted.getAccent(), AppAccent.purple);
      },
    );
  });
}

class _FailOnceSettingsBox extends Mock implements Box<Settings> {
  _FailOnceSettingsBox(this.stored);

  Settings stored;
  bool _failNextPut = true;

  @override
  Settings? get(dynamic key, {Settings? defaultValue}) => stored;

  @override
  Future<void> put(dynamic key, Settings value) async {
    if (_failNextPut) {
      _failNextPut = false;
      throw StateError('Simulated settings write failure');
    }
    stored = value;
  }
}
