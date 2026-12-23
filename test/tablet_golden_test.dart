import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/core/theme/theme_controller.dart';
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

/// Tablets are the only layout that differs from a phone, so the landscape
/// goldens live in their own file and the portrait ones stay in
/// `pandoo_golden_test.dart`.
const _size = Size(1376, 1032);
const _dpr = 2.0;
const _device = 'ipad_13_landscape';
const _goldenDir = 'golden/$_device/raw';

Widget _app({required ThemeMode themeMode, required Widget home}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Pandoo',
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    themeMode: themeMode,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );
}

Future<void> _populate() async {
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
      items: [TodoItem(text: 'Clean Code')],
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

  setUp(_populate);

  void usePlatformBrightness(WidgetTester tester, ThemeMode themeMode) {
    tester.platformDispatcher.platformBrightnessTestValue =
        themeMode == ThemeMode.dark ? Brightness.dark : Brightness.light;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
  }

  void setViewport(WidgetTester tester) {
    tester.view.physicalSize = _size * _dpr;
    tester.view.devicePixelRatio = _dpr;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('two_pane_home', (tester) async {
    setViewport(tester);
    usePlatformBrightness(tester, ThemeMode.light);

    await tester.pumpWidget(
      _app(themeMode: ThemeMode.light, home: const HomeScreen()),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('$_goldenDir/two_pane_home.png'),
    );
  });

  testWidgets('two_pane_home_dark', (tester) async {
    setViewport(tester);
    usePlatformBrightness(tester, ThemeMode.dark);

    await tester.pumpWidget(
      _app(themeMode: ThemeMode.dark, home: const HomeScreen()),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('$_goldenDir/two_pane_home_dark.png'),
    );
  });

  testWidgets('two_pane_detail', (tester) async {
    setViewport(tester);
    usePlatformBrightness(tester, ThemeMode.light);

    await tester.pumpWidget(
      _app(themeMode: ThemeMode.light, home: const HomeScreen()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('0 of 3 completed').first);
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('$_goldenDir/two_pane_detail.png'),
    );
  });

  testWidgets('pushed_detail', (tester) async {
    setViewport(tester);

    await tester.pumpWidget(
      _app(
        themeMode: ThemeMode.light,
        home: const DetailScreen(listTitle: 'Groceries'),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(DetailScreen),
      matchesGoldenFile('$_goldenDir/pushed_detail.png'),
    );
  });
}
