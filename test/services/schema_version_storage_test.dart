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

  test('a due date survives a reopen and the schema advances from 3', () async {
    final storage = StorageService();
    await storage.addList('Dated');
    await storage.addItemToList('Dated', 'Milk');
    final id = storage.getList('Dated')!.items.single.id;
    await storage.setItemDueDate(
      'Dated',
      id,
      DateTime(2026, 12, 9, 14, 30),
      hasTime: true,
    );
    await storage.close();

    final meta = await Hive.openBox<dynamic>(StorageService.metaBoxName);
    await meta.put('schema_version', 3);
    await meta.close();

    await StorageService().init(testPath: hiveDir!.path);

    final item = StorageService().getList('Dated')!.items.single;
    expect(item.dueDate, DateTime(2026, 12, 9, 14, 30));
    expect(item.hasDueTime, isTrue);
    expect(StorageService().schemaVersion, currentSchemaVersion);
  });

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

  test('a repeat survives a reopen and the schema advances from 10', () async {
    final storage = StorageService();
    await storage.addList('Chores');
    await storage.addItemToList('Chores', 'Water the plants');
    final id = storage.getList('Chores')!.items.single.id;
    await storage.setItemRecurrence(
      'Chores',
      id,
      RecurrenceFrequency.weekly,
      interval: 2,
    );
    await storage.close();

    final meta = await Hive.openBox<dynamic>(StorageService.metaBoxName);
    await meta.put('schema_version', 10);
    await meta.close();

    await StorageService().init(testPath: hiveDir!.path);

    final item = StorageService().getList('Chores')!.items.single;
    expect(item.recurrence, RecurrenceFrequency.weekly);
    expect(item.recurrenceInterval, 2);
    expect(StorageService().schemaVersion, currentSchemaVersion);
  });
}
