import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';

part 'settings_model.g.dart';

@HiveType(typeId: 2)
class Settings {
  Settings({
    this.locale,
    this.legacyTheme,
    this.fabAnimation = true,
    this.onboardingDismissed = false,
    this.accent = 'green',
    this.widgetListName,
    this.hapticsEnabled = true,
  });
  @HiveField(0)
  final Locale? locale;

  /// Pre-3.0 persisted light/dark choice, honored until the user changes the
  /// theme; null follows the system.
  @HiveField(1)
  final ThemeMode? legacyTheme;

  @HiveField(2)
  final bool fabAnimation;

  @HiveField(3)
  final bool onboardingDismissed;

  /// Name of the chosen accent; resolved by AppAccent.fromName.
  @HiveField(4)
  final String accent;

  /// The list the home-screen widget mirrors, or null to show Today. A record
  /// written before widgets existed (no field 5) decodes as null.
  @HiveField(5)
  final String? widgetListName;

  @HiveField(6)
  final bool hapticsEnabled;

  Settings copyWith({
    Locale? locale,
    bool clearLocale = false,
    ThemeMode? legacyTheme,
    bool clearLegacyTheme = false,
    bool? fabAnimation,
    bool? onboardingDismissed,
    String? accent,
    String? widgetListName,
    bool clearWidgetListName = false,
    bool? hapticsEnabled,
  }) {
    return Settings(
      locale: clearLocale ? null : locale ?? this.locale,
      legacyTheme: clearLegacyTheme ? null : legacyTheme ?? this.legacyTheme,
      fabAnimation: fabAnimation ?? this.fabAnimation,
      onboardingDismissed: onboardingDismissed ?? this.onboardingDismissed,
      accent: accent ?? this.accent,
      widgetListName: clearWidgetListName
          ? null
          : widgetListName ?? this.widgetListName,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
    );
  }
}
