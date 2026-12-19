import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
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
    // HomeScreen dismisses onboarding on open when a library exists, which
    // writes settings outside a pump and stalls the teardown close.
    await SettingsService().setOnboardingDismissed(true);
  });

  tearDown(() async {
    await Hive.close();
    hiveDir.deleteSync(recursive: true);
  });

  File? exportFile() {
    for (final file in hiveDir.listSync().whereType<File>()) {
      if (file.uri.pathSegments.last.startsWith('pandoo-unreadable')) {
        return file;
      }
    }
    return null;
  }

  List<File> quarantineCopies() => hiveDir
      .listSync()
      .whereType<File>()
      .where((file) => file.path.contains('lists.hive.quarantine-'))
      .toList();

  /// Taps Export inside a real async zone and waits for its real file I/O to
  /// finish, then pumps so the queued UI continuation (snackbar) is built.
  /// Polling the side effect avoids fixed delays that flaked on loaded runners.
  Future<void> exportAndWait(
    WidgetTester tester, {
    required Future<void> Function() tap,
    required bool Function() done,
  }) async {
    await tester.runAsync(() async {
      await tap();
      final deadline = DateTime.now().add(const Duration(seconds: 5));
      while (!done()) {
        if (DateTime.now().isAfter(deadline)) {
          fail('Timed out waiting for the raw-data export to finish');
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pump();
    await tester.pump();
  }

  testWidgets('shows the unreadable count and exports the raw bytes', (
    tester,
  ) async {
    var shared = false;
    await tester.pumpWidget(
      wrapWithMaterialApp(
        HomeScreen(
          shareRawData: (file) async {
            expect(file.existsSync(), isTrue);
            shared = true;
          },
        ),
      ),
    );
    await tester.pump();

    expect(find.text('1 item could not be read'), findsOneWidget);
    expect(find.text('Good'), findsOneWidget);

    await exportAndWait(
      tester,
      tap: () => tester.tap(find.text('Export raw data')),
      done: () => shared && exportFile() != null && quarantineCopies().isEmpty,
    );

    final exported = exportFile();
    expect(exported, isNotNull);
    expect(
      String.fromCharCodes(exported!.readAsBytesSync()),
      contains('raw-export-marker'),
    );
    expect(find.textContaining('Raw data saved to'), findsOneWidget);
    expect(find.textContaining(hiveDir.path), findsOneWidget);
    expect(find.text('1 item could not be read'), findsNothing);
    // The quarantined plaintext copy is deleted once the export succeeds.
    expect(quarantineCopies(), isEmpty);
  });

  testWidgets('a second export tap while the first is pending is ignored', (
    tester,
  ) async {
    var exports = 0;
    var shared = false;
    await tester.pumpWidget(
      wrapWithMaterialApp(
        HomeScreen(
          exportRawData: () {
            exports++;
            return StorageService().exportUnreadableRawData();
          },
          shareRawData: (file) async => shared = true,
        ),
      ),
    );
    await tester.pump();

    await exportAndWait(
      tester,
      tap: () async {
        await tester.tap(find.text('Export raw data'));
        await tester.tap(find.text('Export raw data'));
      },
      done: () => shared && exports == 1,
    );

    expect(exports, 1);
    expect(find.textContaining('Raw data saved to'), findsOneWidget);
    expect(find.text('Could not save the raw data. Try again.'), findsNothing);
  });

  testWidgets(
    'shows a failure snackbar and keeps the banner when export fails',
    (tester) async {
      // The quarantine file disappearing between renders makes the read throw.
      quarantineCopies().forEach((file) => file.deleteSync());
      var attempted = false;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          HomeScreen(
            exportRawData: () async {
              try {
                return await StorageService().exportUnreadableRawData();
              } finally {
                attempted = true;
              }
            },
            shareRawData: (file) async {},
          ),
        ),
      );
      await tester.pump();

      await exportAndWait(
        tester,
        tap: () => tester.tap(find.text('Export raw data')),
        done: () => attempted,
      );

      expect(
        find.text('Could not save the raw data. Try again.'),
        findsOneWidget,
      );
      expect(find.text('1 item could not be read'), findsOneWidget);
      expect(exportFile(), isNull);
    },
  );
}
