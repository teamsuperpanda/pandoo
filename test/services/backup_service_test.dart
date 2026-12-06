import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/services/backup_service.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';

void main() {
  group('backup export', () {
    late Directory hiveDir;
    late Directory backupDir;

    setUpAll(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      hiveDir = Directory.systemTemp.createTempSync('pandoo_backup_hive_');
      backupDir = Directory.systemTemp.createTempSync('pandoo_backup_files_');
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
    });

    setUp(() async {
      await Hive.close();
      await Hive.deleteBoxFromDisk(StorageService.listsBoxName);
      await Hive.deleteBoxFromDisk(StorageService.metaBoxName);
      await Hive.deleteBoxFromDisk(SettingsService.boxName);

      final listsBox = await Hive.openBox<ListModel>(
        StorageService.listsBoxName,
      );
      await listsBox.putAll({
        'Groceries': ListModel(
          name: 'Groceries',
          order: 1,
          items: [
            TodoItem(id: 'item-milk', text: 'Milk'),
            TodoItem(id: 'item-bread', text: 'Bread', isCompleted: true),
          ],
        ),
        'Work': ListModel(
          name: 'Work',
          order: 0,
          pinned: true,
          items: [TodoItem(id: 'item-report', text: 'Write report')],
        ),
        'Travel': ListModel(name: 'Travel', order: 0),
      });
      await listsBox.close();

      final settingsBox = await Hive.openBox<Settings>(SettingsService.boxName);
      await settingsBox.put(
        'app_settings',
        Settings(
          locale: const Locale('es', 'ES'),
          theme: ThemeMode.dark,
          fabAnimation: false,
        ),
      );
      await settingsBox.close();
    });

    tearDownAll(() async {
      await Hive.close();
      hiveDir.deleteSync(recursive: true);
      backupDir.deleteSync(recursive: true);
    });

    Future<File> exportFromAppState() async {
      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);
      final settingsService = SettingsService();
      await settingsService.init();
      return await exportBackup(
        lists: storage.getAllLists(),
        settings: Settings(
          locale: settingsService.getLocale(),
          theme: settingsService.getThemeMode(),
          fabAnimation: settingsService.getFabAnimation(),
        ),
        directory: backupDir,
        now: DateTime(2026, 12, 6, 9, 30),
      );
    }

    test('round-trips lists, items, order, pin state and settings', () async {
      final exported = await exportFromAppState();
      final sourceLists = StorageService().getAllLists();
      final file = File('${backupDir.path}/pandoo-backup-2026-12-06.json');
      expect(exported.path, file.path);
      expect(file.existsSync(), isTrue);

      // Wipe the boxes so the parsed result can only come from the file.
      await Hive.close();
      await Hive.deleteBoxFromDisk(StorageService.listsBoxName);
      await Hive.deleteBoxFromDisk(SettingsService.boxName);

      final snapshot = parseBackup(await file.readAsString());

      expect(snapshot.schemaVersion, backupSchemaVersion);
      expect(snapshot.lists, hasLength(sourceLists.length));
      for (var i = 0; i < sourceLists.length; i++) {
        final expected = sourceLists[i];
        final actual = snapshot.lists[i];
        expect(actual.name, expected.name);
        expect(actual.order, expected.order);
        expect(actual.pinned, expected.pinned);
        expect(actual.items, expected.items);
      }
      expect(snapshot.settings.locale, const Locale('es', 'ES'));
      expect(snapshot.settings.theme, ThemeMode.dark);
      expect(snapshot.settings.fabAnimation, isFalse);
    }, timeout: const Timeout(Duration(seconds: 30)));

    test('document is versioned and carries every expected key', () async {
      final file = await exportFromAppState();
      final document =
          jsonDecode(await file.readAsString()) as Map<String, Object?>;

      expect(document['schemaVersion'], backupSchemaVersion);
      expect(DateTime.parse(document['exportedAt']! as String), isNotNull);
      expect(document.keys, containsAll(['schemaVersion', 'exportedAt']));

      final settings = document['settings']! as Map<String, Object?>;
      expect(settings.keys, containsAll(['locale', 'theme', 'fabAnimation']));

      final lists = document['lists']! as List<Object?>;
      expect(lists, hasLength(3));
      for (final entry in lists) {
        final list = entry! as Map<String, Object?>;
        expect(list.keys, containsAll(['name', 'order', 'pinned', 'items']));
        for (final itemEntry in list['items']! as List<Object?>) {
          final item = itemEntry! as Map<String, Object?>;
          expect(item.keys, containsAll(['id', 'text', 'isCompleted']));
        }
      }
    }, timeout: const Timeout(Duration(seconds: 30)));

    test('backupFileName includes the export date', () {
      expect(
        backupFileName(DateTime(2026, 1, 5, 23, 59)),
        'pandoo-backup-2026-01-05.json',
      );
    });

    test('parseBackup rejects malformed and newer documents', () {
      expect(
        () => parseBackup('{"lists": []}'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => parseBackup(
          '{"schemaVersion": ${backupSchemaVersion + 1}, '
          '"exportedAt": "2026-12-06T00:00:00.000Z", '
          '"settings": {"locale": null, "theme": "system", '
          '"fabAnimation": true}, "lists": []}',
        ),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
