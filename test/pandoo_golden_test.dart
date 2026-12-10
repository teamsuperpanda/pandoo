import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/dialog/settings.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';

import 'helpers/test_helpers.dart';
import 'store_frame.dart';

class _DeviceConfig {
  const _DeviceConfig(this.size, this.dpr);
  final Size size;
  final double dpr;
}

final _devices = <String, _DeviceConfig>{
  'android': const _DeviceConfig(Size(412, 915), 3),
  'iphone_6.5': const _DeviceConfig(Size(414, 896), 3),
  'iphone_6.9': const _DeviceConfig(Size(440, 956), 3),
  'ipad_12.9': const _DeviceConfig(Size(1024, 1366), 2),
  'ipad_13': const _DeviceConfig(Size(1032, 1376), 2),
};

const _goldenDir = 'golden';

Widget _buildHomeScreen({required ThemeMode themeMode}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Pandoo',
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    themeMode: themeMode,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const HomeScreen(),
  );
}

/// Hosts the sheet behind a button so the goldens capture the real
/// `showModalBottomSheet` route, including its surface and drag handle.
Widget _buildSettingsSheet({required ThemeMode themeMode}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    themeMode: themeMode,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Builder(
      builder: (context) => Scaffold(
        body: Center(
          child: TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              useSafeArea: true,
              builder: (context) => const SettingsSheet(),
            ),
            child: const Text('Open settings'),
          ),
        ),
      ),
    ),
  );
}

Future<void> _pumpSettingsSheet(
  WidgetTester tester,
  ThemeMode themeMode,
) async {
  await tester.pumpWidget(_buildSettingsSheet(themeMode: themeMode));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Open settings'));
  await tester.pumpAndSettle();
}

/// Waits for the panda asset to decode before capturing, so the golden does
/// not depend on whether an earlier test already warmed the image cache.
Future<void> _pumpHomeScreen(WidgetTester tester, ThemeMode themeMode) async {
  await tester.pumpWidget(_buildHomeScreen(themeMode: themeMode));
  await tester.runAsync(
    () => precacheImage(
      const AssetImage('assets/images/icon/icon.png'),
      tester.element(find.byType(Scaffold)),
    ),
  );
  await tester.pumpAndSettle();
}

const _homeScreenGradient = [
  Color(0xFF1B5E20),
  Color(0xFF43A047),
  Color(0xFF66BB6A),
];
const _homeScreenDarkGradient = [
  Color(0xFF0D3310),
  Color(0xFF1B5E20),
  Color(0xFF388E3C),
];
const _detailGradient = [
  Color(0xFF004D40),
  Color(0xFF00897B),
  Color(0xFF26A69A),
];
const _detailDarkGradient = [
  Color(0xFF002020),
  Color(0xFF004D40),
  Color(0xFF00695C),
];

const _storeTagline = 'Your lists, organized.';

Future<void> _populateHive() async {
  final listsBox = Hive.box<ListModel>(StorageService.listsBoxName);
  await listsBox.clear();
  await listsBox.putAll({
    'Coding': ListModel(
      name: 'Coding',
      order: 0,
      pinned: true,
      items: [
        TodoItem(text: 'Refactor auth', isCompleted: true),
        TodoItem(text: 'Add unit tests'),
        TodoItem(text: 'Update API docs'),
      ],
    ),
    'Groceries': ListModel(
      name: 'Groceries',
      order: 1,
      pinned: true,
      items: [
        TodoItem(text: 'Milk'),
        TodoItem(text: 'Eggs'),
        TodoItem(text: 'Bread'),
        TodoItem(text: 'Bananas', note: 'Ripe ones for the cake'),
        TodoItem(text: 'Coffee'),
      ],
    ),
    'Presents': ListModel(
      name: 'Presents',
      order: 2,
      items: [
        TodoItem(text: 'Birthday gift for Mom'),
        TodoItem(text: 'Anniversary gift'),
      ],
    ),
    'Reading': ListModel(
      name: 'Reading',
      order: 3,
      items: [
        TodoItem(text: 'Clean Code'),
        TodoItem(text: 'The Pragmatic Programmer'),
      ],
    ),
    'Workout': ListModel(
      name: 'Workout',
      order: 4,
      items: [
        TodoItem(text: 'Chest day'),
        TodoItem(text: 'Back day'),
        TodoItem(text: 'Leg day'),
        TodoItem(text: 'Shoulder day'),
      ],
    ),
  });

  final settingsBox = await Hive.openBox<Settings>('settings_db_golden');
  await settingsBox.put(
    'app_settings',
    Settings(fabAnimation: false, onboardingDismissed: true),
  );
  SettingsService.setTestInstance(settingsBox);
}

