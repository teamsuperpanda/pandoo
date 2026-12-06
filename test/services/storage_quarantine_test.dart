import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage_service.dart';

/// A record whose adapter decodes fine but yields the wrong type for the box.
class _ForeignRecord {
  const _ForeignRecord(this.payload);

  final String payload;
}

class _ForeignRecordAdapter extends TypeAdapter<_ForeignRecord> {
  @override
  final int typeId = 60;

  @override
  _ForeignRecord read(BinaryReader reader) =>
      _ForeignRecord(reader.read() as String);

  @override
  void write(BinaryWriter writer, _ForeignRecord obj) {
    writer.write(obj.payload);
  }
}

/// A record that throws while decoding, breaking `Hive.openBox`.
class _CorruptRecord {
  const _CorruptRecord(this.payload);

  final String payload;
}

class _CorruptRecordAdapter extends TypeAdapter<_CorruptRecord> {
  @override
  final int typeId = 61;

  @override
  _CorruptRecord read(BinaryReader reader) =>
      throw HiveError('deliberately corrupt record');

  @override
  void write(BinaryWriter writer, _CorruptRecord obj) {
    writer.write(obj.payload);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory hiveDir;

  setUp(() async {
    hiveDir = Directory.systemTemp.createTempSync('pandoo_quarantine_test_');
    Hive.init(hiveDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ListModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TodoItemAdapter());
    }
    if (!Hive.isAdapterRegistered(60)) {
      Hive.registerAdapter(_ForeignRecordAdapter());
    }
    if (!Hive.isAdapterRegistered(61)) {
      Hive.registerAdapter(_CorruptRecordAdapter());
    }
  });

  tearDown(() async {
    await Hive.close();
    hiveDir.deleteSync(recursive: true);
  });

  File listsFile() => File('${hiveDir.path}/lists.hive');

  List<File> quarantineCopies() => hiveDir
      .listSync()
      .whereType<File>()
      .where((file) => file.path.contains('lists.hive.quarantine-'))
      .toList();

  test('a corrupt record no longer blocks startup', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.putAll({
      'Good': ListModel(name: 'Good', order: 0),
      'Broken': const _CorruptRecord('corrupt-record-payload'),
    });
    await box.close();

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    expect(storage.getAllLists().map((list) => list.name), ['Good']);
  });

  test(
    'a record that breaks the open is quarantined and the rest survive',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.putAll({
        'Good': ListModel(
          name: 'Good',
          order: 0,
          items: [TodoItem(text: 'Milk')],
        ),
        'Broken': const _CorruptRecord('corrupt-record-payload'),
      });
      await box.close();
      final rawBefore = listsFile().readAsBytesSync();

      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);

      // The app opened instead of failing startup.
      expect(storage.unreadableCount, 1);
      final lists = storage.getAllLists();
      expect(lists.map((list) => list.name), ['Good']);
      expect(lists.single.items.single.text, 'Milk');
      expect(storage.getList('Broken'), isNull);

      // The raw bytes were captured before anything was repaired.
      expect(storage.unreadableRawData, equals(rawBefore));
      expect(
        latin1.decode(storage.unreadableRawData!),
        contains('corrupt-record-payload'),
      );
      expect(quarantineCopies(), hasLength(1));
      expect(quarantineCopies().single.readAsBytesSync(), equals(rawBefore));

      // A later write never derives a value from the failed decode.
      expect(await storage.addList('After'), isTrue);
      expect(storage.getList('Broken'), isNull);
      expect(quarantineCopies().single.readAsBytesSync(), equals(rawBefore));
    },
  );

  test(
    'a wrong-type record is skipped and counted without breaking the open',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.putAll({
        'Good': ListModel(name: 'Good', order: 0),
        'Foreign': const _ForeignRecord('readable-but-wrong-type'),
      });
      await box.close();
      final rawBefore = listsFile().readAsBytesSync();

      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);

      expect(storage.unreadableCount, 1);
      expect(storage.getAllLists().map((list) => list.name), ['Good']);
      expect(storage.getList('Foreign'), isNull);
      expect(storage.unreadableRawData, equals(rawBefore));
      expect(
        latin1.decode(storage.unreadableRawData!),
        contains('readable-but-wrong-type'),
      );
      expect(quarantineCopies(), hasLength(1));

      // Reading again does not decay into a partial overwrite.
      await storage.addList('After');
      expect(storage.getList('Foreign'), isNull);
      expect(quarantineCopies().single.readAsBytesSync(), equals(rawBefore));
    },
  );
}
