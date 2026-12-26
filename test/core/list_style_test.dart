import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/list_style.dart';
import 'package:pandoo/core/theme/app_theme.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  Future<BuildContext> contextFor(WidgetTester tester, ThemeData theme) async {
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

  group('list colours', () {
    test('a colour seed maps back to its choice', () {
      for (final choice in listColorChoices) {
        expect(listColorChoiceFor(choice.seed.toARGB32()), choice);
      }
    });

    test('the original four saved colours still map to their choice', () {
      expect(listColorChoiceFor(0xFF4CAF50), ListColorChoice.green);
      expect(listColorChoiceFor(0xFF2196F3), ListColorChoice.blue);
      expect(listColorChoiceFor(0xFF9C27B0), ListColorChoice.purple);
      expect(listColorChoiceFor(0xFFE65100), ListColorChoice.orange);
    });

    test('an unset or custom colour has no choice', () {
      expect(listColorChoiceFor(null), isNull);
      expect(listColorChoiceFor(0xFF123456), isNull);
    });
  });

  group('contrast', () {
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

      for (final choice in listColorChoices) {
        final color = choice.seed.toARGB32();
        expect(
          _contrastRatio(Color(color), listBadgeForeground(context, color)),
          greaterThanOrEqualTo(4.5),
          reason: choice.key,
        );
      }
    });

    testWidgets('keeps the theme foreground when no colour is chosen', (
      tester,
    ) async {
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        final context = await contextFor(tester, theme);
        expect(listBadgeForeground(context, null), theme.colorScheme.onPrimary);
      }
    });
  });

  group('card fill', () {
    for (final brightness in Brightness.values) {
      testWidgets('returns the card surface without a colour in '
          '${brightness.name} theme', (tester) async {
        final theme = brightness == Brightness.light
            ? AppTheme.light()
            : AppTheme.dark();
        final context = await contextFor(tester, theme);
        final base =
            theme.cardTheme.color ?? theme.colorScheme.surfaceContainerLow;

        expect(listCardColor(context, null), base);
      });

      testWidgets('fills the card solidly with a colour in '
          '${brightness.name} theme', (tester) async {
        final theme = brightness == Brightness.light
            ? AppTheme.light()
            : AppTheme.dark();
        final context = await contextFor(tester, theme);

        final filled = listCardColor(context, 0xFF2196F3);

        expect(filled, const Color(0xFF2196F3));
        expect(filled, isNot(listCardColor(context, 0xFF4CAF50)));
      });
    }

    testWidgets('keeps the card text readable on every colour fill', (
      tester,
    ) async {
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        final context = await contextFor(tester, theme);
        for (final choice in listColorChoices) {
          final color = choice.seed.toARGB32();
          final filled = listCardColor(context, color);
          expect(
            _contrastRatio(filled, listBadgeForeground(context, color)),
            greaterThanOrEqualTo(4.5),
            reason: choice.key,
          );
        }
      }
    });
  });

  test('the picker offers default plus nine list colours', () {
    expect(listColorChoices.map((choice) => choice.key), [
      'green',
      'blue',
      'purple',
      'orange',
      'red',
      'teal',
      'amber',
      'pink',
      'indigo',
    ]);
    expect(listColorChoices.map((choice) => choice.seed.toARGB32()), [
      0xFF4CAF50,
      0xFF2196F3,
      0xFF9C27B0,
      0xFFE65100,
      0xFFE53935,
      0xFF00897B,
      0xFFFFB300,
      0xFFEC407A,
      0xFF3949AB,
    ]);
  });
}

double _contrastRatio(Color background, Color foreground) {
  final back = background.computeLuminance();
  final front = foreground.computeLuminance();
  final lighter = back > front ? back : front;
  final darker = back > front ? front : back;
  return (lighter + 0.05) / (darker + 0.05);
}