void main() {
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

  tearDownAll(() async {
    await Hive.close();
    hiveDir?.deleteSync(recursive: true);
  });

  for (final entry in _devices.entries) {
    final deviceName = entry.key;
    final config = entry.value;

    group('Golden $deviceName', () {
      setUp(_populateHive);

      Future<void> setViewport(WidgetTester tester) async {
        tester.view.physicalSize = config.size * config.dpr;
        tester.view.devicePixelRatio = config.dpr;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
      }

      testWidgets('home_screen', (tester) async {
        await setViewport(tester);

        await tester.pumpWidget(_buildHomeScreen(themeMode: ThemeMode.light));
        await tester.pumpAndSettle();

        await expectLater(
          find.byType(Scaffold),
          matchesGoldenFile('$_goldenDir/$deviceName/raw/home_screen.png'),
        );
      });

      testWidgets('home_screen_dark', (tester) async {
        await setViewport(tester);

        await tester.pumpWidget(_buildHomeScreen(themeMode: ThemeMode.dark));
        await tester.pumpAndSettle();

        await expectLater(
          find.byType(Scaffold),
          matchesGoldenFile('$_goldenDir/$deviceName/raw/home_screen_dark.png'),
        );
      });

      testWidgets('settings_sheet', (tester) async {
        await setViewport(tester);

        await _pumpSettingsSheet(tester, ThemeMode.light);

        await expectLater(
          find.byType(BottomSheet),
          matchesGoldenFile('$_goldenDir/$deviceName/raw/settings_sheet.png'),
        );
      });

      testWidgets('settings_sheet_dark', (tester) async {
        await setViewport(tester);

        await _pumpSettingsSheet(tester, ThemeMode.dark);

        await expectLater(
          find.byType(BottomSheet),
          matchesGoldenFile(
            '$_goldenDir/$deviceName/raw/settings_sheet_dark.png',
          ),
        );
      });

      group('first_run', () {
        setUp(() async {
          await Hive.box<ListModel>(StorageService.listsBoxName).clear();
          await Hive.box<Settings>(
            'settings_db_golden',
          ).put('app_settings', Settings(fabAnimation: false));
        });

        testWidgets('first_run', (tester) async {
          await setViewport(tester);

          await tester.pumpWidget(_buildHomeScreen(themeMode: ThemeMode.light));
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(Scaffold),
            matchesGoldenFile('$_goldenDir/$deviceName/raw/first_run.png'),
          );
        });

        testWidgets('first_run_dark', (tester) async {
          await setViewport(tester);

          await tester.pumpWidget(_buildHomeScreen(themeMode: ThemeMode.dark));
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(Scaffold),
            matchesGoldenFile('$_goldenDir/$deviceName/raw/first_run_dark.png'),
          );
        });
      });

      group('empty_states', () {
        setUp(() async {
          await Hive.box<ListModel>(StorageService.listsBoxName).clear();
          await Hive.box<Settings>('settings_db_golden').put(
            'app_settings',
            Settings(fabAnimation: false, onboardingDismissed: true),
          );
        });

        testWidgets('home_empty', (tester) async {
          await setViewport(tester);

          await _pumpHomeScreen(tester, ThemeMode.light);

          await expectLater(
            find.byType(Scaffold),
            matchesGoldenFile('$_goldenDir/$deviceName/raw/home_empty.png'),
          );
        });

        testWidgets('home_empty_dark', (tester) async {
          await setViewport(tester);

          await _pumpHomeScreen(tester, ThemeMode.dark);

          await expectLater(
            find.byType(Scaffold),
            matchesGoldenFile(
              '$_goldenDir/$deviceName/raw/home_empty_dark.png',
            ),
          );
        });

        testWidgets('detail_empty', (tester) async {
          await setViewport(tester);
          await tester.runAsync(
            () => Hive.box<ListModel>(
              StorageService.listsBoxName,
            ).put('Blank', ListModel(name: 'Blank', order: 0)),
          );

          await tester.pumpWidget(
            MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const DetailScreen(listTitle: 'Blank'),
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(DetailScreen),
            matchesGoldenFile('$_goldenDir/$deviceName/raw/detail_empty.png'),
          );
        });

        testWidgets('detail_empty_dark', (tester) async {
          await setViewport(tester);
          await tester.runAsync(
            () => Hive.box<ListModel>(
              StorageService.listsBoxName,
            ).put('Blank', ListModel(name: 'Blank', order: 0)),
          );

          await tester.pumpWidget(
            MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: ThemeMode.dark,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const DetailScreen(listTitle: 'Blank'),
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(DetailScreen),
            matchesGoldenFile(
              '$_goldenDir/$deviceName/raw/detail_empty_dark.png',
            ),
          );
        });

        testWidgets('detail_no_results', (tester) async {
          await setViewport(tester);
          await tester.runAsync(
            () => Hive.box<ListModel>(StorageService.listsBoxName).put(
              'Groceries',
              ListModel(
                name: 'Groceries',
                order: 0,
                items: [
                  TodoItem(text: 'Milk'),
                  TodoItem(text: 'Bread'),
                ],
              ),
            ),
          );

          await tester.pumpWidget(
            MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const DetailScreen(listTitle: 'Groceries'),
            ),
          );
          await tester.pumpAndSettle();
          await tester.enterText(find.byKey(const Key('searchField')), 'zzz');
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(DetailScreen),
            matchesGoldenFile(
              '$_goldenDir/$deviceName/raw/detail_no_results.png',
            ),
          );
        });

        testWidgets('detail_no_results_dark', (tester) async {
          await setViewport(tester);
          await tester.runAsync(
            () => Hive.box<ListModel>(StorageService.listsBoxName).put(
              'Groceries',
              ListModel(
                name: 'Groceries',
                order: 0,
                items: [
                  TodoItem(text: 'Milk'),
                  TodoItem(text: 'Bread'),
                ],
              ),
            ),
          );

          await tester.pumpWidget(
            MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: ThemeMode.dark,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const DetailScreen(listTitle: 'Groceries'),
            ),
          );
          await tester.pumpAndSettle();
          await tester.enterText(find.byKey(const Key('searchField')), 'zzz');
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(DetailScreen),
            matchesGoldenFile(
              '$_goldenDir/$deviceName/raw/detail_no_results_dark.png',
            ),
          );
        });
      });

      testWidgets('detail', (tester) async {
        await setViewport(tester);

        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const DetailScreen(listTitle: 'Groceries'),
          ),
        );
        await tester.pumpAndSettle();

        await expectLater(
          find.byType(DetailScreen),
          matchesGoldenFile('$_goldenDir/$deviceName/raw/detail.png'),
        );
      });

      testWidgets('detail_dark', (tester) async {
        await setViewport(tester);

        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: ThemeMode.dark,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const DetailScreen(listTitle: 'Groceries'),
          ),
        );
        await tester.pumpAndSettle();

        await expectLater(
          find.byType(DetailScreen),
          matchesGoldenFile('$_goldenDir/$deviceName/raw/detail_dark.png'),
        );
      });

      Future<void> pumpStore({
        required WidgetTester tester,
        required Widget child,
        required List<Color> gradientColors,
        required String label,
        String bottomTagline = '',
      }) async {
        await setViewport(tester);
        await tester.pumpWidget(
          StoreFrame(
            gradientColors: gradientColors,
            tagline: _storeTagline,
            bottomTagline: bottomTagline,
            child: child,
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        await expectLater(
          find.byType(StoreFrame),
          matchesGoldenFile('$_goldenDir/$deviceName/store/$label.png'),
        );
      }

      testWidgets('store_home_screen', (tester) async {
        await pumpStore(
          tester: tester,
          label: 'home_screen',
          gradientColors: _homeScreenGradient,
          bottomTagline: 'Organize Your Life',
          child: _buildHomeScreen(themeMode: ThemeMode.light),
        );
      });

      testWidgets('store_home_screen_dark', (tester) async {
        await pumpStore(
          tester: tester,
          label: 'home_screen_dark',
          gradientColors: _homeScreenDarkGradient,
          bottomTagline: 'Stay on Track',
          child: _buildHomeScreen(themeMode: ThemeMode.dark),
        );
      });

      testWidgets('store_detail', (tester) async {
        await pumpStore(
          tester: tester,
          label: 'detail',
          gradientColors: _detailGradient,
          bottomTagline: 'Check Off Your Tasks',
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const DetailScreen(listTitle: 'Groceries'),
          ),
        );
      });

      testWidgets('store_detail_dark', (tester) async {
        await pumpStore(
          tester: tester,
          label: 'detail_dark',
          gradientColors: _detailDarkGradient,
          bottomTagline: 'Get Things Done',
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: ThemeMode.dark,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const DetailScreen(listTitle: 'Groceries'),
          ),
        );
      });
    });
  }
}
