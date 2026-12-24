import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/core/theme/theme_controller.dart';
import 'package:pandoo/dialog/settings.dart';
import 'package:pandoo/dialog/whats_new_dialog.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/screens/agenda_screen.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/screens/quick_add_screen.dart';
import 'package:pandoo/services/settings_service.dart';

import '../helpers/test_helpers.dart';
import '../helpers/widget_wrapper.dart';

void main() {
  group('HomeScreen motion', () {
    Directory? hiveDir;

    setUpAll(() async {
      hiveDir = await initializeHiveForTesting();
      if (!Hive.isAdapterRegistered(2)) {
        Hive.registerAdapter(SettingsAdapter());
      }
      if (!Hive.isAdapterRegistered(100)) {
        Hive.registerAdapter(ThemeModeAdapter());
      }
      if (!Hive.isAdapterRegistered(101)) {
        Hive.registerAdapter(LocaleAdapter());
      }
    });

    setUp(() async {
      if (Hive.isBoxOpen('settings_db')) {
        await Hive.box<Settings>('settings_db').close();
      }
      await Hive.deleteBoxFromDisk('settings_db');
      final box = await Hive.openBox<Settings>('settings_db');
      await box.put('app_settings', Settings(onboardingDismissed: true));
      SettingsService.setTestInstance(box);
    });

    tearDownAll(() async {
      await Hive.close();
      hiveDir?.deleteSync(recursive: true);
    });

    setUp(() => ThemeController().resetForTest());
    tearDown(() => ThemeController().resetForTest());

    testWidgets('does not animate the FAB when animations are disabled', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pump();

      final before = _fabTransform(tester);
      await tester.pump(const Duration(milliseconds: 600));
      final after = _fabTransform(tester);

      expect(after, before);
    });

    testWidgets('ignores the logo rotation when animations are disabled', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pump();

      final before = tester
          .widget<RotationTransition>(find.byType(RotationTransition).first)
          .turns
          .value;
      await tester.tap(find.byType(IconButton).first);
      await tester.pump(const Duration(milliseconds: 600));
      final after = tester
          .widget<RotationTransition>(find.byType(RotationTransition).first)
          .turns
          .value;

      expect(after, before);
    });

    testWidgets('the add FAB exposes a tooltip and semantic label', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pump();

      final fab = tester.widget<FloatingActionButton>(
        find.byType(FloatingActionButton),
      );
      expect(fab.tooltip, 'Add new list...');
      expect(find.byTooltip('Add new list...'), findsOneWidget);

      final node = tester.getSemantics(
        find.bySemanticsLabel('Add new list...'),
      );
      final data = node.getSemanticsData();
      expect(data.label, 'Add new list...');
      expect(data.hasAction(SemanticsAction.tap), isTrue);
      expect(data.hasFlag(SemanticsFlag.isButton), isTrue);
      handle.dispose();
    });

    testWidgets('the agenda action opens the Today and Upcoming views', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pump();

      await tester.tap(find.byKey(const Key('agendaButton')));
      await tester.pumpAndSettle();

      expect(find.byType(AgendaScreen), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Upcoming'), findsOneWidget);
    });

    group('app bar', () {
      void usePhoneViewport(
        WidgetTester tester, {
        Size size = const Size(360, 800),
      }) {
        tester.view.physicalSize = size * 3;
        tester.view.devicePixelRatio = 3;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
      }

      testWidgets('shows the title and the full icon row on a wide screen', (
        tester,
      ) async {
        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        expect(find.text('Pandoo'), findsOneWidget);
        expect(find.byKey(const Key('searchButton')), findsOneWidget);
        expect(find.byKey(const Key('quickAddButton')), findsOneWidget);
        expect(find.byKey(const Key('agendaButton')), findsOneWidget);
        expect(find.byKey(const Key('whatsNewButton')), findsOneWidget);
        expect(find.byKey(const Key('settingsButton')), findsOneWidget);
        expect(find.byKey(const Key('themeToggleButton')), findsOneWidget);
        expect(find.byKey(const Key('homeOverflowButton')), findsNothing);

        final centers = [
          for (final key in const [
            'searchButton',
            'quickAddButton',
            'agendaButton',
            'whatsNewButton',
            'settingsButton',
            'themeToggleButton',
          ])
            tester.getCenter(find.byKey(Key(key))).dx,
        ];
        for (var i = 1; i < centers.length; i++) {
          expect(centers[i], greaterThan(centers[i - 1]));
        }
      });

      testWidgets('hides the title and pins three actions on a 360 dp phone', (
        tester,
      ) async {
        usePhoneViewport(tester);

        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        expect(find.text('Pandoo'), findsNothing);
        expect(find.byKey(const Key('searchButton')), findsOneWidget);
        expect(find.byKey(const Key('themeToggleButton')), findsOneWidget);
        expect(find.byKey(const Key('homeOverflowButton')), findsOneWidget);
        expect(find.byKey(const Key('quickAddButton')), findsNothing);
        expect(find.byKey(const Key('agendaButton')), findsNothing);
        expect(find.byKey(const Key('whatsNewButton')), findsNothing);
        expect(find.byKey(const Key('settingsButton')), findsNothing);
      });

      testWidgets('shows the title and three actions on a 412 dp phone', (
        tester,
      ) async {
        usePhoneViewport(tester, size: const Size(412, 915));

        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        expect(find.text('Pandoo'), findsOneWidget);
        expect(find.byKey(const Key('searchButton')), findsOneWidget);
        expect(find.byKey(const Key('themeToggleButton')), findsOneWidget);
        expect(find.byKey(const Key('homeOverflowButton')), findsOneWidget);
        expect(find.byKey(const Key('settingsButton')), findsNothing);
        expect(find.byKey(const Key('quickAddButton')), findsNothing);
        expect(find.byKey(const Key('agendaButton')), findsNothing);
        expect(find.byKey(const Key('whatsNewButton')), findsNothing);
      });

      testWidgets("opens What's new from the narrow overflow menu", (
        tester,
      ) async {
        usePhoneViewport(tester);

        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        expect(find.byKey(const Key('whatsNewButton')), findsNothing);

        await tester.tap(find.byKey(const Key('homeOverflowButton')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('homeOverflowWhatsNew')), findsOneWidget);

        await tester.tap(find.byKey(const Key('homeOverflowWhatsNew')));
        await tester.pumpAndSettle();

        expect(find.byType(WhatsNewPage), findsOneWidget);
        expect(find.text("What's new"), findsOneWidget);
      });

      testWidgets("exposes What's new in the wide app bar", (tester) async {
        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        expect(find.byKey(const Key('whatsNewButton')), findsOneWidget);

        await tester.tap(find.byKey(const Key('whatsNewButton')));
        await tester.pumpAndSettle();

        expect(find.byType(WhatsNewDialog), findsOneWidget);
        expect(find.text("What's new"), findsOneWidget);
      });

      testWidgets('overflow menu entries have leading icons', (tester) async {
        usePhoneViewport(tester);

        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        await tester.tap(find.byKey(const Key('homeOverflowButton')));
        await tester.pumpAndSettle();

        for (final (key, icon) in const [
          ('homeOverflowQuickAdd', Icons.add_task),
          ('homeOverflowAgenda', Icons.event_note),
          ('homeOverflowWhatsNew', Icons.campaign_outlined),
          ('homeOverflowSettings', Icons.settings),
        ]) {
          expect(
            find.descendant(
              of: find.byKey(Key(key)),
              matching: find.byIcon(icon),
            ),
            findsOneWidget,
          );
        }
      });

      testWidgets('treats the two-pane home app bar as compact', (
        tester,
      ) async {
        usePhoneViewport(tester, size: const Size(1024, 1366));

        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        expect(find.text('Pandoo'), findsNothing);
        expect(find.byKey(const Key('whatsNewButton')), findsNothing);
        expect(find.byKey(const Key('quickAddButton')), findsNothing);
        expect(find.byKey(const Key('agendaButton')), findsNothing);
        expect(find.byKey(const Key('settingsButton')), findsNothing);
        expect(find.byKey(const Key('homeOverflowButton')), findsOneWidget);

        final logo = find.descendant(
          of: find.byType(RotationTransition),
          matching: find.byType(IconButton),
        );
        final logoRect = tester.getRect(logo.first);
        for (final key in const [
          'homeOverflowButton',
          'themeToggleButton',
          'searchButton',
        ]) {
          final action = tester.getRect(find.byKey(Key(key)));
          expect(action.left, greaterThanOrEqualTo(logoRect.right));
        }

        await tester.tapAt(logoRect.centerRight - const Offset(4, 0));
        await tester.pumpAndSettle();
        expect(find.byType(WhatsNewDialog), findsNothing);
        expect(find.byType(WhatsNewPage), findsNothing);

        await tester.tap(find.byKey(const Key('homeOverflowButton')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('homeOverflowWhatsNew')), findsOneWidget);
      });

      testWidgets('opens settings as a full-screen page', (tester) async {
        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        await tester.tap(find.byKey(const Key('settingsButton')));
        await tester.pumpAndSettle();

        expect(find.byType(SettingsScreen), findsOneWidget);
        expect(find.byType(BottomSheet), findsNothing);
        expect(find.text('Backup'), findsOneWidget);
      });

      testWidgets('keeps settings in the narrow overflow menu', (tester) async {
        usePhoneViewport(tester);

        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        await tester.tap(find.byKey(const Key('homeOverflowButton')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('homeOverflowSettings')), findsOneWidget);

        await tester.tap(find.byKey(const Key('homeOverflowSettings')));
        await tester.pumpAndSettle();

        expect(find.byType(SettingsScreen), findsOneWidget);
      });

      testWidgets('moves quick add into the overflow on a narrow screen', (
        tester,
      ) async {
        usePhoneViewport(tester);

        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        expect(find.byKey(const Key('quickAddButton')), findsNothing);

        await tester.tap(find.byKey(const Key('homeOverflowButton')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('homeOverflowQuickAdd')));
        await tester.pumpAndSettle();

        expect(find.byType(QuickAddScreen), findsOneWidget);
      });

      testWidgets('moves agenda into the overflow on a narrow phone', (
        tester,
      ) async {
        usePhoneViewport(tester);

        await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
        await tester.pump();

        await tester.tap(find.byKey(const Key('homeOverflowButton')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('homeOverflowAgenda')), findsOneWidget);
        expect(find.byKey(const Key('homeOverflowQuickAdd')), findsOneWidget);
        expect(find.byKey(const Key('homeOverflowWhatsNew')), findsOneWidget);
        expect(find.byKey(const Key('homeOverflowSettings')), findsOneWidget);

        await tester.tap(find.byKey(const Key('homeOverflowAgenda')));
        await tester.pumpAndSettle();

        expect(find.byType(AgendaScreen), findsOneWidget);
      });

      testWidgets('moves actions into the overflow at a larger text scale', (
        tester,
      ) async {
        usePhoneViewport(tester, size: const Size(412, 915));

        await tester.pumpWidget(
          wrapWithMaterialApp(
            Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(1.5)),
                child: const HomeScreen(),
              ),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('Pandoo'), findsOneWidget);
        expect(find.byKey(const Key('settingsButton')), findsNothing);
        expect(find.byKey(const Key('agendaButton')), findsNothing);
        expect(find.byKey(const Key('quickAddButton')), findsNothing);
        expect(find.byKey(const Key('homeOverflowButton')), findsOneWidget);
      });
    });

    group('theme toggle', () {
      Widget buildApp() {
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
            home: const HomeScreen(),
          ),
        );
      }

      void useSystemBrightness(WidgetTester tester, Brightness brightness) {
        tester.platformDispatcher.platformBrightnessTestValue = brightness;
        addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      }

      Brightness appBrightness(WidgetTester tester) =>
          Theme.of(tester.element(find.byType(Scaffold))).brightness;

      testWidgets('shows the effective light mode and flips on tap', (
        tester,
      ) async {
        useSystemBrightness(tester, Brightness.light);
        await tester.pumpWidget(buildApp());
        await tester.pump();

        final button = find.byKey(const Key('themeToggleButton'));
        expect(button, findsOneWidget);
        expect(find.byIcon(Icons.wb_sunny_outlined), findsOneWidget);
        expect(find.byTooltip('Toggle theme'), findsOneWidget);
        expect(appBrightness(tester), Brightness.light);

        await tester.tap(button);
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.nightlight_round), findsOneWidget);
        expect(find.byTooltip('Toggle theme'), findsOneWidget);
        expect(find.byIcon(Icons.wb_sunny_outlined), findsNothing);
        expect(appBrightness(tester), Brightness.dark);
      });

      testWidgets('starts dark and flips to light on tap', (tester) async {
        useSystemBrightness(tester, Brightness.dark);
        await tester.pumpWidget(buildApp());
        await tester.pump();

        expect(find.byIcon(Icons.nightlight_round), findsOneWidget);
        expect(find.byTooltip('Toggle theme'), findsOneWidget);
        expect(appBrightness(tester), Brightness.dark);

        await tester.tap(find.byKey(const Key('themeToggleButton')));
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.wb_sunny_outlined), findsOneWidget);
        expect(find.byTooltip('Toggle theme'), findsOneWidget);
        expect(appBrightness(tester), Brightness.light);
      });

      testWidgets('follows a live system brightness switch without a tap', (
        tester,
      ) async {
        useSystemBrightness(tester, Brightness.light);
        await tester.pumpWidget(buildApp());
        await tester.pump();

        expect(find.byIcon(Icons.wb_sunny_outlined), findsOneWidget);
        expect(find.byTooltip('Toggle theme'), findsOneWidget);

        tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.nightlight_round), findsOneWidget);
        expect(find.byTooltip('Toggle theme'), findsOneWidget);
        expect(appBrightness(tester), Brightness.dark);
      });

      testWidgets('tapping clears the saved legacy theme', (tester) async {
        useSystemBrightness(tester, Brightness.light);
        final box = _LegacyThemeSettingsBox(
          Settings(
            legacyTheme: ThemeMode.dark,
            fabAnimation: false,
            onboardingDismissed: true,
          ),
        );
        SettingsService.setTestInstance(box);
        ThemeController().adoptLegacyTheme(ThemeMode.dark);
        await tester.pumpWidget(buildApp());
        await tester.pump();

        expect(appBrightness(tester), Brightness.dark);
        expect(SettingsService().getLegacyTheme(), ThemeMode.dark);

        await tester.tap(find.byKey(const Key('themeToggleButton')));
        await tester.pumpAndSettle();

        expect(appBrightness(tester), Brightness.light);
        expect(SettingsService().getLegacyTheme(), isNull);
        expect(box.stored.legacyTheme, isNull);
      });
    });
  });
}

Matrix4 _fabTransform(WidgetTester tester) {
  final transform = tester.widget<Transform>(
    find
        .ancestor(
          of: find.byType(FloatingActionButton),
          matching: find.byType(Transform),
        )
        .first,
  );
  return transform.transform;
}

class _LegacyThemeSettingsBox extends Fake implements Box<Settings> {
  _LegacyThemeSettingsBox(this.stored);

  Settings stored;

  @override
  Settings? get(dynamic key, {Settings? defaultValue}) => stored;

  @override
  Future<void> put(dynamic key, Settings value) async {
    stored = value;
  }
}
