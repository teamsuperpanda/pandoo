import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/core/theme/theme_controller.dart';
import 'package:pandoo/dialog/settings.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/screens/archive_screen.dart';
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

/// Fixed storage figure so the golden does not follow the seed box size.
int _fixedStorageUsage() => 1536;

Widget _buildSettingsScreen({required ThemeMode themeMode}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    themeMode: themeMode,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const SettingsScreen(storageUsage: _fixedStorageUsage),
  );
}

Future<void> _pumpSettingsScreen(
  WidgetTester tester,
  ThemeMode themeMode,
) async {
  _usePlatformBrightness(tester, themeMode);
  await tester.pumpWidget(_buildSettingsScreen(themeMode: themeMode));
  await tester.pumpAndSettle();
}

/// Waits for the panda asset to decode before capturing, so the golden does
/// not depend on whether an earlier test already warmed the image cache.
void _usePlatformBrightness(WidgetTester tester, ThemeMode themeMode) {
  tester.platformDispatcher.platformBrightnessTestValue =
      themeMode == ThemeMode.dark ? Brightness.dark : Brightness.light;
  addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
}

Future<void> _pumpHomeScreen(WidgetTester tester, ThemeMode themeMode) async {
  _usePlatformBrightness(tester, themeMode);
  await tester.pumpWidget(_buildHomeScreen(themeMode: themeMode));
  await tester.runAsync(
    () => precacheImage(
      const AssetImage('assets/images/icon/icon.png'),
      tester.element(find.byType(Scaffold)),
    ),
  );
  await tester.pumpAndSettle();
}

Widget _buildDetailScreen({
  required String listTitle,
  required ThemeMode themeMode,
}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    themeMode: themeMode,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: DetailScreen(listTitle: listTitle),
  );
}

Widget _buildArchiveScreen({
  required String listTitle,
  required ThemeMode themeMode,
}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    themeMode: themeMode,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: ArchiveScreen(listTitle: listTitle),
  );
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

/// A list longer than one screen whose entries wrap, so the detail goldens
/// catch overflow and truncation as well as empty states.
List<TodoItem> _longListItems() => [
  TodoItem(
    text:
        'Draft the keynote outline for the spring launch and send it to '
        'the whole leadership team before Friday afternoon',
    priorityIndex: ItemPriority.high.index,
    tags: const ['work', 'launch'],
    note: 'Cover the roadmap, the pricing change and the migration window.',
  ),
  TodoItem(
    text:
        'Review the storage migration plan with support and write the '
        'customer facing FAQ, including what happens to archived lists',
    priorityIndex: ItemPriority.medium.index,
    tags: const ['work'],
  ),
  TodoItem(
    text:
        'Book the venue, confirm the catering headcount and send the '
        'accessibility requirements to the events coordinator',
    tags: const ['work', 'travel'],
  ),
  TodoItem(
    text:
        'Renew the passport and check that the photo still meets the '
        'requirements for the next ten years of travel',
    tags: const ['travel', 'personal'],
  ),
  TodoItem(
    text:
        'Replace the kitchen filter, descale the kettle and order the '
        'replacement seal for the fridge door',
    tags: const ['home'],
    isCompleted: true,
  ),
  TodoItem(
    text:
        'Walk the dog twice a day for the whole week while the neighbours '
        'are away and send them a photo every evening',
    tags: const ['home'],
  ),
  TodoItem(
    text:
        'Write the quarterly report and reconcile every line against the '
        'ledger before the finance review on Monday',
    priorityIndex: ItemPriority.high.index,
    tags: const ['work'],
  ),
  TodoItem(
    text:
        'Compare three quotes for the roof repair and ask each contractor '
        'what the guarantee covers when the leak returns',
    tags: const ['home'],
  ),
  TodoItem(
    text:
        'Read the last four chapters of the design book and note the '
        'arguments worth bringing to the architecture review',
    tags: const ['reading'],
  ),
  TodoItem(
    text:
        'Plan the birthday dinner, confirm every dietary requirement and '
        'send the address to everyone who replied',
    tags: const ['personal'],
  ),
  TodoItem(
    text:
        'Cancel the unused subscriptions and move the annual payment to '
        'the card that expires next year',
    tags: const ['personal', 'home'],
    isCompleted: true,
  ),
  TodoItem(
    text:
        'Rework the onboarding copy so the first run explains what a list '
        'is, why nothing is uploaded and how backups work',
    priorityIndex: ItemPriority.medium.index,
    tags: const ['work', 'launch'],
    note: 'Keep every sentence short enough for the compact phone layout.',
  ),
  TodoItem(
    text:
        'Test the export on a device that has never opened the app and '
        'confirm the import puts every list back in the same order',
    tags: const ['work'],
  ),
  TodoItem(
    text:
        'Schedule the dentist, the optician and the annual checkup for the '
        'same week so the commute only happens once',
    tags: const ['personal'],
  ),
  TodoItem(
    text:
        'Sort the old photographs into albums and label the ones from the '
        'trip so nobody has to guess who is in them',
    tags: const ['home'],
  ),
  TodoItem(
    text:
        'Update the emergency contacts and check that the spare keys are '
        'still with the neighbours who agreed to hold them',
    tags: const ['home', 'personal'],
  ),
  TodoItem(
    text:
        'Review the pull request that changes the reminder window and '
        'leave notes on the edge cases around the sixty four slot limit',
    priorityIndex: ItemPriority.high.index,
    tags: const ['work'],
  ),
  TodoItem(
    text:
        'Buy a present for the colleagues who are leaving at the end of '
        'the month and collect the card signatures',
    tags: const ['work'],
    isCompleted: true,
  ),
  TodoItem(
    text:
        'Take the bike in for a service and ask them to check the brakes '
        'before the long ride next weekend',
    tags: const ['travel'],
  ),
  TodoItem(
    text:
        'Archive the old projects, keep the two that still have open '
        'issues and write down why the rest can go',
    tags: const ['work'],
  ),
  TodoItem(
    text:
        'Water the plants every other morning and move the ones by the '
        'window out of the direct afternoon sun',
    tags: const ['home'],
  ),
  TodoItem(
    text:
        'Prepare the tax documents, scan the receipts and file everything '
        'in the folder the accountant asked for',
    priorityIndex: ItemPriority.medium.index,
    tags: const ['personal'],
  ),
  TodoItem(
    text:
        'Call the landlord about the heating and agree a time when someone '
        'can be at home to let the engineer in',
    tags: const ['home'],
  ),
  TodoItem(
    text:
        'Finish the reading list for the quarter and pick a shorter book '
        'so the next one is easier to complete',
    tags: const ['reading'],
    isCompleted: true,
  ),
];

