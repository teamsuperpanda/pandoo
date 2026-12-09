import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/schema_migration.dart';
import 'package:pandoo/services/storage_service.dart';

/// Reads a box written by `hive` 2.2.3 under list-name keys and proves it
/// reaches the current schema intact.
///
/// The fixture under `test/fixtures/hive_v2/` was produced by the pre-migration
/// packages (hive 2.2.3, the committed adapters) from the two lists below, so
/// it is real v2 name-keyed on-disk data rather than bytes rebuilt by the new
/// code. Opening it exercises the version 3 migration that rewrites the keys.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final completedAt = DateTime.utc(2026, 1, 2, 3, 4, 5);
  late Directory hiveDir;

  setUp(() async {
    hiveDir = Directory.systemTemp.createTempSync('pandoo_hive_v2_');
    for (final name in ['lists.hive', 'meta.hive']) {
      File('test/fixtures/hive_v2/$name').copySync('${hiveDir.path}/$name');
    }
    await StorageService().init(testPath: hiveDir.path);
  });

  tearDown(() async {
    await Hive.close();
    hiveDir.deleteSync(recursive: true);
  });

  test('a hive 2 box loads through hive_ce without a quarantine', () async {
    final storage = StorageService();

    expect(storage.entireBoxUnreadable, isFalse);
    expect(storage.unreadableRecordCount, 0);
    expect(
      hiveDir.listSync().whereType<File>().where(
        (file) => file.path.contains('.quarantine-'),
      ),
      isEmpty,
    );

    final lists = storage.getAllLists();
    expect(lists.map((list) => list.name), ['Groceries', 'Work']);

    final groceries = lists.first;
    expect(groceries.pinned, isTrue);
    expect(groceries.order, 0);
    expect(groceries.items, hasLength(2));
    expect(groceries.items[0].text, 'Milk');
    expect(groceries.items[0].id, 'item-1');
    expect(groceries.items[0].isCompleted, isTrue);
    expect(groceries.items[0].completedAt, completedAt);
    expect(groceries.items[0].isArchived, isTrue);
    expect(groceries.items[1].text, 'Bread');
    expect(groceries.items[1].completedAt, isNull);
    expect(groceries.items[1].isArchived, isFalse);

    expect(lists.last.items.single.text, 'Ship hive_ce');
  });

  test('the name keys are rewritten to stable ids', () async {
    final box = Hive.box<ListModel>(StorageService.listsBoxName);

    expect(StorageService().schemaVersion, currentSchemaVersion);
    for (final key in box.keys) {
      final list = box.get(key)!;
      expect(key, list.id);
      expect(list.id, startsWith('list_'));
    }
    expect(box.length, 2);
    expect(StorageService().getList('Work'), isNotNull);
  });

  test('running the migration twice changes nothing', () async {
    final box = Hive.box<ListModel>(StorageService.listsBoxName);
    final ids = {for (final list in box.values) list.name: list.id};

    await migrateListsToIdKeys(box);

    expect({for (final list in box.values) list.name: list.id}, ids);
    expect(box.length, 2);
  });

  test('a name key left behind a stored version 3 is repaired', () async {
    final box = Hive.box<ListModel>(StorageService.listsBoxName);
    await box.put('Extra', ListModel(name: 'Extra', order: 2));
    expect(box.keys, contains('Extra'));

    // No version advance here: the stored version is already current, so only
    // the key-shape pass can fix the leftover record.
    await StorageService().init(testPath: hiveDir.path);

    final reopened = Hive.box<ListModel>(StorageService.listsBoxName);
    expect(reopened.keys, isNot(contains('Extra')));
    expect(reopened.length, 3);
    expect(StorageService().getList('Extra'), isNotNull);
  });

  test('an interrupted conversion converges on the next run', () async {
    // The first delete fails, exactly as a crash or write error between the
    // id-keyed put and the name-key delete would leave the box.
    final box = _InterruptOnceBox({
      'Groceries': ListModel(name: 'Groceries', order: 0),
      'Work': ListModel(name: 'Work', order: 1),
    });

    await expectLater(migrateListsToIdKeys(box), throwsStateError);
    // Two lists, but one of them is under both keys until the retry.
    expect(box.entries, hasLength(3));

    await migrateListsToIdKeys(box);

    expect(box.entries, hasLength(2));
    expect(
      {for (final list in box.entries.values) list.name},
      {'Groceries', 'Work'},
    );
    for (final key in box.entries.keys) {
      expect(key, box.entries[key]!.id);
    }
  });

  test('a record that cannot be converted keeps the version behind', () async {
    final box = _InterruptOnceBox({
      'Groceries': ListModel(name: 'Groceries', order: 0),
    });
    final persisted = <int>[];

    await expectLater(
      runSchemaMigrations(
        fromVersion: 2,
        targetVersion: 3,
        migrations: {3: () => migrateListsToIdKeys(box)},
        persistVersion: (version) async => persisted.add(version),
      ),
      throwsStateError,
    );

    expect(persisted, isEmpty);
  });

  test('renaming keeps the id and the record count', () async {
    final storage = StorageService();
    final before = storage.getList('Work')!;

    expect(
      await storage.renameList('Work', 'Work renamed'),
      isA<StorageSuccess>(),
    );

    final after = storage.getList('Work renamed')!;
    expect(after.id, before.id);
    expect(Hive.box<ListModel>(StorageService.listsBoxName).length, 2);
    expect(after.items.single.text, 'Ship hive_ce');
  });

  test('hive_ce writes a box that reads back the same', () async {
    final storage = StorageService();
    await storage.addList('Errands');
    await storage.renameList('Work', 'Work renamed');

    await Hive.close();
    await StorageService().init(testPath: hiveDir.path);

    final reopened = StorageService().getAllLists();
    expect(
      reopened.map((list) => list.name),
      containsAll(['Groceries', 'Work renamed', 'Errands']),
    );
    final groceries = reopened.firstWhere((list) => list.name == 'Groceries');
    expect(groceries.items, hasLength(2));
    expect(groceries.items.first.completedAt, completedAt);
    expect(groceries.items.first.isArchived, isTrue);
  });
}

/// In-memory box whose first `delete` throws, which is what a crash or a write
/// failure between the id-keyed put and the name-key delete looks like.
class _InterruptOnceBox extends Mock implements Box<ListModel> {
  _InterruptOnceBox(Map<String, ListModel> initial) : entries = {...initial};

  final Map<dynamic, ListModel> entries;
  bool _failNextDelete = true;

  @override
  Iterable<dynamic> get keys => entries.keys;

  @override
  ListModel? get(dynamic key, {ListModel? defaultValue}) => entries[key];

  @override
  Future<void> put(dynamic key, ListModel value) async {
    entries[key] = value;
  }

  @override
  Future<void> delete(dynamic key) async {
    if (_failNextDelete) {
      _failNextDelete = false;
      throw StateError('simulated write failure');
    }
    entries.remove(key);
  }
}
