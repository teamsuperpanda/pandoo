// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/services/today_snapshot_service.dart';

import '../widgets/helpers/mock_box.dart';

class RecordingTodaySink implements TodaySnapshotSink {
  final List<String> documents = [];

  @override
  Future<void> write(String document) async => documents.add(document);
}

class FailingTodaySink implements TodaySnapshotSink {
  @override
  Future<void> write(String document) async {
    throw const FileSystemException('disk full');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory snapshotDir;
  late MockBox mockBox;

  setUp(() {
    snapshotDir = Directory.systemTemp.createTempSync('pandoo_today_test_');
    mockBox = MockBox();
    StorageService.setTestInstance(mockBox);
  });

  tearDown(() {
    snapshotDir.deleteSync(recursive: true);
  });

  test('writes the stamped Today summary through the sink', () async {
    await mockBox.putList(
      MockBox.createMockList(
        'Shopping',
        0,
        items: [TodoItem(text: 'Milk')],
        dueDate: DateTime(2026, 12, 11, 9),
        hasDueTime: true,
      ),
    );
    final sink = RecordingTodaySink();

    await TodaySnapshotService.withDependencies(
      sink: sink,
      clock: () => DateTime(2026, 12, 11, 12),
      enabled: true,
    ).sync();

    expect(sink.documents.single, 'date=2026-12-11\n- Milk (Shopping)');
  });

  test(
    'the file sink replaces today.txt atomically and leaves no temp',
    () async {
      final sink = FileTodaySnapshotSink(snapshotDir);

      await sink.write('date=2026-12-11\n- Milk (Shopping)');
      await sink.write('date=2026-12-12');

      expect(sink.file.readAsStringSync(), 'date=2026-12-12');
      expect(File('${snapshotDir.path}/today.txt.tmp').existsSync(), isFalse);
    },
  );

  testWidgets('rewrites on resume with the new day stamp', (tester) async {
    await mockBox.putList(
      MockBox.createMockList(
        'Shopping',
        0,
        items: [TodoItem(text: 'Milk')],
        dueDate: DateTime(2026, 12, 11, 9),
        hasDueTime: true,
      ),
    );
    var now = DateTime(2026, 12, 11, 12);
    final sink = RecordingTodaySink();
    final service = TodaySnapshotService.withDependencies(
      sink: sink,
      clock: () => now,
      enabled: true,
    );
    service.start();
    expect(await _settle(() => sink.documents.isNotEmpty), isTrue);
    expect(sink.documents.single, startsWith('date=2026-12-11\n'));

    now = DateTime(2026, 12, 12, 8);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(await _settle(() => sink.documents.length >= 2), isTrue);

    expect(sink.documents.last, 'date=2026-12-12');
    service.stop();
  });

  test('rewrites when the lists change after start', () async {
    final shopping = MockBox.createMockList('Shopping', 0);
    await mockBox.putList(shopping);
    final sink = RecordingTodaySink();
    final service = TodaySnapshotService.withDependencies(
      sink: sink,
      clock: () => DateTime(2026, 12, 11, 12),
      enabled: true,
    );
    service.start();
    expect(await _settle(() => sink.documents.isNotEmpty), isTrue);

    await mockBox.putList(
      shopping.copyWith(
        dueDate: DateTime(2026, 12, 11),
        items: [TodoItem(text: 'Milk')],
      ),
    );
    expect(await _settle(() => sink.documents.length >= 2), isTrue);

    expect(sink.documents.last, contains('- Milk (Shopping)'));
    service.stop();
  });

  test('stop unsubscribes from storage changes', () async {
    final sink = RecordingTodaySink();
    final service = TodaySnapshotService.withDependencies(
      sink: sink,
      clock: () => DateTime(2026, 12, 11, 12),
      enabled: true,
    );
    service.start();
    expect(await _settle(() => sink.documents.isNotEmpty), isTrue);
    service.stop();

    await mockBox.putList(
      MockBox.createMockList(
        'Shopping',
        0,
        items: [TodoItem(text: 'Milk')],
        dueDate: DateTime(2026, 12, 11),
      ),
    );
    await _drain();

    expect(sink.documents, hasLength(1));
  });

  test('does nothing when disabled', () async {
    final sink = RecordingTodaySink();
    final service = TodaySnapshotService.withDependencies(
      sink: sink,
      clock: () => DateTime(2026, 12, 11, 12),
      enabled: false,
    );
    service.start();
    await _drain();

    expect(sink.documents, isEmpty);
    service.stop();
  });

  test('logs a failed write and does not throw', () async {
    final logs = <String>[];
    final original = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null) logs.add(message);
    };
    addTearDown(() => debugPrint = original);

    await TodaySnapshotService.withDependencies(
      sink: FailingTodaySink(),
      clock: () => DateTime(2026, 12, 11, 12),
      enabled: true,
    ).sync();

    expect(logs.single, contains('TodaySnapshotService failed to write'));
  });
}

/// Awaits [done] across a handful of event-loop turns, so a listener-triggered
/// write does not need a clock.
Future<bool> _settle(bool Function() done) async {
  for (var turn = 0; turn < 100; turn++) {
    if (done()) return true;
    await Future<void>.delayed(Duration.zero);
  }
  return done();
}

/// Gives pending listener writes a chance to land before asserting none did.
Future<void> _drain() async {
  for (var turn = 0; turn < 20; turn++) {
    await Future<void>.delayed(Duration.zero);
  }
}
