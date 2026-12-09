import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/core/theme/app_theme.dart';

double _luminance(Color color) {
  double channel(double value) {
    return value <= 0.03928
        ? value / 12.92
        : math.pow((value + 0.055) / 1.055, 2.4).toDouble();
  }

  return 0.2126 * channel(color.r) +
      0.7152 * channel(color.g) +
      0.0722 * channel(color.b);
}

double _contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  final lighter = math.max(la, lb);
  final darker = math.min(la, lb);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  test('every accent keeps primary and onPrimary above WCAG AA', () {
    for (final accent in AppAccent.values) {
      for (final theme in [
        AppTheme.light(accent: accent),
        AppTheme.dark(accent: accent),
      ]) {
        final scheme = theme.colorScheme;
        expect(
          _contrast(scheme.primary, scheme.onPrimary),
          greaterThanOrEqualTo(4.5),
          reason: '${accent.name} ${scheme.brightness} primary text',
        );
        expect(
          _contrast(scheme.onSurface, scheme.surface),
          greaterThanOrEqualTo(4.5),
          reason: '${accent.name} ${scheme.brightness} body text',
        );
      }
    }
  });

  test('light theme icons contrast with light surfaces', () {
    final theme = AppTheme.light();
    expect(theme.iconTheme.color, theme.colorScheme.onSurface);
    expect(theme.iconTheme.color, isNot(Colors.white));
  });

  test('dark theme icons use the dark onSurface color', () {
    final theme = AppTheme.dark();
    expect(theme.iconTheme.color, theme.colorScheme.onSurface);
  });

  testWidgets(
    'search and dropdown icons resolve to the light onSurface color',
    (tester) async {
      final theme = AppTheme.light();
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Column(
              children: [
                const TextField(
                  decoration: InputDecoration(prefixIcon: Icon(Icons.search)),
                ),
                DropdownButtonFormField<String>(
                  items: const [DropdownMenuItem(value: 'a', child: Text('A'))],
                  onChanged: (_) {},
                ),
              ],
            ),
          ),
        ),
      );

      final searchIcon = tester.widget<Icon>(find.byIcon(Icons.search));
      expect(searchIcon.color, isNull);
      expect(theme.iconTheme.color, theme.colorScheme.onSurface);
    },
  );
}
