import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/schema_migration.dart';

import '../widgets/helpers/mock_box.dart';

void main() {
  test('walks versions in order and persists each one', () async {
    final order = <int>[];
    final persisted = <int>[];

    final reached = await runSchemaMigrations(
      fromVersion: 0,
      targetVersion: 3,
      migrations: {
        1: () async => order.add(1),
        2: () async => order.add(2),
        3: () async => order.add(3),
      },
      persistVersion: (version) async => persisted.add(version),
    );

    expect(reached, 3);
    expect(order, [1, 2, 3]);
    expect(persisted, [1, 2, 3]);
  });

  test('is idempotent when already at the target version', () async {
    var calls = 0;

    final reached = await runSchemaMigrations(
      fromVersion: 3,
      targetVersion: 3,
      migrations: {3: () async => calls++},
      persistVersion: (_) async => calls++,
    );

    expect(reached, 3);
    expect(calls, 0);
  });

  test('a failing migration does not advance the version', () async {
    final persisted = <int>[];

    await expectLater(
      runSchemaMigrations(
        fromVersion: 0,
        targetVersion: 2,
        migrations: {
          1: () async {},
          2: () async => throw StateError('migration failed'),
        },
        persistVersion: (version) async => persisted.add(version),
      ),
      throwsStateError,
    );

    expect(persisted, [1]);
  });

  test('refuses to run a missing version', () async {
    await expectLater(
      runSchemaMigrations(
        fromVersion: 0,
        targetVersion: 2,
        migrations: {1: () async {}},
        persistVersion: (_) async {},
      ),
      throwsStateError,
    );
  });

  test('does not downgrade a newer stored version', () async {
    final reached = await runSchemaMigrations(
      fromVersion: 5,
      targetVersion: 3,
      migrations: const {},
      persistVersion: (_) async => fail('must not persist'),
    );

    expect(reached, 5);
  });

  test('maps a migration for every version up to the current one', () {
    final migrations = buildSchemaMigrations(
      listsBox: () => throw UnimplementedError('no box needed here'),
    );

    expect(migrations.keys, [
      for (var version = 1; version <= currentSchemaVersion; version++) version,
    ]);
  });

  test(
    'the priority migration needs no box, because the field decodes empty',
    () async {
      final migrations = buildSchemaMigrations(
        listsBox: () => throw UnimplementedError('the field decodes as none'),
      );

      await migrations[5]!();
    },
  );

  test(
    'the note migration needs no box, because the field decodes empty',
    () async {
      final migrations = buildSchemaMigrations(
        listsBox: () => throw UnimplementedError('the field decodes as empty'),
      );

      await migrations[6]!();
    },
  );

  test(
    'the list style migration needs no box, because the fields decode empty',
    () async {
      final migrations = buildSchemaMigrations(
        listsBox: () =>
            throw UnimplementedError('the fields decode as the default look'),
      );

      await migrations[9]!();
    },
  );

  test(
    'the repeat migration needs no box, because the fields decode empty',
    () async {
      final migrations = buildSchemaMigrations(
        listsBox: () =>
            throw UnimplementedError('the fields decode as no repeat'),
      );

      await migrations[12]!();
    },
  );

  test('the theme retirement migration needs no box, because the adapter keeps '
      'the field', () async {
    final migrations = buildSchemaMigrations(
      listsBox: () =>
          throw UnimplementedError('the adapter keeps the legacy field'),
    );

    await migrations[13]!();
  });

  test(
    'the haptics migration needs no box, because the field decodes as enabled',
    () async {
      final migrations = buildSchemaMigrations(
        listsBox: () =>
            throw UnimplementedError('the field decodes as enabled'),
      );

      await migrations[14]!();
    },
  );

  test(
    'the subtask migration needs no box, because the field decodes as null',
    () async {
      final migrations = buildSchemaMigrations(
        listsBox: () => throw UnimplementedError('the field decodes as null'),
      );

      await migrations[10]!();
    },
  );

  test('walks 9 to 10 over a real box and keeps the subtask link', () async {
    final hiveDir = Directory.systemTemp.createTempSync('pandoo_schema_task_');
    addTearDown(() async {
      await Hive.close();
      hiveDir.deleteSync(recursive: true);
    });
    Hive.init(hiveDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ListModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TodoItemAdapter());
    }

    final box = await Hive.openBox<ListModel>('lists');
    final list = ListModel(
      id: 'list_chores',
      name: 'Chores',
      order: 0,
      items: [
        TodoItem(id: 'parent', text: 'Clean the flat'),
        TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent'),
      ],
    );
    await box.put(list.id, list);

    final persisted = <int>[];
    final reached = await runSchemaMigrations(
      fromVersion: 9,
      targetVersion: 10,
      migrations: buildSchemaMigrations(listsBox: () => box),
      persistVersion: (version) async => persisted.add(version),
    );

    expect(reached, 10);
    expect(persisted, [10]);
    await box.close();
    final read = (await Hive.openBox<ListModel>('lists')).values.single;
    expect(read.items[0].parentId, isNull);
    expect(read.items[1].parentId, 'parent');
  });

  test('walks 8 to 9 over a real box and keeps the list style', () async {
    final hiveDir = Directory.systemTemp.createTempSync('pandoo_schema_style_');
    addTearDown(() async {
      await Hive.close();
      hiveDir.deleteSync(recursive: true);
    });
    Hive.init(hiveDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ListModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TodoItemAdapter());
    }

    final box = await Hive.openBox<ListModel>('lists');
    final list = ListModel(
      id: 'list_styled',
      name: 'Styled',
      order: 0,
      icon: 'star',
      color: 0xFF2196F3,
    );
    await box.put(list.id, list);

    final persisted = <int>[];
    final reached = await runSchemaMigrations(
      fromVersion: 8,
      targetVersion: 9,
      migrations: buildSchemaMigrations(listsBox: () => box),
      persistVersion: (version) async => persisted.add(version),
    );

    expect(reached, 9);
    expect(persisted, [9]);
    final read = box.values.single;
    expect(read.icon, 'star');
    expect(read.color, 0xFF2196F3);
  });

  group('the order migration', () {
    test('numbers each list by its current insertion order', () async {
      final box = MockBox();
      await box.putList(
        ListModel(
          name: 'Groceries',
          order: 0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
            TodoItem(text: 'Eggs'),
          ],
        ),
      );
      final migrations = buildSchemaMigrations(listsBox: () => box);

      await migrations[7]!();

      final items = box.values.single.items;
      expect(items.map((item) => item.text), ['Milk', 'Bread', 'Eggs']);
      expect(items.map((item) => item.order), [0, 1, 2]);
    });

    test('is idempotent', () async {
      final box = MockBox();
      await box.putList(
        ListModel(
          name: 'Groceries',
          order: 0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );
      final migrations = buildSchemaMigrations(listsBox: () => box);

      await migrations[7]!();
      final first = box.values.single.items.map((item) => item.order).toList();
      await migrations[7]!();

      expect(box.values.single.items.map((item) => item.order), first);
    });

    test('walks 6 to 7 over a real box and reads the record back', () async {
      final hiveDir = Directory.systemTemp.createTempSync(
        'pandoo_schema_walk_',
      );
      addTearDown(() async {
        await Hive.close();
        hiveDir.deleteSync(recursive: true);
      });
      Hive.init(hiveDir.path);
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(ListModelAdapter());
      }
      if (!Hive.isAdapterRegistered(1)) {
        Hive.registerAdapter(TodoItemAdapter());
      }

      final box = await Hive.openBox<ListModel>('lists');
      final list = ListModel(
        id: 'list_groceries',
        name: 'Groceries',
        order: 0,
        items: [
          TodoItem(text: 'Milk'),
          TodoItem(text: 'Bread'),
        ],
      );
      await box.put(list.id, list);

      final persisted = <int>[];
      final reached = await runSchemaMigrations(
        fromVersion: 6,
        targetVersion: 7,
        migrations: buildSchemaMigrations(listsBox: () => box),
        persistVersion: (version) async => persisted.add(version),
      );

      expect(reached, 7);
      expect(persisted, [7]);

      await box.close();
      final reopened = await Hive.openBox<ListModel>('lists');
      final migrated = reopened.get(list.id)!;
      expect(migrated.items.map((item) => item.text), ['Milk', 'Bread']);
      expect(migrated.items.map((item) => item.order), [0, 1]);
    });
  });
}
