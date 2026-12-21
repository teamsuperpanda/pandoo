import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/services/backup_service.dart';
import 'package:pandoo/services/schema_migration.dart';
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
      // Start every test with an empty backup directory so an earlier test's
      // file can never satisfy `existsSync()`.
      for (final entity in backupDir.listSync()) {
        entity.deleteSync(recursive: true);
      }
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
        'Travel': ListModel(
          name: 'Travel',
          order: 0,
          items: [
            TodoItem(
              id: 'item-old',
              text: 'Old trip',
              isCompleted: true,
              isArchived: true,
              completedAt: DateTime.utc(2026, 12, 2),
            ),
          ],
        ),
      });
      await listsBox.close();

      final settingsBox = await Hive.openBox<Settings>(SettingsService.boxName);
      await settingsBox.put(
        'app_settings',
        Settings(
          locale: const Locale('es', 'ES'),
          fabAnimation: false,
          accent: 'purple',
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
          fabAnimation: settingsService.getFabAnimation(),
          accent: settingsService.getAccent().name,
        ),
        directory: backupDir,
        now: DateTime(2026, 12, 6, 9, 30),
        hiveSchemaVersion: storage.schemaVersion ?? 0,
      );
    }

    test('round-trips lists, items, order, pin state and settings', () async {
      final exported = await exportFromAppState();
      final sourceLists = StorageService().getAllLists();
      // Guard the round trip below: an unopened box would make it loop zero
      // times and pass without comparing anything.
      expect(sourceLists, hasLength(3));
      final hiveVersion = StorageService().schemaVersion;
      final file = File('${backupDir.path}/pandoo-backup-2026-12-06.json');
      expect(exported.path, file.path);
      expect(file.existsSync(), isTrue);

      // Wipe the boxes so the parsed result can only come from the file.
      await Hive.close();
      await Hive.deleteBoxFromDisk(StorageService.listsBoxName);
      await Hive.deleteBoxFromDisk(SettingsService.boxName);

      final snapshot = parseBackup(await file.readAsString());

      expect(snapshot.schemaVersion, backupSchemaVersion);
      expect(snapshot.hiveSchemaVersion, hiveVersion);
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
      expect(snapshot.settings.fabAnimation, isFalse);
      expect(snapshot.settings.accent, 'purple');
    }, timeout: const Timeout(Duration(seconds: 30)));

    test('document is versioned and carries every expected key', () async {
      final file = await exportFromAppState();
      final document =
          jsonDecode(await file.readAsString()) as Map<String, Object?>;

      expect(document['schemaVersion'], backupSchemaVersion);
      expect(document['hiveSchemaVersion'], StorageService().schemaVersion);
      expect(DateTime.parse(document['exportedAt']! as String), isNotNull);
      expect(
        document.keys,
        containsAll(['schemaVersion', 'hiveSchemaVersion', 'exportedAt']),
      );

      final settings = document['settings']! as Map<String, Object?>;
      expect(settings.keys, containsAll(['locale', 'fabAnimation', 'accent']));
      expect(settings.containsKey('theme'), isFalse);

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

    test('round-trips a timed due date as a UTC instant', () {
      final due = DateTime(2026, 12, 9, 14, 30);
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Dated',
            order: 0,
            items: [
              TodoItem(text: 'Milk', dueDate: due, hasDueTime: true),
              TodoItem(text: 'Bread'),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: 4,
      );

      final exported =
          ((document['lists']! as List).single as Map)['items'] as List;
      expect((exported.first as Map)['dueDate'], due.toUtc().toIso8601String());
      expect((exported.first as Map)['hasDueTime'], isTrue);

      final parsed = parseBackup(jsonEncode(document));
      final items = parsed.lists.single.items;
      expect(items.first.dueDate, due.toUtc());
      expect(items.first.dueDate!.toLocal(), due);
      expect(items.first.hasDueTime, isTrue);
      expect(items.last.dueDate, isNull);
      expect(items.last.hasDueTime, isFalse);
    });

    test('round-trips a date-only due date as a calendar date', () {
      final due = DateTime(2026);
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Dated',
            order: 0,
            items: [TodoItem(text: 'Milk', dueDate: due)],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: 4,
      );

      final exported =
          ((document['lists']! as List).single as Map)['items'] as List;
      expect((exported.single as Map)['dueDate'], '2026-01-01');

      // A restore in another timezone still lands on 1 January.
      final restored = parseBackup(jsonEncode(document)).lists.single.items;
      expect(restored.single.dueDate, due);
      expect(restored.single.hasDueTime, isFalse);
    });

    test('round-trips the priority as its name', () {
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Urgent',
            order: 0,
            items: [
              TodoItem(text: 'Milk', priorityIndex: 3),
              TodoItem(text: 'Bread'),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: currentSchemaVersion,
      );

      final exported =
          ((document['lists']! as List).single as Map)['items'] as List;
      expect((exported.first as Map)['priority'], 'high');
      expect((exported.last as Map)['priority'], 'none');

      final items = parseBackup(jsonEncode(document)).lists.single.items;
      expect(items.first.priority, ItemPriority.high);
      expect(items.last.priority, ItemPriority.none);
    });

    test('imports a backup written before priorities as none', () {
      final document = {
        'schemaVersion': 3,
        'hiveSchemaVersion': 4,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {
          'locale': null,
          'theme': 'system',
          'fabAnimation': true,
          'accent': 'green',
        },
        'lists': [
          {
            'name': 'Older',
            'order': 0,
            'pinned': false,
            'items': [
              {'id': 'item-milk', 'text': 'Milk', 'isCompleted': false},
            ],
          },
        ],
      };

      final parsed = parseBackup(jsonEncode(document));

      expect(parsed.lists.single.items.single.priority, ItemPriority.none);
    });

    test('rejects an unknown priority name', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Urgent',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-milk',
                'text': 'Milk',
                'isCompleted': false,
                'priority': 'urgent',
              },
            ],
          },
        ],
      };

      expect(() => parseBackup(jsonEncode(document)), throwsFormatException);
    });

    test('round-trips an item note', () {
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Noted',
            order: 0,
            items: [
              TodoItem(text: 'Milk', note: 'two\nlines'),
              TodoItem(text: 'Bread'),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: currentSchemaVersion,
      );

      final exported =
          ((document['lists']! as List).single as Map)['items'] as List;
      expect((exported.first as Map)['note'], 'two\nlines');
      expect((exported.last as Map)['note'], isEmpty);

      final items = parseBackup(jsonEncode(document)).lists.single.items;
      expect(items.first.note, 'two\nlines');
      expect(items.last.note, isEmpty);
    });

    test('rejects a note longer than the model allows', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Noted',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-milk',
                'text': 'Milk',
                'isCompleted': false,
                'note': 'x' * (TodoItem.maxNoteLength + 1),
              },
            ],
          },
        ],
      };

      expect(
        () => parseBackup(jsonEncode(document)),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains('note'),
          ),
        ),
      );
    });

    test('imports a backup written before notes as no note', () {
      final document = {
        'schemaVersion': 4,
        'hiveSchemaVersion': 5,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {
          'locale': null,
          'theme': 'system',
          'fabAnimation': true,
          'accent': 'green',
        },
        'lists': [
          {
            'name': 'Older',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-milk',
                'text': 'Milk',
                'isCompleted': false,
                'priority': 'high',
              },
            ],
          },
        ],
      };

      final parsed = parseBackup(jsonEncode(document));

      expect(parsed.lists.single.items.single.note, isEmpty);
      expect(parsed.lists.single.items.single.priority, ItemPriority.high);
    });

    test('round-trips the manual item order', () {
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Ordered',
            order: 0,
            items: [
              TodoItem(text: 'Milk', order: 1),
              TodoItem(text: 'Bread'),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: currentSchemaVersion,
      );

      final exported =
          ((document['lists']! as List).single as Map)['items'] as List;
      expect((exported.first as Map)['order'], 1);
      expect((exported.last as Map)['order'], 0);

      final items = parseBackup(jsonEncode(document)).lists.single.items;
      expect(items.first.text, 'Milk');
      expect(items.first.order, 1);
      expect(items.last.order, 0);
    });

    test('round-trips item tags', () {
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Tagged',
            order: 0,
            items: [
              TodoItem(text: 'Milk', tags: const ['work', 'home depot']),
              TodoItem(text: 'Bread'),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: currentSchemaVersion,
      );

      final exported =
          ((document['lists']! as List).single as Map)['items'] as List;
      expect((exported.first as Map)['tags'], ['work', 'home depot']);
      expect((exported.last as Map)['tags'], isEmpty);

      final items = parseBackup(jsonEncode(document)).lists.single.items;
      expect(items.first.tags, ['work', 'home depot']);
      expect(items.last.tags, isEmpty);
    });

    test('imports a backup written before tags as no tags', () {
      final document = {
        'schemaVersion': 6,
        'hiveSchemaVersion': 7,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {
          'locale': null,
          'theme': 'system',
          'fabAnimation': true,
          'accent': 'green',
        },
        'lists': [
          {
            'name': 'Older',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-milk',
                'text': 'Milk',
                'isCompleted': false,
                'note': 'two litres',
              },
            ],
          },
        ],
      };

      final parsed = parseBackup(jsonEncode(document));

      expect(parsed.lists.single.items.single.tags, isEmpty);
    });

    test('round-trips a subtask parent id', () {
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Chores',
            order: 0,
            items: [
              TodoItem(id: 'parent', text: 'Clean the flat'),
              TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent'),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: 10,
      );

      final exported =
          ((document['lists']! as List).single as Map)['items'] as List;
      expect((exported.first as Map)['parentId'], isNull);
      expect((exported.last as Map)['parentId'], 'parent');

      final parsed = parseBackup(jsonEncode(document));
      final items = parsed.lists.single.items;
      expect(items.first.parentId, isNull);
      expect(items.last.parentId, 'parent');
    });

    test('round-trips the repeat rule and interval', () {
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Chores',
            order: 0,
            items: [
              TodoItem(
                text: 'Pay rent',
                recurrenceIndex: RecurrenceFrequency.monthly.index,
              ),
              TodoItem(
                text: 'Water the plants',
                recurrenceIndex: RecurrenceFrequency.weekly.index,
                recurrenceInterval: 2,
              ),
              TodoItem(text: 'Post the letter'),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: currentSchemaVersion,
      );

      final exported =
          ((document['lists']! as List).single as Map)['items'] as List;
      expect((exported.first as Map)['repeat'], 'monthly');
      expect((exported.first as Map)['repeatInterval'], 1);
      expect((exported.last as Map)['repeat'], 'none');

      final items = parseBackup(jsonEncode(document)).lists.single.items;
      expect(items.first.recurrence, RecurrenceFrequency.monthly);
      expect(items.first.recurrenceInterval, 1);
      expect(items[1].recurrence, RecurrenceFrequency.weekly);
      expect(items[1].recurrenceInterval, 2);
      expect(items.last.isRecurring, isFalse);
    });

    test('imports a completed item without its repeat rule', () {
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Chores',
            order: 0,
            items: [
              TodoItem(
                text: 'Pay rent',
                isCompleted: true,
                recurrenceIndex: RecurrenceFrequency.monthly.index,
              ),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: currentSchemaVersion,
      );

      final item = parseBackup(jsonEncode(document)).lists.single.items.single;

      expect(item.isCompleted, isTrue);
      expect(item.recurrence, RecurrenceFrequency.none);
      expect(item.isRecurring, isFalse);
    });

    test('imports a backup written before repeats as no repeat', () {
      final document = {
        'schemaVersion': 9,
        'hiveSchemaVersion': 10,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {
          'locale': null,
          'theme': 'system',
          'fabAnimation': true,
          'accent': 'green',
        },
        'lists': [
          {
            'name': 'Older',
            'order': 0,
            'pinned': false,
            'items': [
              {'id': 'item-milk', 'text': 'Milk', 'isCompleted': false},
            ],
          },
        ],
      };

      final item = parseBackup(jsonEncode(document)).lists.single.items.single;

      expect(item.recurrence, RecurrenceFrequency.none);
      expect(item.recurrenceInterval, 1);
    });

    test('rejects an unknown repeat name', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Chores',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-milk',
                'text': 'Milk',
                'isCompleted': false,
                'repeat': 'fortnightly',
              },
            ],
          },
        ],
      };

      expect(() => parseBackup(jsonEncode(document)), throwsFormatException);
    });

    test('imports a backup written before subtasks as top level', () {
      final document = {
        'schemaVersion': 8,
        'hiveSchemaVersion': 9,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {
          'locale': null,
          'theme': 'system',
          'fabAnimation': true,
          'accent': 'green',
        },
        'lists': [
          {
            'name': 'Older',
            'order': 0,
            'pinned': false,
            'items': [
              {'id': 'item-milk', 'text': 'Milk', 'isCompleted': false},
            ],
          },
        ],
      };

      final parsed = parseBackup(jsonEncode(document));

      expect(parsed.lists.single.items.single.parentId, isNull);
    });

    test('rejects a parent id that is not text', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Chores',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-child',
                'text': 'Kitchen',
                'isCompleted': false,
                'parentId': 7,
              },
            ],
          },
        ],
      };

      expect(() => parseBackup(jsonEncode(document)), throwsFormatException);
    });

    test('round-trips a list icon and colour', () {
      final document = buildBackupDocument(
        lists: [
          ListModel(name: 'Styled', order: 0, icon: 'star', color: 0xFF2196F3),
          ListModel(name: 'Plain', order: 1),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: currentSchemaVersion,
      );

      final exported = document['lists']! as List;
      expect((exported.first as Map)['icon'], 'star');
      expect((exported.first as Map)['color'], 0xFF2196F3);
      expect((exported.last as Map)['icon'], isNull);
      expect((exported.last as Map)['color'], isNull);
      expect(document['schemaVersion'], backupSchemaVersion);

      final lists = parseBackup(jsonEncode(document)).lists;
      expect(lists.first.icon, 'star');
      expect(lists.first.color, 0xFF2196F3);
      expect(lists.last.hasStyle, isFalse);
    });

    test('imports a backup written before list styles as the default look', () {
      final document = {
        'schemaVersion': 7,
        'hiveSchemaVersion': 8,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {
          'locale': null,
          'theme': 'system',
          'fabAnimation': true,
          'accent': 'green',
        },
        'lists': [
          {
            'name': 'Older',
            'order': 0,
            'pinned': false,
            'items': [
              {'id': 'item-milk', 'text': 'Milk', 'isCompleted': false},
            ],
          },
        ],
      };

      final parsed = parseBackup(jsonEncode(document));

      expect(parsed.lists.single.hasStyle, isFalse);
      expect(parsed.lists.single.icon, isNull);
      expect(parsed.lists.single.color, isNull);
    });

    test('rejects a colour that is not an ARGB value', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Styled',
            'order': 0,
            'pinned': false,
            'color': -1,
            'items': <Object>[],
          },
        ],
      };

      expect(() => parseBackup(jsonEncode(document)), throwsFormatException);
    });

    test('rejects a colour that is not opaque', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Styled',
            'order': 0,
            'pinned': false,
            'color': 0x80FF2196,
            'items': <Object>[],
          },
        ],
      };

      expect(() => parseBackup(jsonEncode(document)), throwsFormatException);
    });

    test('canonicalises imported tags and drops duplicate or long ones', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Tagged',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-milk',
                'text': 'Milk',
                'isCompleted': false,
                'tags': [
                  ' Work ',
                  'work',
                  'HOME',
                  'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx',
                ],
              },
            ],
          },
        ],
      };

      final item = parseBackup(jsonEncode(document)).lists.single.items.single;

      expect(item.tags, ['work', 'home']);
    });

    test('rejects tags that are not a list', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Tagged',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-milk',
                'text': 'Milk',
                'isCompleted': false,
                'tags': 'work',
              },
            ],
          },
        ],
      };

      expect(() => parseBackup(jsonEncode(document)), throwsFormatException);
    });

    test('imports a backup written before item order as the sequence', () {
      final document = {
        'schemaVersion': 5,
        'hiveSchemaVersion': 6,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {
          'locale': null,
          'theme': 'system',
          'fabAnimation': true,
          'accent': 'green',
        },
        'lists': [
          {
            'name': 'Older',
            'order': 0,
            'pinned': false,
            'items': [
              {'id': 'item-milk', 'text': 'Milk', 'isCompleted': false},
              {'id': 'item-bread', 'text': 'Bread', 'isCompleted': false},
            ],
          },
        ],
      };

      final items = parseBackup(jsonEncode(document)).lists.single.items;

      expect(items.map((item) => item.text), ['Milk', 'Bread']);
      expect(items.map((item) => item.order), [0, 1]);
    });

    test('rejects an item order that is not a number', () {
      final document = {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'Ordered',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-milk',
                'text': 'Milk',
                'isCompleted': false,
                'order': 'first',
              },
            ],
          },
        ],
      };

      expect(() => parseBackup(jsonEncode(document)), throwsFormatException);
    });

    test('still imports a date-only due date saved as an instant', () {
      final due = DateTime(2026, 12, 9, 14, 30);
      final document = <String, Object?>{
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.utc(2026, 12, 6).toIso8601String(),
        'hiveSchemaVersion': 4,
        'settings': {
          'locale': null,
          'theme': 'system',
          'fabAnimation': true,
          'accent': 'green',
        },
        'lists': [
          {
            'name': 'Dated',
            'order': 0,
            'pinned': false,
            'items': [
              {
                'id': 'item-1',
                'text': 'Milk',
                'isCompleted': false,
                'isArchived': false,
                'completedAt': null,
                'dueDate': due.toUtc().toIso8601String(),
                'hasDueTime': true,
              },
            ],
          },
        ],
      };

      final restored = parseBackup(jsonEncode(document)).lists.single.items;
      expect(restored.single.dueDate, due.toUtc());
      expect(restored.single.hasDueTime, isTrue);
    });

    test(
      'backupFileName includes the export date and an optional sequence',
      () {
        expect(
          backupFileName(DateTime(2026, 1, 5, 23, 59)),
          'pandoo-backup-2026-01-05.json',
        );
        expect(
          backupFileName(DateTime(2026, 1, 5, 23, 59), sequence: 2),
          'pandoo-backup-2026-01-05-2.json',
        );
      },
    );

    test(
      'a second export on the same day does not overwrite the first',
      () async {
        final first = await exportFromAppState();
        final second = await exportFromAppState();

        expect(first.path, endsWith('/pandoo-backup-2026-12-06.json'));
        expect(second.path, endsWith('/pandoo-backup-2026-12-06-2.json'));
        expect(second.path, isNot(first.path));
        expect(first.existsSync(), isTrue);
        expect(second.existsSync(), isTrue);
      },
      timeout: const Timeout(Duration(seconds: 30)),
    );

    test('encrypted export reopens only with the right passphrase', () async {
      final plain = await exportFromAppState();
      final plainText = await plain.readAsString();
      expect(isEncryptedBackup(plainText), isFalse);

      final encrypted = await exportBackup(
        lists: StorageService().getAllLists(),
        settings: Settings(),
        directory: backupDir,
        now: DateTime(2026, 12, 7, 9, 30),
        passphrase: 'correct horse battery staple',
      );
      final source = await encrypted.readAsString();

      expect(isEncryptedBackup(source), isTrue);
      // The plaintext must not survive inside the archive.
      expect(source, isNot(contains('Groceries')));
      expect(source, isNot(contains('item-milk')));
      expect(source, isNot(contains('"lists"')));

      final sourceLists = StorageService()
          .getAllLists()
          .map((list) => list.name)
          .toList();
      final snapshot = parseBackup(
        await decryptBackup(
          encrypted.uri.pathSegments.last,
          source,
          'correct horse battery staple',
        ),
      );
      expect(snapshot.lists.map((list) => list.name), sourceLists);
      expect(snapshot.lists, hasLength(3));

      final before = backupDir.listSync().length;
      await expectLater(
        decryptBackup(encrypted.uri.pathSegments.last, source, 'wrong'),
        throwsA(
          isA<BackupImportException>().having(
            (error) => error.message,
            'message',
            allOf(contains('pandoo-backup'), contains('passphrase is wrong')),
          ),
        ),
      );
      expect(backupDir.listSync(), hasLength(before));
    }, timeout: const Timeout(Duration(seconds: 30)));

    test(
      'a blank passphrase is rejected instead of writing a plain archive',
      () async {
        expect(
          () => encryptBackup('{"schemaVersion":1}', ''),
          throwsArgumentError,
        );
        expect(
          () => encryptBackup('{"schemaVersion":1}', '   '),
          throwsArgumentError,
        );
        await expectLater(
          exportBackup(
            lists: const [],
            settings: Settings(),
            directory: backupDir,
            passphrase: '',
          ),
          throwsArgumentError,
        );
        await expectLater(
          exportBackup(
            lists: const [],
            settings: Settings(),
            directory: backupDir,
            passphrase: '   ',
          ),
          throwsArgumentError,
        );
        expect(backupDir.listSync(), isEmpty);
      },
    );

    test('parseBackup defaults a missing accent to green', () {
      final snapshot = parseBackup(
        '{"schemaVersion": $backupSchemaVersion, '
        '"exportedAt": "2026-12-06T00:00:00.000Z", '
        '"settings": {"locale": null, "theme": "system", '
        '"fabAnimation": true}, "lists": []}',
      );
      expect(snapshot.settings.accent, AppAccent.green.name);
      expect(
        () => parseBackup(
          '{"schemaVersion": $backupSchemaVersion, '
          '"exportedAt": "2026-12-06T00:00:00.000Z", '
          '"settings": {"locale": null, "theme": "system", '
          '"fabAnimation": true, "accent": 3}, "lists": []}',
        ),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains('accent'),
          ),
        ),
      );
    });

    test('parseBackup ignores a legacy stored settings.theme value', () {
      for (final theme in <Object?>['system', 'dark', 'neon', 3, null]) {
        final snapshot = parseBackup(
          jsonEncode(<String, Object?>{
            'schemaVersion': 10,
            'exportedAt': '2026-12-06T00:00:00.000Z',
            'settings': <String, Object?>{
              'locale': null,
              'theme': theme,
              'fabAnimation': true,
              'accent': 'blue',
            },
            'lists': <Object?>[],
          }),
        );

        expect(snapshot.schemaVersion, 10);
        expect(snapshot.settings.accent, 'blue');
        expect(snapshot.settings.fabAnimation, isTrue);
      }
    });

    test('parseBackup rejects malformed, older and newer documents', () {
      expect(
        () => parseBackup('{"lists": []}'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => parseBackup(
          '{"schemaVersion": 0, '
          '"exportedAt": "2026-12-06T00:00:00.000Z", '
          '"settings": {"locale": null, "theme": "system", '
          '"fabAnimation": true}, "lists": []}',
        ),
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

    test('exports a 10,000-item library within budget', () async {
      final lists = [
        for (var list = 0; list < 50; list++)
          ListModel(
            name: 'List $list',
            order: list,
            items: [
              for (var item = 0; item < 200; item++)
                TodoItem(text: 'Item $list-$item', id: 'item-$list-$item'),
            ],
          ),
      ];

      final watch = Stopwatch()..start();
      final file = await exportBackup(
        lists: lists,
        settings: Settings(),
        directory: backupDir,
        now: DateTime(2026, 12, 7, 9, 30),
        hiveSchemaVersion: 2,
      );
      watch.stop();

      final snapshot = parseBackup(await file.readAsString());
      expect(snapshot.lists, hasLength(50));
      expect(
        snapshot.lists.fold<int>(0, (total, list) => total + list.items.length),
        10000,
      );
      expect(watch.elapsed, lessThan(const Duration(seconds: 10)));
    }, timeout: const Timeout(Duration(seconds: 60)));

    Map<String, Object?> documentWith(List<ListModel> lists) {
      return buildBackupDocument(
        lists: lists,
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: 0,
      );
    }

    PickedBackup pickedBackup(
      Map<String, Object?> document, {
      String name = 'pandoo-backup.json',
    }) {
      return PickedBackup(name: name, contents: jsonEncode(document));
    }

    test('parseBackupFile names the file and explains what is wrong', () {
      Matcher namesFile(String fileName) => throwsA(
        isA<BackupImportException>().having(
          (error) => error.message,
          'message',
          contains(fileName),
        ),
      );

      expect(
        () => parseBackupFile('broken.json', '{'),
        namesFile('broken.json'),
      );
      final valid = jsonEncode(documentWith([ListModel(name: 'A', order: 0)]));
      expect(
        () =>
            parseBackupFile('cut.json', valid.substring(0, valid.length ~/ 2)),
        namesFile('cut.json'),
      );
      expect(
        () => parseBackupFile('newer.json', '{"schemaVersion": 99}'),
        namesFile('newer.json'),
      );
      expect(
        () => parseBackupFile('missing.json', '{"schemaVersion": 1}'),
        throwsA(
          isA<BackupImportException>().having(
            (error) => error.message,
            'message',
            contains('exportedAt'),
          ),
        ),
      );
    });

    test('parseBackup separates a missing and a non-numeric schemaVersion', () {
      expect(
        () => parseBackup('{"lists": []}'),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains('missing'),
          ),
        ),
      );
      expect(
        () => parseBackup(
          '{"schemaVersion": "1", '
          '"exportedAt": "2026-12-06T00:00:00.000Z", '
          '"settings": {"locale": null, "theme": "system", '
          '"fabAnimation": true}, "lists": []}',
        ),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            allOf(contains('schemaVersion'), contains('number')),
          ),
        ),
      );
    });

    test('parseBackup rejects invalid archive fields on an item', () {
      Map<String, Object?> withItem(Map<String, Object?> item) => {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': '2026-12-06T00:00:00.000Z',
        'settings': {'locale': null, 'theme': 'system', 'fabAnimation': true},
        'lists': [
          {
            'name': 'A',
            'order': 0,
            'pinned': false,
            'items': [item],
          },
        ],
      };
      final base = {'id': 'i', 'text': 'Milk', 'isCompleted': false};

      expect(
        () => parseBackup(jsonEncode(withItem({...base, 'isArchived': 'yes'}))),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains('isArchived'),
          ),
        ),
      );
      expect(
        () => parseBackup(
          jsonEncode(withItem({...base, 'completedAt': 'not a date'})),
        ),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains('completedAt'),
          ),
        ),
      );
    });

    test('parseBackup rejects duplicate list names', () {
      final document = documentWith([
        ListModel(name: 'Groceries', order: 0),
        ListModel(name: 'Groceries', order: 1),
      ]);

      expect(
        () => parseBackup(jsonEncode(document)),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            allOf(contains('two lists'), contains('Groceries')),
          ),
        ),
      );
    });

    test('parseBackup rejects an empty list name and empty item text', () {
      expect(
        () => parseBackup(
          jsonEncode(documentWith([ListModel(name: '  ', order: 0)])),
        ),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains('empty name'),
          ),
        ),
      );
      expect(
        () => parseBackup(
          jsonEncode(
            documentWith([
              ListModel(
                name: 'A',
                order: 0,
                items: [TodoItem(text: '  ')],
              ),
            ]),
          ),
        ),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains('empty text'),
          ),
        ),
      );
    });

    test('preview counts new and replaced lists and items', () async {
      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);
      final document = documentWith([
        ListModel(
          name: 'Groceries',
          order: 0,
          items: [
            TodoItem(id: 'item-milk', text: 'Oat milk'),
            TodoItem(id: 'item-eggs', text: 'Eggs'),
          ],
        ),
        ListModel(name: 'Errands', order: 1),
      ]);

      final preview = previewBackup(
        parseBackup(jsonEncode(document)),
        storage.getAllLists(),
      );

      expect(preview.newLists, 1);
      expect(preview.replacedLists, 1);
      expect(preview.newItems, 1);
      expect(preview.replacedItems, 1);
    });

    test('importBackup merges by item id and keeps untouched lists', () async {
      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);
      final document = documentWith([
        ListModel(
          name: 'Groceries',
          order: 1,
          items: [
            TodoItem(
              id: 'item-milk',
              text: 'Oat milk',
              isCompleted: true,
              order: 1,
            ),
            TodoItem(id: 'item-eggs', text: 'Eggs'),
          ],
        ),
        ListModel(name: 'Errands', order: 2),
      ]);

      await importBackup(
        picked: pickedBackup(document),
        storage: storage,
        settings: Settings(),
      );

      final lists = {for (final list in storage.getAllLists()) list.name: list};
      expect(lists.keys, hasLength(4));
      expect(lists.keys, contains('Errands'));
      final groceries = lists['Groceries']!;
      expect(groceries.items, hasLength(3));
      expect(
        groceries.items.firstWhere((i) => i.id == 'item-milk').text,
        'Oat milk',
      );
      expect(
        groceries.items.firstWhere((i) => i.id == 'item-bread').text,
        'Bread',
      );
      expect(groceries.items.any((i) => i.id == 'item-eggs'), isTrue);
      // The imported rows land after the local ones with contiguous orders,
      // even though the backup's own `order` values collide with them.
      expect(groceries.items.map((item) => item.id), [
        'item-milk',
        'item-bread',
        'item-eggs',
      ]);
      expect(groceries.items.map((item) => item.order), [0, 1, 2]);
      expect(lists['Work']!.items, hasLength(1));
    });

    test('importBackup merge applies the style the backup carries', () async {
      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);
      final document = documentWith([
        ListModel(name: 'Groceries', order: 1, icon: 'star', color: 0xFF2196F3),
        ListModel(name: 'Errands', order: 2, icon: '🏠'),
      ]);

      await importBackup(
        picked: pickedBackup(document),
        storage: storage,
        settings: Settings(),
      );

      final lists = {for (final list in storage.getAllLists()) list.name: list};
      expect(lists['Groceries']!.icon, 'star');
      expect(lists['Groceries']!.color, 0xFF2196F3);
      expect(lists['Errands']!.icon, '🏠');
    });

    test(
      'importBackup replace drops old lists and writes a backup first',
      () async {
        final storage = StorageService();
        await storage.init(testPath: hiveDir.path);
        final document = documentWith([
          ListModel(
            name: 'Groceries',
            order: 0,
            items: [TodoItem(id: 'item-milk', text: 'Milk 2')],
          ),
        ]);

        final result = await importBackup(
          picked: pickedBackup(document),
          storage: storage,
          settings: Settings(),
          mode: BackupImportMode.replace,
          backupDirectory: backupDir,
          now: DateTime(2026, 12, 8, 9),
        );

        expect(storage.getAllLists().map((list) => list.name), ['Groceries']);
        final backup = result.preImportBackup;
        expect(backup, isNotNull);
        expect(backup!.existsSync(), isTrue);
        expect(backup.path, contains('pandoo-backup-2026-12-08'));
        expect(result.preview.replacedLists + result.preview.newLists, 1);
      },
    );

    test('importBackup merge writes no pre-import backup', () async {
      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);

      final result = await importBackup(
        picked: pickedBackup(
          documentWith([ListModel(name: 'Errands', order: 0)]),
        ),
        storage: storage,
        settings: Settings(),
        backupDirectory: backupDir,
      );

      expect(result.preImportBackup, isNull);
      expect(backupDir.listSync(), isEmpty);
    });

    test('replace with a backup that has no lists is refused', () async {
      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);
      final before = storage.getAllLists().map((list) => list.name).toList();

      await expectLater(
        importBackup(
          picked: pickedBackup(documentWith(const [])),
          storage: storage,
          settings: Settings(),
          mode: BackupImportMode.replace,
          backupDirectory: backupDir,
        ),
        throwsA(
          isA<BackupImportException>().having(
            (error) => error.message,
            'message',
            contains('no lists'),
          ),
        ),
      );

      expect(storage.getAllLists().map((list) => list.name), before);
      expect(storage.getAllLists(), isNotEmpty);
      expect(backupDir.listSync(), isEmpty);

      // The storage layer refuses the destructive write on its own too.
      expect(
        await storage.importLists(const [], replace: true),
        isA<StorageFailure>(),
      );
      expect(storage.getAllLists().map((list) => list.name), before);
    });

    test('importLists rolls back when a replace write fails partway', () async {
      final original = ListModel(
        name: 'Groceries',
        order: 0,
        items: [TodoItem(id: 'item-milk', text: 'Milk')],
      );
      final box = _FailOnceBox({'Groceries': original});
      StorageService.setTestInstance(box);

      final result = await StorageService().importLists([
        ListModel(name: 'New', order: 0),
      ], replace: true);

      expect(result, isA<StorageFailure>());
      expect((result as StorageFailure).error, isA<StateError>());
      expect(box.snapshot.keys, ['Groceries']);
      expect(box.snapshot['Groceries']!.items.single.text, 'Milk');
    });

    test('a failed rollback surfaces as LibraryRestoreException', () async {
      final original = ListModel(
        name: 'Groceries',
        order: 0,
        items: [TodoItem(id: 'item-milk', text: 'Milk')],
      );
      StorageService.setTestInstance(_FailAllBox({'Groceries': original}));

      final result = await StorageService().importLists([
        ListModel(name: 'New', order: 0),
      ], replace: true);

      expect(result, isA<StorageFailure>());
      expect((result as StorageFailure).error, isA<LibraryRestoreException>());
    });
  });
}

