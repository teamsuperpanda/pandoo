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
  test('the default green keeps its checked primary pair', () {
    final light = AppTheme.light().colorScheme;
    expect(light.primary, const Color(0xFF2E7D32));
    expect(light.onPrimary, const Color(0xFFFAFAFA));
    final dark = AppTheme.dark().colorScheme;
    expect(dark.primary, const Color(0xFF66BB6A));
    expect(dark.onPrimary, const Color(0xFF0D0D0D));
  });

  test('the schemes and themes are memoised per accent and brightness', () {
    expect(
      identical(
        AppTheme.light(accent: AppAccent.blue).colorScheme,
        AppTheme.light(accent: AppAccent.blue).colorScheme,
      ),
      isTrue,
    );
    expect(
      identical(
        AppTheme.light(accent: AppAccent.blue).colorScheme,
        AppTheme.dark(accent: AppAccent.blue).colorScheme,
      ),
      isFalse,
    );
    expect(
      identical(
        AppTheme.light(accent: AppAccent.blue),
        AppTheme.light(accent: AppAccent.blue),
      ),
      isTrue,
    );
    expect(
      identical(
        AppTheme.light(accent: AppAccent.blue),
        AppTheme.dark(accent: AppAccent.blue),
      ),
      isFalse,
    );
  });

  test('every accent keeps text and control fills above WCAG thresholds', () {
    const selected = <WidgetState>{WidgetState.selected};

    for (final accent in AppAccent.values) {
      for (final theme in [
        AppTheme.light(accent: accent),
        AppTheme.dark(accent: accent),
      ]) {
        final scheme = theme.colorScheme;
        final reason = '${accent.name} ${scheme.brightness}';
        expect(
          _contrast(scheme.primary, scheme.onPrimary),
          greaterThanOrEqualTo(4.5),
          reason: '$reason primary text',
        );
        expect(
          _contrast(scheme.onSurface, scheme.surface),
          greaterThanOrEqualTo(4.5),
          reason: '$reason body text',
        );

        final surface = scheme.surface;
        final fills = <String, Color>{
          'checkbox fill': theme.checkboxTheme.fillColor!.resolve(selected)!,
          'switch thumb': theme.switchTheme.thumbColor!.resolve(selected)!,
          'focused border':
              (theme.inputDecorationTheme.focusedBorder! as OutlineInputBorder)
                  .borderSide
                  .color,
        };
        fills.forEach((name, color) {
          expect(color, scheme.primary, reason: '$reason $name');
          expect(
            _contrast(color, surface),
            greaterThanOrEqualTo(3),
            reason: '$reason $name vs surface',
          );
        });

        final track = Color.alphaBlend(
          theme.switchTheme.trackColor!.resolve(selected)!,
          surface,
        );
        expect(
          _contrast(track, surface),
          greaterThanOrEqualTo(3),
          reason: '$reason switch track vs surface',
        );
      }
    }
  });

  test('app bars follow the page background and onSurface foreground', () {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      expect(theme.appBarTheme.backgroundColor, theme.scaffoldBackgroundColor);
      expect(theme.appBarTheme.foregroundColor, theme.colorScheme.onSurface);
      expect(theme.appBarTheme.elevation, 0);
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
