import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';

class SettingsService {
  factory SettingsService() => _instance;
  SettingsService._internal();
  static const String boxName = 'settings_db';
  static const String settingsKey = 'app_settings';

  static SettingsService _instance = SettingsService._internal();

  static void registerAdapters() {
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(SettingsAdapter());
    }
    if (!Hive.isAdapterRegistered(100)) {
      Hive.registerAdapter(ThemeModeAdapter());
    }
    if (!Hive.isAdapterRegistered(101)) {
      Hive.registerAdapter(LocaleAdapter());
    }
  }

  /// Opens the settings box, registering adapters first so a schema migration
  /// can reach it before [init] runs.
  static Future<Box<Settings>> openBox() {
    registerAdapters();
    return Hive.openBox<Settings>(boxName);
  }

  Box<Settings>? _box;
  Settings? _cached;
  Future<void>? _mutationQueue;
  final ValueNotifier<Settings> notifier = ValueNotifier<Settings>(Settings());

  Future<void> init() async {
    try {
      final box = await openBox();
      _box = box;

      if (box.isEmpty) {
        await box.put(settingsKey, Settings());
      }
      _cached = box.get(settingsKey) ?? Settings();
      notifier.value = _cached!;
    } on Object catch (e) {
      debugPrint('SettingsService init error: $e');
      rethrow;
    }
  }

  Settings get _settings => _cached ??= _box?.get(settingsKey) ?? Settings();

  AppAccent getAccent() {
    return AppAccent.fromName(_settings.accent);
  }

  Future<void> setAccent(AppAccent accent) async {
    await _mutateSettings(
      'setAccent',
      (settings) => settings.copyWith(accent: accent.name),
    );
  }

  Locale? getLocale() {
    return _settings.locale;
  }

  Future<void> setLocale(Locale? locale) async {
    await _mutateSettings(
      'setLocale',
      (settings) =>
          settings.copyWith(locale: locale, clearLocale: locale == null),
    );
  }

  bool getFabAnimation() {
    return _settings.fabAnimation;
  }

  Future<void> setFabAnimation(bool value) async {
    await _mutateSettings(
      'setFabAnimation',
      (settings) => settings.copyWith(fabAnimation: value),
    );
  }

  bool getOnboardingDismissed() {
    return _settings.onboardingDismissed;
  }

  bool getHapticsEnabled() {
    return _settings.hapticsEnabled;
  }

  Future<void> setHapticsEnabled(bool value) async {
    await _mutateSettings(
      'setHapticsEnabled',
      (settings) => settings.copyWith(hapticsEnabled: value),
    );
  }

  Future<void> setOnboardingDismissed(bool value) async {
    await _mutateSettings(
      'setOnboardingDismissed',
      (settings) => settings.copyWith(onboardingDismissed: value),
    );
  }

  /// The light/dark choice saved by a pre-3.0 build, or null to follow the
  /// system.
  ThemeMode? getLegacyTheme() {
    return _settings.legacyTheme;
  }

  Future<void> clearLegacyTheme() async {
    if (_settings.legacyTheme == null) return;
    await _mutateSettings(
      'clearLegacyTheme',
      (settings) => settings.copyWith(clearLegacyTheme: true),
    );
  }

  /// The list the home-screen widget mirrors, or null for Today.
  String? getWidgetListName() {
    return _settings.widgetListName;
  }

  Future<void> setWidgetListName(String? name) async {
    await _mutateSettings(
      'setWidgetListName',
      (settings) => settings.copyWith(
        widgetListName: name,
        clearWidgetListName: name == null,
      ),
    );
  }

  Future<void> _mutateSettings(
    String operationName,
    Settings Function(Settings settings) update,
  ) {
    final operation = (_mutationQueue ?? Future<void>.value()).then((_) async {
      try {
        final box = _box;
        if (box == null) {
          throw StateError('SettingsService is not initialized');
        }
        final newSettings = update(_settings);
        await box.put(settingsKey, newSettings);
        _cached = newSettings;
        notifier.value = newSettings;
      } on Object catch (error) {
        debugPrint('SettingsService $operationName error: $error');
        rethrow;
      }
    });

    _mutationQueue = operation.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    return operation;
  }

  @visibleForTesting
  static void setTestInstance(Box<Settings> box) {
    _instance = SettingsService._internal();
    _instance._box = box;
  }
}
