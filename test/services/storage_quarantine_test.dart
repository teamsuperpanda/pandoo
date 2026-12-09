import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/hive_fixtures.dart';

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
      Hive.registerAdapter(ForeignRecordAdapter());
    }
    if (!Hive.isAdapterRegistered(61)) {
      Hive.registerAdapter(CorruptRecordAdapter());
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

  List<File> probeCopies() => hiveDir
      .listSync()
      .whereType<File>()
      .where((file) => file.path.contains('lists_probe_'))
      .toList();

  /// Offset of the second frame, derived from the first frame's little-endian
  /// length header (the length includes the four-byte header itself).
  int secondFrameOffset(List<int> bytes) => ByteData.sublistView(
    Uint8List.fromList(bytes),
  ).getUint32(0, Endian.little);

  test('a corrupt record no longer blocks startup', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.putAll({
      'Good': ListModel(name: 'Good', order: 0),
      'Broken': const CorruptRecord('corrupt-record-payload'),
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
        'Broken': const CorruptRecord('corrupt-record-payload'),
      });
      await box.close();
      final rawBefore = listsFile().readAsBytesSync();

      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);

      // The app opened instead of failing startup.
      expect(storage.unreadableRecordCount, 1);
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
      expect(await storage.addList('After'), isA<StorageSuccess>());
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
        'Foreign': const ForeignRecord('readable-but-wrong-type'),
      });
      await box.close();
      final rawBefore = listsFile().readAsBytesSync();

      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);

      expect(storage.unreadableRecordCount, 1);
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

  test(
    'a probe that cannot open reports the whole box, not a record count',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.put('Good', ListModel(name: 'Good', order: 0));
      await box.close();
      final rawBefore = listsFile().readAsBytesSync();

      final storage = StorageService();
      await storage.init(
        testPath: hiveDir.path,
        failProbe: () async => throw const FileSystemException('probe failed'),
      );

      expect(storage.entireBoxUnreadable, isTrue);
      expect(storage.unreadableRecordCount, 0);
      expect(storage.unreadableRecords.value, -1);
      expect(quarantineCopies(), hasLength(1));
      expect(quarantineCopies().single.readAsBytesSync(), equals(rawBefore));
      expect(storage.getAllLists(), isEmpty);
    },
  );

  test(
    'a probe that fails after the scan quarantines instead of opening',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.put('Good', ListModel(name: 'Good', order: 0));
      await box.close();

      final storage = StorageService();
      await storage.init(
        testPath: hiveDir.path,
        failAfterScan: () async => throw const FileSystemException('probe'),
      );

      // The recovery offset is unknown, so opening the real file could hit a
      // checksum error; the bytes are kept instead.
      expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
      expect(quarantineCopies(), hasLength(1));
      expect(storage.getAllLists().map((list) => list.name), ['Good']);
    },
  );

  test('a zero-filled tail after a corrupt length still salvages', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('A', ListModel(name: 'A', order: 0));
    await box.put('B', ListModel(name: 'B', order: 0));
    await box.put('C', ListModel(name: 'C', order: 0));
    await box.close();

    final bytes = Uint8List.fromList(listsFile().readAsBytesSync());
    final offset = secondFrameOffset(bytes);
    ByteData.sublistView(bytes).setUint32(offset, 0x7FFFFFFF, Endian.little);
    final corrupted = Uint8List.fromList([...bytes, 0, 0, 0, 0, 0, 0, 0, 0]);
    listsFile().writeAsBytesSync(corrupted);

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    expect(storage.getAllLists().map((list) => list.name), ['A']);
    expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
    expect(quarantineCopies(), hasLength(1));
    expect(quarantineCopies().single.readAsBytesSync(), equals(corrupted));
  });

  test('a failed scratch copy on a corrupt box still starts up', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('Good', ListModel(name: 'Good', order: 0));
    await box.put('Broken', ListModel(name: 'Broken', order: 0));
    await box.close();
    final bytes = Uint8List.fromList(listsFile().readAsBytesSync());
    ByteData.sublistView(
      bytes,
    ).setUint32(secondFrameOffset(bytes), 0x7FFFFFFF, Endian.little);
    listsFile().writeAsBytesSync(bytes);

    final storage = StorageService();
    await storage.init(
      testPath: hiveDir.path,
      failCopy: () async => throw const FileSystemException('no space'),
    );

    // Nothing could be verified, so the unreadable file is kept, not opened.
    expect(quarantineCopies(), hasLength(1));
    expect(quarantineCopies().single.readAsBytesSync(), equals(bytes));
    expect(storage.entireBoxUnreadable, isTrue);
    expect(await storage.addList('After'), isA<StorageSuccess>());
  });

  test('a missing box is rebuilt from the newest quarantine copy', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put(
      'A',
      ListModel(
        name: 'A',
        order: 0,
        items: [TodoItem(text: 'kept')],
      ),
    );
    await box.close();
    // How a process death between the quarantine rename and the rebuild looks.
    listsFile().renameSync('${hiveDir.path}/lists.hive.quarantine-1');

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    final lists = storage.getAllLists();
    expect(lists.map((list) => list.name), ['A']);
    expect(lists.single.items.single.text, 'kept');
  });

  test('a clean box opens without a quarantine copy', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('A', ListModel(name: 'A', order: 0));
    await box.close();

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    expect(storage.unreadableRecordCount, 0);
    expect(quarantineCopies(), isEmpty);
    expect(storage.getAllLists().map((list) => list.name), ['A']);
  });

  test(
    'a scratch copy that cannot be made falls back to opening the box',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.put('A', ListModel(name: 'A', order: 0));
      await box.close();

      final storage = StorageService();
      await storage.init(
        testPath: hiveDir.path,
        failCopy: () async => throw const FileSystemException('no space'),
      );

      expect(storage.getAllLists().map((list) => list.name), ['A']);
      expect(storage.unreadableRecordCount, 0);
      expect(quarantineCopies(), isEmpty);
      expect(probeCopies(), isEmpty);
    },
  );

  test('a corrupted length in the final frame quarantine the box', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('A', ListModel(name: 'A', order: 0));
    await box.put('B', ListModel(name: 'B', order: 0));
    await box.close();

    final bytes = listsFile().readAsBytesSync();
    final offset = secondFrameOffset(bytes);
    final corrupted = Uint8List.fromList(bytes);
    ByteData.sublistView(
      corrupted,
    ).setUint32(offset, bytes.length - offset + 16, Endian.little);
    listsFile().writeAsBytesSync(corrupted);

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
    expect(quarantineCopies(), hasLength(1));
    expect(quarantineCopies().single.readAsBytesSync(), equals(corrupted));
    expect(storage.getAllLists().map((list) => list.name), ['A']);
    expect(probeCopies(), isEmpty);
  });

  test('a truncated trailing frame quarantines instead of trimming', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('A', ListModel(name: 'A', order: 0));
    await box.put('B', ListModel(name: 'B', order: 0));
    await box.close();

    final bytes = listsFile().readAsBytesSync();
    // A process killed mid-write leaves the last frame short. A spurious copy
    // is cheaper than trusting a trim that could hide more damage.
    final truncated = bytes.sublist(0, bytes.length - 3);
    listsFile().writeAsBytesSync(truncated);

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
    expect(quarantineCopies(), hasLength(1));
    expect(quarantineCopies().single.readAsBytesSync(), equals(truncated));
    expect(storage.getAllLists().map((list) => list.name), ['A']);
    expect(probeCopies(), isEmpty);
  });

  test(
    'a corrupt length in a middle frame quarantines instead of trimming',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.put('A', ListModel(name: 'A', order: 0));
      await box.put('B', ListModel(name: 'B', order: 0));
      await box.put(
        'C',
        ListModel(
          name: 'C',
          order: 0,
          items: [TodoItem(text: 'later-frame-marker')],
        ),
      );
      await box.close();

      final bytes = Uint8List.fromList(listsFile().readAsBytesSync());
      final offset = secondFrameOffset(bytes);
      // B's declared length now overruns EOF even though C's frame follows it.
      ByteData.sublistView(
        bytes,
      ).setUint32(offset, bytes.length - offset + 16, Endian.little);
      listsFile().writeAsBytesSync(bytes);

      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);

      // Trimming here would have dropped C with no copy and a count of 0.
      expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
      expect(quarantineCopies(), hasLength(1));
      expect(quarantineCopies().single.readAsBytesSync(), equals(bytes));
      expect(
        latin1.decode(storage.unreadableRawData!),
        contains('later-frame-marker'),
      );
    },
  );

  test(
    'a corrupt middle length plus a torn tail still quarantines the records',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.put('A', ListModel(name: 'A', order: 0));
      await box.put('B', ListModel(name: 'B', order: 0));
      await box.put(
        'C',
        ListModel(
          name: 'C',
          order: 0,
          items: [TodoItem(text: 'middle-frame-marker')],
        ),
      );
      await box.put('D', ListModel(name: 'D', order: 0));
      await box.close();

      final bytes = Uint8List.fromList(listsFile().readAsBytesSync());
      final data = ByteData.sublistView(bytes);
      final offsets = <int>[];
      for (var cursor = 0; cursor + 4 <= bytes.length;) {
        offsets.add(cursor);
        cursor += data.getUint32(cursor, Endian.little);
      }
      expect(offsets, hasLength(4));
      // B's length is corrupt, C is intact, and D was only half written.
      data.setUint32(offsets[1], 0x7FFFFFFF, Endian.little);
      final torn = offsets[3] + data.getUint32(offsets[3], Endian.little) ~/ 2;
      final corrupted = bytes.sublist(0, torn);
      listsFile().writeAsBytesSync(corrupted);

      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);

      // C is a real record after the damage; trimming at B would destroy it.
      expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
      expect(quarantineCopies(), hasLength(1));
      expect(quarantineCopies().single.readAsBytesSync(), equals(corrupted));
      expect(
        latin1.decode(storage.unreadableRawData!),
        contains('middle-frame-marker'),
      );
      expect(storage.getAllLists().map((list) => list.name), ['A']);
    },
  );

  test('a chain that stops 2 bytes short still quarantines the record', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('A', ListModel(name: 'A', order: 0));
    await box.put('B', ListModel(name: 'B', order: 0));
    await box.put('C', ListModel(name: 'C', order: 0));
    await box.put('D', ListModel(name: 'D', order: 0));
    await box.close();

    final bytes = Uint8List.fromList(listsFile().readAsBytesSync());
    final data = ByteData.sublistView(bytes);
    final offsets = <int>[];
    for (var cursor = 0; cursor + 4 <= bytes.length;) {
      offsets.add(cursor);
      cursor += data.getUint32(cursor, Endian.little);
    }
    expect(offsets, hasLength(4));
    // B's length overruns the file and D is cut down to two bytes.
    data.setUint32(offsets[1], 133, Endian.little);
    final corrupted = bytes.sublist(0, offsets[3] + 2);
    expect(data.getUint32(offsets[3], Endian.little), greaterThan(2));
    expect(corrupted, hasLength(offsets[3] + 2));
    listsFile().writeAsBytesSync(corrupted);

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    // C's chain stops two bytes short of EOF, which is still a torn final link,
    // so C is a real record after the damage and must not be trimmed away.
    expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
    expect(quarantineCopies(), hasLength(1));
    final kept = quarantineCopies().single.readAsBytesSync();
    expect(kept, equals(corrupted));
    expect(
      kept.sublist(offsets[2], offsets[3]),
      equals(bytes.sublist(offsets[2], offsets[3])),
    );
    expect(storage.getAllLists().map((list) => list.name), ['A']);
  });

  test('a huge corrupt length is never handed to the probe', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('A', ListModel(name: 'A', order: 0));
    await box.put('B', ListModel(name: 'B', order: 0));
    await box.put('C', ListModel(name: 'C', order: 0));
    await box.close();

    final bytes = Uint8List.fromList(listsFile().readAsBytesSync());
    final offset = secondFrameOffset(bytes);
    ByteData.sublistView(bytes).setUint32(offset, 0xFFFFFFF0, Endian.little);
    listsFile().writeAsBytesSync(bytes);

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    // Probing the whole file would allocate the corrupt length first.
    expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
    expect(quarantineCopies(), hasLength(1));
    expect(quarantineCopies().single.readAsBytesSync(), equals(bytes));
  });

  test('a torn trailing frame quarantines instead of trimming', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('A', ListModel(name: 'A', order: 0));
    await box.put('B', ListModel(name: 'B', order: 0));
    await box.close();

    final bytes = Uint8List.fromList(listsFile().readAsBytesSync());
    final offset = secondFrameOffset(bytes);
    // The last frame header claims more bytes than exist and nothing follows.
    ByteData.sublistView(
      bytes,
    ).setUint32(offset, bytes.length - offset + 16, Endian.little);
    listsFile().writeAsBytesSync(bytes);

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    expect(storage.getAllLists().map((list) => list.name), ['A']);
    expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
    expect(quarantineCopies(), hasLength(1));
    expect(quarantineCopies().single.readAsBytesSync(), equals(bytes));
  });

  test(
    'a mid-file checksum failure is quarantined instead of trimmed',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.put('A', ListModel(name: 'A', order: 0));
      await box.put('B', ListModel(name: 'B', order: 0));
      await box.put('C', ListModel(name: 'C', order: 0));
      await box.close();

      final bytes = Uint8List.fromList(listsFile().readAsBytesSync());
      final offset = secondFrameOffset(bytes);
      final frameLength = ByteData.sublistView(
        bytes,
      ).getUint32(offset, Endian.little);
      // Corrupt the CRC of the middle frame. Hive's recovery offset lands here
      // even though a whole frame follows, which must not truncate C away.
      bytes[offset + frameLength - 4] ^= 0xFF;
      listsFile().writeAsBytesSync(bytes);

      final storage = StorageService();
      await storage.init(testPath: hiveDir.path);

      // The trim already cut the copy at B, so the banner only knows at least
      // one record is unreachable.
      expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
      expect(quarantineCopies(), hasLength(1));
      expect(quarantineCopies().single.readAsBytesSync(), equals(bytes));
      expect(storage.getAllLists().map((list) => list.name), ['A']);
    },
  );

  test('a failed rebuild restores the original bytes', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.putAll({
      'Good': ListModel(name: 'Good', order: 0),
      'Broken': const CorruptRecord('corrupt-record-payload'),
    });
    await box.close();
    final rawBefore = listsFile().readAsBytesSync();

    final storage = StorageService();
    await expectLater(
      storage.init(
        testPath: hiveDir.path,
        failRebuild: () async =>
            throw StateError('rebuilt box could not be committed'),
      ),
      throwsA(isA<StateError>()),
    );

    expect(listsFile().readAsBytesSync(), equals(rawBefore));
    expect(quarantineCopies(), isEmpty);
    expect(storage.unreadableRecordCount, 0);
    expect(storage.unreadableRawData, isNull);
  });

  test('the pending export survives a restart until exported', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.putAll({
      'Good': ListModel(name: 'Good', order: 0),
      'Broken': const CorruptRecord('corrupt-record-payload'),
    });
    await box.close();

    await StorageService().init(testPath: hiveDir.path);
    await StorageService().close();

    final restarted = StorageService();
    await restarted.init(testPath: hiveDir.path);
    expect(restarted.unreadableRecordCount, 1);
    expect(restarted.unreadableRawData, isNotNull);

    await restarted.markUnreadableExported();
    expect(restarted.unreadableRecordCount, 0);
    expect(restarted.unreadableRawData, isNull);
    // Export deletes the quarantined plaintext copy.
    expect(quarantineCopies(), isEmpty);
  });

  test('the pending export follows the hive directory across a move', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.putAll({
      'Good': ListModel(name: 'Good', order: 0),
      'Broken': const CorruptRecord('corrupt-record-payload'),
    });
    await box.close();

    await StorageService().init(testPath: hiveDir.path);
    await Hive.close();

    // App-container paths change on update or reinstall. The stored file name
    // must resolve against the new directory, not a stale absolute path.
    final moved = Directory(
      '${hiveDir.parent.path}/pandoo_moved_${hiveDir.path.hashCode}',
    );
    hiveDir.renameSync(moved.path);
    hiveDir = moved;

    final restarted = StorageService();
    await restarted.init(testPath: hiveDir.path);
    expect(restarted.unreadableRecordCount, 1);
    expect(restarted.unreadableRawData, isNotNull);
  });

  test(
    'a later quarantine keeps the unexported copy the meta points at',
    () async {
      final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await box.putAll({
        'Good': ListModel(name: 'Good', order: 0),
        'Broken': const CorruptRecord('corrupt-record-payload'),
      });
      await box.close();

      await StorageService().init(testPath: hiveDir.path);
      await StorageService().close();

      // A second corruption after the first repair, still before any export.
      final reopened = await Hive.openBox<dynamic>(StorageService.listsBoxName);
      await reopened.put('Broken2', const CorruptRecord('second-corrupt'));
      await reopened.close();

      final restarted = StorageService();
      await restarted.init(testPath: hiveDir.path);

      // Both copies survive, and the raw data chains the never-exported first
      // copy with the newest one so neither corruption is unreachable.
      expect(quarantineCopies(), hasLength(2));
      final raw = latin1.decode(restarted.unreadableRawData!);
      expect(raw, contains('corrupt-record-payload'));
      expect(raw, contains('second-corrupt'));
    },
  );

  test('reset deletes every exported raw copy', () async {
    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.putAll({
      'Good': ListModel(name: 'Good', order: 0),
      'Broken': const CorruptRecord('corrupt-record-payload'),
    });
    await box.close();

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);
    final exportPath = await storage.exportUnreadableRawData();
    expect(exportPath, isNotNull);
    expect(exportPath, contains('pandoo-unreadable-'));
    expect(File(exportPath!).existsSync(), isTrue);
    // An earlier export from a previous corruption is timestamped differently.
    final older = File('${hiveDir.path}/pandoo-unreadable-1.hive')
      ..writeAsBytesSync([1]);

    await storage.deleteQuarantineCopies();

    expect(File(exportPath).existsSync(), isFalse);
    expect(older.existsSync(), isFalse);
    expect(quarantineCopies(), isEmpty);
  });

  test('reset cleans up when init failed before the meta box', () async {
    final quarantine = File('${hiveDir.path}/lists.hive.quarantine-1')
      ..writeAsBytesSync([1, 2, 3]);
    final export = File('${hiveDir.path}/pandoo-unreadable-1.hive')
      ..writeAsBytesSync([4]);

    final storage = StorageService();
    await expectLater(
      storage.init(
        testPath: hiveDir.path,
        failOpen: () async => throw StateError('init failed early'),
      ),
      throwsA(isA<StateError>()),
    );

    await storage.deleteQuarantineCopies();

    expect(quarantine.existsSync(), isFalse);
    expect(export.existsSync(), isFalse);
  });

  test('a quarantine copy the meta missed is adopted, not pruned', () async {
    // A failed meta write leaves the copy on disk with nothing pointing at it.
    final orphan = File('${hiveDir.path}/lists.hive.quarantine-1');
    orphan.writeAsBytesSync([1, 2, 3]);

    final box = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await box.put('Good', ListModel(name: 'Good', order: 0));
    await box.close();

    final storage = StorageService();
    await storage.init(testPath: hiveDir.path);

    expect(orphan.existsSync(), isTrue);
    expect(storage.unreadableRecordCount, greaterThanOrEqualTo(1));
    expect(storage.unreadableRawData, isNotNull);
    expect(await storage.exportUnreadableRawData(), isNotNull);
  });
}
