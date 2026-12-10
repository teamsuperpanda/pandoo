import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/list_style.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/core/theme/app_theme.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  group('list icons', () {
    test('a known key resolves to its Material icon', () {
      expect(listIconData('star'), Icons.star_outline);
      expect(listIconData('home'), Icons.home_outlined);
    });

    test('an emoji and an unset value have no Material icon', () {
      expect(listIconData('🍎'), isNull);
      expect(listIconData(null), isNull);
    });

    test('every picker key resolves to an icon', () {
      for (final key in listIconChoices.keys) {
        expect(listIconData(key), isNotNull, reason: key);
      }
    });
  });

  group('list colours', () {
    test('an accent seed maps back to its accent', () {
      for (final accent in listColorChoices) {
        expect(listAccentFor(accent.seed.toARGB32()), accent);
      }
    });

    test('an unset or custom colour has no accent', () {
      expect(listAccentFor(null), isNull);
      expect(listAccentFor(0xFF123456), isNull);
    });
  });

  group('contrast', () {
    Future<BuildContext> contextFor(
      WidgetTester tester,
      ThemeData theme,
    ) async {
      late BuildContext captured;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) {
              captured = context;
              return const SizedBox.shrink();
            },
          ),
          theme: theme,
        ),
      );
      await tester.pumpAndSettle();
      return captured;
    }

    for (final brightness in Brightness.values) {
      testWidgets('picks a readable foreground in ${brightness.name} theme', (
        tester,
      ) async {
        final theme = brightness == Brightness.light
            ? AppTheme.light()
            : AppTheme.dark();
        final context = await contextFor(tester, theme);

        expect(listBadgeForeground(context, 0xFFFFEB3B), Colors.black);
        expect(listBadgeForeground(context, 0xFF1A237E), Colors.white);
      });
    }

    testWidgets('every colour choice clears AA against its foreground', (
      tester,
    ) async {
      final context = await contextFor(tester, AppTheme.light());

      for (final accent in listColorChoices) {
        final color = accent.seed.toARGB32();
        expect(
          _contrastRatio(Color(color), listBadgeForeground(context, color)),
          greaterThanOrEqualTo(4.5),
          reason: accent.name,
        );
      }
    });

    testWidgets('keeps the theme pairing when no colour is chosen', (
      tester,
    ) async {
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        final context = await contextFor(tester, theme);
        expect(listBadgeForeground(context, null), theme.colorScheme.onPrimary);
        expect(listBadgeColor(context, null), theme.colorScheme.primary);
      }
    });

    testWidgets('uses the chosen colour as the badge background', (
      tester,
    ) async {
      final context = await contextFor(tester, AppTheme.light());

      expect(listBadgeColor(context, 0xFF2196F3), const Color(0xFF2196F3));
    });
  });

  test('the picker offers the accent palette', () {
    expect(listColorChoices, AppAccent.values);
  });
}

double _contrastRatio(Color background, Color foreground) {
  final back = background.computeLuminance();
  final front = foreground.computeLuminance();
  final lighter = back > front ? back : front;
  final darker = back > front ? front : back;
  return (lighter + 0.05) / (darker + 0.05);
}
