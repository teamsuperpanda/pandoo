// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:pandoo/core/action_icons.dart';

/// Owns the effective light/dark mode: the session override, the saved pre-3.0
/// light/dark choice adopted at launch, or the system brightness.
///
/// The saved choice holds across launches until the user taps the theme
/// control, which sets a session override and clears the saved value; from the
/// next launch the app follows the system again.
class ThemeController extends ChangeNotifier with WidgetsBindingObserver {
  factory ThemeController() => _instance;

  ThemeController._() {
    _lastEffective = effectiveBrightness;
    WidgetsBinding.instance.addObserver(this);
  }

  static final ThemeController _instance = ThemeController._();

  Brightness? _override;
  late Brightness _lastEffective;

  /// Effective brightness: the session override, or the system brightness when
  /// no tap has happened this session.
  Brightness get effectiveBrightness =>
      _override ??
      WidgetsBinding.instance.platformDispatcher.platformBrightness;

  /// Effective theme mode, always a concrete light or dark (never system).
  ThemeMode get themeMode =>
      effectiveBrightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light;

  /// Icon for the effective mode: a moon in dark mode, a sun in light mode.
  IconData get icon => effectiveBrightness == Brightness.dark
      ? ActionIcons.themeDark
      : ActionIcons.themeLight;

  /// Adopt the light or dark choice saved by a pre-3.0 build as the initial
  /// session override. Null or system leaves the app following the system.
  void adoptLegacyTheme(ThemeMode? legacy) {
    final brightness = switch (legacy) {
      ThemeMode.dark => Brightness.dark,
      ThemeMode.light => Brightness.light,
      _ => null,
    };
    if (brightness == null || _override == brightness) return;
    _override = brightness;
    _lastEffective = effectiveBrightness;
    notifyListeners();
  }

  /// Flip to the other mode for this session. The override is not persisted,
  /// so the next launch follows the system again unless a saved pre-3.0 choice
  /// is still in place.
  void toggleTheme() {
    _override = effectiveBrightness == Brightness.dark
        ? Brightness.light
        : Brightness.dark;
    _lastEffective = effectiveBrightness;
    notifyListeners();
  }

  @override
  void didChangePlatformBrightness() {
    final effective = effectiveBrightness;
    if (effective == _lastEffective) return;
    _lastEffective = effective;
    notifyListeners();
  }

  @visibleForTesting
  void resetForTest() {
    _override = null;
    _lastEffective = effectiveBrightness;
    notifyListeners();
  }
}