void main() {
  Directory? hiveDir;

  setUp(() => ThemeController().resetForTest());
  tearDown(() => ThemeController().resetForTest());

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

        _usePlatformBrightness(tester, ThemeMode.light);
        await tester.pumpWidget(_buildHomeScreen(themeMode: ThemeMode.light));
        await tester.pumpAndSettle();

        await expectLater(
          find.byType(Scaffold),
          matchesGoldenFile('$_goldenDir/$deviceName/raw/home_screen.png'),
        );
      });

      testWidgets('home_screen_dark', (tester) async {
        await setViewport(tester);

        _usePlatformBrightness(tester, ThemeMode.dark);
        await tester.pumpWidget(_buildHomeScreen(themeMode: ThemeMode.dark));
        await tester.pumpAndSettle();

        await expectLater(
          find.byType(Scaffold),
          matchesGoldenFile('$_goldenDir/$deviceName/raw/home_screen_dark.png'),
        );
      });

      testWidgets('settings_screen', (tester) async {
        await setViewport(tester);

        await _pumpSettingsScreen(tester, ThemeMode.light);

        await expectLater(
          find.byType(SettingsScreen),
          matchesGoldenFile('$_goldenDir/$deviceName/raw/settings_screen.png'),
        );
      });

      testWidgets('settings_screen_dark', (tester) async {
        await setViewport(tester);

        await _pumpSettingsScreen(tester, ThemeMode.dark);

        await expectLater(
          find.byType(SettingsScreen),
          matchesGoldenFile(
            '$_goldenDir/$deviceName/raw/settings_screen_dark.png',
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

          _usePlatformBrightness(tester, ThemeMode.light);
          await tester.pumpWidget(
            RepaintBoundary(
              key: const Key('firstRunGolden'),
              child: _buildHomeScreen(themeMode: ThemeMode.light),
            ),
          );
          await tester.runAsync(
            () => precacheImage(
              const AssetImage('assets/images/icon/icon.png'),
              tester.element(find.byType(Scaffold)),
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byKey(const Key('firstRunGolden')),
            matchesGoldenFile('$_goldenDir/$deviceName/raw/first_run.png'),
          );
        });

        testWidgets('first_run_dark', (tester) async {
          await setViewport(tester);

          _usePlatformBrightness(tester, ThemeMode.dark);
          await tester.pumpWidget(
            RepaintBoundary(
              key: const Key('firstRunGolden'),
              child: _buildHomeScreen(themeMode: ThemeMode.dark),
            ),
          );
          await tester.runAsync(
            () => precacheImage(
              const AssetImage('assets/images/icon/icon.png'),
              tester.element(find.byType(Scaffold)),
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byKey(const Key('firstRunGolden')),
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

      group('archive', () {
        setUp(() async {
          await Hive.box<ListModel>(StorageService.listsBoxName).put(
            'Reading',
            ListModel(
              name: 'Reading',
              order: 3,
              items: [
                TodoItem(text: 'The Mythical Man-Month', isArchived: true),
                TodoItem(
                  text: 'Designing Data-Intensive Applications',
                  isArchived: true,
                ),
                TodoItem(
                  text: 'A Philosophy of Software Design',
                  isArchived: true,
                ),
                TodoItem(text: 'Refactoring', isArchived: true),
                TodoItem(text: 'The Practice of Programming', isArchived: true),
                TodoItem(
                  text: 'Working Effectively with Legacy Code',
                  isArchived: true,
                ),
                TodoItem(text: 'The Pragmatic Programmer'),
              ],
            ),
          );
        });

        testWidgets('archive', (tester) async {
          await setViewport(tester);

          await tester.pumpWidget(
            _buildArchiveScreen(
              listTitle: 'Reading',
              themeMode: ThemeMode.light,
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(ArchiveScreen),
            matchesGoldenFile('$_goldenDir/$deviceName/raw/archive.png'),
          );
        });

        testWidgets('archive_dark', (tester) async {
          await setViewport(tester);

          await tester.pumpWidget(
            _buildArchiveScreen(
              listTitle: 'Reading',
              themeMode: ThemeMode.dark,
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(ArchiveScreen),
            matchesGoldenFile('$_goldenDir/$deviceName/raw/archive_dark.png'),
          );
        });

        testWidgets('archive_empty', (tester) async {
          await setViewport(tester);

          await tester.pumpWidget(
            _buildArchiveScreen(
              listTitle: 'Workout',
              themeMode: ThemeMode.light,
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(ArchiveScreen),
            matchesGoldenFile('$_goldenDir/$deviceName/raw/archive_empty.png'),
          );
        });

        testWidgets('archive_empty_dark', (tester) async {
          await setViewport(tester);

          await tester.pumpWidget(
            _buildArchiveScreen(
              listTitle: 'Workout',
              themeMode: ThemeMode.dark,
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(ArchiveScreen),
            matchesGoldenFile(
              '$_goldenDir/$deviceName/raw/archive_empty_dark.png',
            ),
          );
        });
      });

      group('long_content', () {
        setUp(() async {
          await Hive.box<ListModel>(StorageService.listsBoxName).put(
            'Planning',
            ListModel(name: 'Planning', order: 0, items: _longListItems()),
          );
        });

        testWidgets('detail_many_items', (tester) async {
          await setViewport(tester);

          await tester.pumpWidget(
            _buildDetailScreen(
              listTitle: 'Planning',
              themeMode: ThemeMode.light,
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(DetailScreen),
            matchesGoldenFile(
              '$_goldenDir/$deviceName/raw/detail_many_items.png',
            ),
          );
        });

        testWidgets('detail_many_items_dark', (tester) async {
          await setViewport(tester);

          await tester.pumpWidget(
            _buildDetailScreen(
              listTitle: 'Planning',
              themeMode: ThemeMode.dark,
            ),
          );
          await tester.pumpAndSettle();

          await expectLater(
            find.byType(DetailScreen),
            matchesGoldenFile(
              '$_goldenDir/$deviceName/raw/detail_many_items_dark.png',
            ),
          );
        });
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
        _usePlatformBrightness(tester, ThemeMode.light);
        await pumpStore(
          tester: tester,
          label: 'home_screen',
          gradientColors: _homeScreenGradient,
          bottomTagline: 'Organize Your Life',
          child: _buildHomeScreen(themeMode: ThemeMode.light),
        );
      });

      testWidgets('store_home_screen_dark', (tester) async {
        _usePlatformBrightness(tester, ThemeMode.dark);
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
