// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';

/// Owns the session-only light/dark override and follows the system brightness
/// otherwise.
///
/// The app follows the system at launch and while open. Tapping the theme
/// control sets an override for this session only; nothing is persisted, so the
/// next launch follows the system again.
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
      ? Icons.dark_mode
      : Icons.light_mode;

  /// Flip to the other mode for this session only. The override is not
  /// persisted, so the next launch follows the system again.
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
