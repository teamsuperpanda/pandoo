import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/hive_fixtures.dart';
import '../helpers/widget_wrapper.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory hiveDir;

  setUp(() async {
    hiveDir = Directory.systemTemp.createTempSync('pandoo_banner_test_');
    Hive.init(hiveDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ListModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TodoItemAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(SettingsAdapter());
    }
    if (!Hive.isAdapterRegistered(100)) {
      Hive.registerAdapter(ThemeModeAdapter());
    }
    if (!Hive.isAdapterRegistered(101)) {
      Hive.registerAdapter(LocaleAdapter());
    }
    if (!Hive.isAdapterRegistered(61)) {
      Hive.registerAdapter(CorruptRecordAdapter());
    }

    final lists = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await lists.putAll({
      'Good': ListModel(name: 'Good', order: 0),
      'Broken': const CorruptRecord('raw-export-marker'),
    });
    await lists.close();

    await StorageService().init(testPath: hiveDir.path);
    await SettingsService().init();
  });

  tearDown(() async {
    await Hive.close();
    hiveDir.deleteSync(recursive: true);
  });

  testWidgets('shows the unreadable count and exports the raw bytes', (
    tester,
  ) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    String? clipboard;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        clipboard = (call.arguments as Map)['text'] as String;
      }
      return null;
    });

    await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
    await tester.pump();

    expect(find.text('1 item could not be read'), findsOneWidget);
    expect(find.text('Good'), findsOneWidget);

    await tester.runAsync(() async {
      await tester.tap(find.text('Export raw data'));
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(clipboard, isNotNull);
    expect(
      latin1.decode(base64Decode(clipboard!)),
      contains('raw-export-marker'),
    );
    expect(find.text('Raw data copied'), findsOneWidget);
    expect(find.text('1 item could not be read'), findsNothing);
  });

  testWidgets(
    'shows a failure snackbar and keeps the banner when export fails',
    (tester) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          throw PlatformException(code: 'too-large');
        }
        return null;
      });

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pump();

      await tester.tap(find.text('Export raw data'));
      await tester.pump();
      await tester.pump();

      expect(
        find.text('Could not copy the raw data. Try again.'),
        findsOneWidget,
      );
      expect(find.text('1 item could not be read'), findsOneWidget);
    },
  );
}
