import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/schema_migration.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/test_helpers.dart';

void main() {
  Directory? hiveDir;

  setUpAll(() async {
    hiveDir = await initializeHiveForTesting();
  });

  tearDownAll(() async {
    await Hive.close();
    hiveDir?.deleteSync(recursive: true);
  });

  test('writes the current schema version at init', () {
    expect(StorageService().schemaVersion, currentSchemaVersion);
  });

  test('re-opening keeps the schema version', () async {
    await StorageService().close();
    await StorageService().init(testPath: hiveDir!.path);
    expect(StorageService().schemaVersion, currentSchemaVersion);
  });

  test('remembers the legacy item reminder sweep across a reopen', () async {
    expect(StorageService().legacyItemRemindersSwept, isFalse);
    await StorageService().markLegacyItemRemindersSwept();
    await StorageService().close();
    await StorageService().init(testPath: hiveDir!.path);

    expect(StorageService().legacyItemRemindersSwept, isTrue);
  });

  test(
    'a list due date survives a reopen and the schema advances from 3',
    () async {
      final storage = StorageService();
      await storage.addList('Dated');
      await storage.setListDueDate(
        'Dated',
        DateTime(2026, 12, 9, 14, 30),
        hasTime: true,
      );
      await storage.close();

      final meta = await Hive.openBox<dynamic>(StorageService.metaBoxName);
      await meta.put('schema_version', 3);
      await meta.close();

      await StorageService().init(testPath: hiveDir!.path);

      final list = StorageService().getList('Dated')!;
      expect(list.dueDate, DateTime(2026, 12, 9, 14, 30));
      expect(list.hasDueTime, isTrue);
      expect(StorageService().schemaVersion, currentSchemaVersion);
    },
  );

  test(
    'a list due date survives a reopen and the schema advances from 15',
    () async {
      final storage = StorageService();
      await storage.addList('Dated later');
      await storage.setListDueDate(
        'Dated later',
        DateTime(2026, 12, 10, 8, 15),
        hasTime: true,
      );
      await storage.close();

      final meta = await Hive.openBox<dynamic>(StorageService.metaBoxName);
      await meta.put('schema_version', 15);
      await meta.close();

      await StorageService().init(testPath: hiveDir!.path);

      final list = StorageService().getList('Dated later')!;
      expect(list.dueDate, DateTime(2026, 12, 10, 8, 15));
      expect(list.hasDueTime, isTrue);
      expect(StorageService().schemaVersion, currentSchemaVersion);
    },
  );

  test(
    'a list colour survives a reopen and the schema advances from 16',
    () async {
      final storage = StorageService();
      await storage.addList('Coloured');
      await storage.setListColor('Coloured', 0xFF2196F3);
      await storage.close();

      final meta = await Hive.openBox<dynamic>(StorageService.metaBoxName);
      await meta.put('schema_version', 16);
      await meta.close();

      await StorageService().init(testPath: hiveDir!.path);

      final list = StorageService().getList('Coloured')!;
      expect(list.color, 0xFF2196F3);
      expect(StorageService().schemaVersion, currentSchemaVersion);
    },
  );

  test('a priority survives a reopen and the schema advances from 4', () async {
    final storage = StorageService();
    await storage.addList('Urgent');
    await storage.addItemToList('Urgent', 'Milk');
    final id = storage.getList('Urgent')!.items.single.id;
    await storage.setItemPriority('Urgent', id, ItemPriority.high);
    await storage.close();

    final meta = await Hive.openBox<dynamic>(StorageService.metaBoxName);
    await meta.put('schema_version', 4);
    await meta.close();

    await StorageService().init(testPath: hiveDir!.path);

    final item = StorageService().getList('Urgent')!.items.single;
    expect(item.priority, ItemPriority.high);
    expect(StorageService().schemaVersion, currentSchemaVersion);
  });

  test('a note survives a reopen and the schema advances from 5', () async {
    final storage = StorageService();
    await storage.addList('Noted');
    await storage.addItemToList('Noted', 'Milk');
    final id = storage.getList('Noted')!.items.single.id;
    await storage.setItemNote('Noted', id, 'two\nlines');
    await storage.close();

    final meta = await Hive.openBox<dynamic>(StorageService.metaBoxName);
    await meta.put('schema_version', 5);
    await meta.close();

    await StorageService().init(testPath: hiveDir!.path);

    final item = StorageService().getList('Noted')!.items.single;
    expect(item.note, 'two\nlines');
    expect(StorageService().schemaVersion, currentSchemaVersion);
  });
}
