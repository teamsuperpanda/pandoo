import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';

part 'settings_model.g.dart';

@HiveType(typeId: 2)
class Settings {
  Settings({
    this.locale,
    this.theme = ThemeMode.system,
    this.fabAnimation = true,
    this.onboardingDismissed = false,
  });
  @HiveField(0)
  final Locale? locale;

  @HiveField(1)
  final ThemeMode theme;

  @HiveField(2)
  final bool fabAnimation;

  @HiveField(3)
  final bool onboardingDismissed;

  Settings copyWith({
    Locale? locale,
    bool clearLocale = false,
    ThemeMode? theme,
    bool? fabAnimation,
    bool? onboardingDismissed,
  }) {
    return Settings(
      locale: clearLocale ? null : locale ?? this.locale,
      theme: theme ?? this.theme,
      fabAnimation: fabAnimation ?? this.fabAnimation,
      onboardingDismissed: onboardingDismissed ?? this.onboardingDismissed,
    );
  }
}