/// In-memory box that fails the first [putAll] so the rollback path runs.
class _FailOnceBox extends Mock implements Box<ListModel> {
  _FailOnceBox(Map<String, ListModel> initial) : _data = {...initial};

  final Map<String, ListModel> _data;
  bool _failNextPutAll = true;

  Map<String, ListModel> get snapshot => Map.of(_data);

  @override
  Map<dynamic, ListModel> toMap() => Map.of(_data);

  @override
  Iterable<dynamic> get keys => _data.keys;

  @override
  Future<void> deleteAll(Iterable<dynamic> keys) async {
    keys.forEach(_data.remove);
  }

  @override
  Future<void> putAll(Map<dynamic, ListModel> entries) async {
    if (_failNextPutAll) {
      _failNextPutAll = false;
      throw StateError('simulated write failure');
    }
    _data.addAll(entries.cast<String, ListModel>());
  }
}

/// In-memory box whose every [putAll] fails, including the rollback restore.
class _FailAllBox extends Mock implements Box<ListModel> {
  _FailAllBox(Map<String, ListModel> initial) : _data = {...initial};

  final Map<String, ListModel> _data;

  @override
  Map<dynamic, ListModel> toMap() => Map.of(_data);

  @override
  Iterable<dynamic> get keys => _data.keys;

  @override
  Future<void> deleteAll(Iterable<dynamic> keys) async {
    keys.forEach(_data.remove);
  }

  @override
  Future<void> putAll(Map<dynamic, ListModel> entries) async {
    throw StateError('simulated write failure');
  }
}
