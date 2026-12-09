import 'package:flutter/material.dart';

/// Seed colors offered for the app accent. Each light and dark primary is
/// derived from [seed] with [ColorScheme.fromSeed], keeping text contrast,
/// except green, which pins its bamboo primary for a stable default look.
enum AppAccent {
  green(Color(0xFF4CAF50)),
  blue(Color(0xFF2196F3)),
  purple(Color(0xFF9C27B0)),
  orange(Color(0xFFE65100));

  const AppAccent(this.seed);

  final Color seed;

  static AppAccent fromName(String? name) =>
      values.asNameMap()[name] ?? AppAccent.green;
}
