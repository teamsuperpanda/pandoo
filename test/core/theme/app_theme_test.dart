import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/core/theme/app_theme.dart';

Widget _pageTransitionApp() {
  return MaterialApp(
    theme: AppTheme.light().copyWith(platform: TargetPlatform.linux),
    home: Builder(
      builder: (context) => Scaffold(
        body: TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const Scaffold(body: Text('Second')),
            ),
          ),
          child: const Text('Open'),
        ),
      ),
    ),
  );
}

class _UnmountedPageRoute extends MaterialPageRoute<void> {
  _UnmountedPageRoute() : super(builder: (_) => const SizedBox());

  @override
  bool get popGestureInProgress => false;
}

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

  test('the text theme is Material 3 Inter and derived styles resolve', () {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      expect(theme.textTheme.bodyMedium, isNotNull);
      expect(theme.textTheme.bodyMedium!.fontFamily, 'Inter');
      expect(theme.textTheme.titleMedium!.fontFamily, 'Inter');
      expect(theme.textTheme.headlineMedium!.fontFamily, 'Inter');
      expect(theme.appBarTheme.titleTextStyle!.fontFamily, 'Inter');
      expect(theme.snackBarTheme.contentTextStyle!.fontFamily, 'Inter');
      expect(theme.dialogTheme.titleTextStyle!.fontFamily, 'Inter');
      expect(theme.textTheme.bodyMedium!.color, theme.colorScheme.onSurface);
    }
  });

  test('cards are 16 dp with clipping and menus share one shape', () {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      final cardShape = theme.cardTheme.shape! as RoundedRectangleBorder;
      expect(
        cardShape.borderRadius,
        BorderRadius.circular(AppSpacing.radiusLg),
      );
      expect(theme.cardTheme.clipBehavior, Clip.antiAlias);
      expect(theme.popupMenuTheme.shape, AppTheme.menuShape);
      expect(
        AppTheme.menuShape.borderRadius,
        BorderRadius.circular(AppSpacing.radiusLg),
      );
    }
  });

  test('dialogs and menus use the raised surfaceContainerHigh colour', () {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      final raised = theme.colorScheme.surfaceContainerHigh;
      expect(raised, isNot(theme.colorScheme.surface));
      expect(theme.dialogTheme.backgroundColor, raised);
      expect(theme.popupMenuTheme.color, raised);
      expect(theme.bottomSheetTheme.backgroundColor, raised);
      expect(
        theme.dropdownMenuTheme.menuStyle!.backgroundColor!.resolve({}),
        raised,
      );
    }
  });

  test('mobile wraps native back gestures for reduced motion and other '
      'platforms fade through', () {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      final builders = theme.pageTransitionsTheme.builders;
      expect(builders.keys, containsAll(TargetPlatform.values));
      final ios = builders[TargetPlatform.iOS]!;
      final macOs = builders[TargetPlatform.macOS]!;
      final android = builders[TargetPlatform.android]!;
      expect(ios.runtimeType, macOs.runtimeType);
      expect(ios, isNot(isA<CupertinoPageTransitionsBuilder>()));
      expect(macOs, isNot(isA<CupertinoPageTransitionsBuilder>()));
      expect(android, isNot(isA<PredictiveBackPageTransitionsBuilder>()));
      expect(
        ios.transitionDuration,
        const CupertinoPageTransitionsBuilder().transitionDuration,
      );
      expect(
        macOs.transitionDuration,
        const CupertinoPageTransitionsBuilder().transitionDuration,
      );
      expect(
        android.transitionDuration,
        const PredictiveBackPageTransitionsBuilder().transitionDuration,
      );
      final fadeThrough = builders[TargetPlatform.linux]!;
      for (final platform in [
        TargetPlatform.windows,
        TargetPlatform.linux,
        TargetPlatform.fuchsia,
      ]) {
        final builder = builders[platform]!;
        expect(builder.runtimeType, fadeThrough.runtimeType);
        expect(builder, isNot(isA<CupertinoPageTransitionsBuilder>()));
        expect(builder, isNot(isA<PredictiveBackPageTransitionsBuilder>()));
      }
    }
  });

  testWidgets(
    'reduced motion drops native transitions and animations delegate to them',
    (tester) async {
      const child = SizedBox(key: ValueKey('child'));
      Future<Widget> build(
        MediaQueryData data,
        PageTransitionsBuilder which,
      ) async {
        late Widget result;
        await tester.pumpWidget(
          MediaQuery(
            data: data,
            child: Builder(
              builder: (context) {
                result = which.buildTransitions(
                  _UnmountedPageRoute(),
                  context,
                  const AlwaysStoppedAnimation<double>(1),
                  const AlwaysStoppedAnimation<double>(0),
                  child,
                );
                return const SizedBox();
              },
            ),
          ),
        );
        return result;
      }

      for (final platform in const [
        TargetPlatform.iOS,
        TargetPlatform.macOS,
        TargetPlatform.android,
      ]) {
        final builder =
            AppTheme.light().pageTransitionsTheme.builders[platform]!;
        final native = platform == TargetPlatform.android
            ? const PredictiveBackPageTransitionsBuilder()
            : const CupertinoPageTransitionsBuilder();
        expect(builder.delegatedTransition, native.delegatedTransition);

        for (final data in const [
          MediaQueryData(disableAnimations: true),
          MediaQueryData(reduceMotion: true),
        ]) {
          expect(
            await build(data, builder),
            same(child),
            reason: '$platform drops the transition under reduced motion',
          );
        }

        final delegated = await build(const MediaQueryData(), builder);
        final expected = await build(const MediaQueryData(), native);
        expect(delegated, isNot(same(child)));
        expect(delegated.runtimeType, expected.runtimeType);
      }
    },
  );

  testWidgets('pushed pages fade through with scale', (tester) async {
    await tester.pumpWidget(_pageTransitionApp());
    await tester.tap(find.text('Open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));

    expect(find.text('Second'), findsOneWidget);
    expect(
      find.ancestor(
        of: find.text('Second'),
        matching: find.byType(FadeTransition),
      ),
      findsWidgets,
    );
    expect(
      find.ancestor(
        of: find.text('Second'),
        matching: find.byType(ScaleTransition),
      ),
      findsWidgets,
    );
    await tester.pumpAndSettle();
  });

  testWidgets('reduced motion pushes without the fade-through transition', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    await tester.pumpWidget(_pageTransitionApp());
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Second'), findsOneWidget);
    expect(
      find.ancestor(
        of: find.text('Second'),
        matching: find.byType(FadeTransition),
      ),
      findsNothing,
    );
    expect(
      find.ancestor(
        of: find.text('Second'),
        matching: find.byType(ScaleTransition),
      ),
      findsNothing,
    );
  });

  testWidgets('reduceMotion pushes without the fade-through transition', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(reduceMotion: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    await tester.pumpWidget(_pageTransitionApp());
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Second'), findsOneWidget);
    expect(
      find.ancestor(
        of: find.text('Second'),
        matching: find.byType(FadeTransition),
      ),
      findsNothing,
    );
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
