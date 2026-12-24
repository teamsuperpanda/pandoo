import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/core/theme/theme_controller.dart';
import 'package:pandoo/l10n/app_localizations.dart';

class _TestApp extends StatelessWidget {
  const _TestApp();

  @override
  Widget build(BuildContext context) {
    final controller = ThemeController();
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: controller.themeMode,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const _BrightnessProbe(),
      ),
    );
  }
}

class _BrightnessProbe extends StatelessWidget {
  const _BrightnessProbe();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text(
        Theme.of(context).brightness.name,
        key: const Key('appBrightness'),
      ),
    );
  }
}

void main() {
  setUp(() => ThemeController().resetForTest());
  tearDown(() => ThemeController().resetForTest());

  void setSystemBrightness(WidgetTester tester, Brightness brightness) {
    tester.platformDispatcher.platformBrightnessTestValue = brightness;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
  }

  String appBrightness(WidgetTester tester) =>
      tester.widget<Text>(find.byKey(const Key('appBrightness'))).data!;

  group('ThemeController', () {
    testWidgets('follows system brightness at launch in light', (tester) async {
      setSystemBrightness(tester, Brightness.light);
      final controller = ThemeController();

      expect(controller.effectiveBrightness, Brightness.light);
      expect(controller.themeMode, ThemeMode.light);
      expect(controller.icon, Icons.wb_sunny_outlined);
    });

    testWidgets('follows system brightness at launch in dark', (tester) async {
      setSystemBrightness(tester, Brightness.dark);
      final controller = ThemeController();

      expect(controller.effectiveBrightness, Brightness.dark);
      expect(controller.themeMode, ThemeMode.dark);
      expect(controller.icon, Icons.nightlight_round);
    });

    testWidgets('follows system brightness live and notifies listeners', (
      tester,
    ) async {
      setSystemBrightness(tester, Brightness.light);
      final controller = ThemeController();
      var notifications = 0;
      controller.addListener(() => notifications++);

      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;

      expect(controller.effectiveBrightness, Brightness.dark);
      expect(controller.themeMode, ThemeMode.dark);
      expect(controller.icon, Icons.nightlight_round);
      expect(notifications, 1);

      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;

      expect(controller.effectiveBrightness, Brightness.light);
      expect(controller.themeMode, ThemeMode.light);
      expect(controller.icon, Icons.wb_sunny_outlined);
      expect(notifications, 2);
    });

    testWidgets('one tap flips the effective mode and icon from light', (
      tester,
    ) async {
      setSystemBrightness(tester, Brightness.light);
      final controller = ThemeController();
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.toggleTheme();

      expect(controller.themeMode, ThemeMode.dark);
      expect(controller.icon, Icons.nightlight_round);
      expect(controller.themeMode, isNot(ThemeMode.system));
      expect(notifications, 1);

      controller.toggleTheme();

      expect(controller.themeMode, ThemeMode.light);
      expect(controller.icon, Icons.wb_sunny_outlined);
      expect(notifications, 2);
    });

    testWidgets('tapping under a dark system flips to light', (tester) async {
      setSystemBrightness(tester, Brightness.dark);
      final controller = ThemeController();

      expect(controller.themeMode, ThemeMode.dark);
      controller.toggleTheme();

      expect(controller.themeMode, ThemeMode.light);
      expect(controller.icon, Icons.wb_sunny_outlined);
    });

    testWidgets('a session override holds while the system changes', (
      tester,
    ) async {
      setSystemBrightness(tester, Brightness.light);
      final controller = ThemeController();
      controller.toggleTheme();
      expect(controller.themeMode, ThemeMode.dark);

      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      expect(controller.themeMode, ThemeMode.dark);
      expect(controller.icon, Icons.nightlight_round);

      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
      expect(controller.themeMode, ThemeMode.dark);
      expect(controller.icon, Icons.nightlight_round);
    });

    testWidgets('override is session-only and a new launch follows system', (
      tester,
    ) async {
      setSystemBrightness(tester, Brightness.light);
      final controller = ThemeController();
      controller.toggleTheme();
      expect(controller.themeMode, ThemeMode.dark);

      // The next launch starts a fresh controller with no override.
      controller.resetForTest();

      expect(controller.themeMode, ThemeMode.light);
      expect(controller.icon, Icons.wb_sunny_outlined);
    });

    testWidgets('adopts a saved dark choice over a light system', (
      tester,
    ) async {
      setSystemBrightness(tester, Brightness.light);
      final controller = ThemeController();
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.adoptLegacyTheme(ThemeMode.dark);

      expect(controller.effectiveBrightness, Brightness.dark);
      expect(controller.themeMode, ThemeMode.dark);
      expect(controller.icon, Icons.nightlight_round);
      expect(notifications, 1);

      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
      expect(controller.themeMode, ThemeMode.dark);
    });

    testWidgets('adopts a saved light choice over a dark system', (
      tester,
    ) async {
      setSystemBrightness(tester, Brightness.dark);
      final controller = ThemeController();

      controller.adoptLegacyTheme(ThemeMode.light);

      expect(controller.effectiveBrightness, Brightness.light);
      expect(controller.themeMode, ThemeMode.light);
      expect(controller.icon, Icons.wb_sunny_outlined);
    });

    testWidgets('null or system saved choice keeps following the system', (
      tester,
    ) async {
      setSystemBrightness(tester, Brightness.light);
      final controller = ThemeController();
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.adoptLegacyTheme(null);
      controller.adoptLegacyTheme(ThemeMode.system);

      expect(controller.themeMode, ThemeMode.light);
      expect(notifications, 0);

      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      expect(controller.themeMode, ThemeMode.dark);
      expect(notifications, 1);
    });

    testWidgets('a MaterialApp wired to the controller follows live and tap', (
      tester,
    ) async {
      setSystemBrightness(tester, Brightness.light);
      await tester.pumpWidget(const _TestApp());
      await tester.pumpAndSettle();

      expect(appBrightness(tester), Brightness.light.name);

      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      await tester.pumpAndSettle();

      expect(appBrightness(tester), Brightness.dark.name);

      ThemeController().toggleTheme();
      await tester.pumpAndSettle();

      expect(appBrightness(tester), Brightness.light.name);

      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
      await tester.pumpAndSettle();

      expect(appBrightness(tester), Brightness.light.name);
    });
  });
}
