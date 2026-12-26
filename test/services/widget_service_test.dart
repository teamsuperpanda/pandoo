import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/widget_snapshot.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/services/widget/widget_service.dart';
import 'package:pandoo/services/widget/widget_snapshot_sink.dart';

import '../helpers/test_helpers.dart';
import '../widgets/helpers/mock_box.dart';

class RecordingSink implements WidgetSnapshotSink {
  final List<String> documents = [];

  @override
  Future<void> write(String json) async => documents.add(json);
}

void main() {
  late Directory hiveDir;
  late Directory snapshotDir;
  late MockBox mockBox;

  setUpAll(() async {
    hiveDir = await initializeHiveForTesting();
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(SettingsAdapter());
    }
  });

  setUp(() async {
    snapshotDir = Directory.systemTemp.createTempSync('pandoo_widget_test_');
    mockBox = MockBox();
    StorageService.setTestInstance(mockBox);

    if (Hive.isBoxOpen(SettingsService.boxName)) {
      await Hive.box<Settings>(SettingsService.boxName).close();
    }
    await Hive.deleteBoxFromDisk(SettingsService.boxName);
    final settingsBox = await Hive.openBox<Settings>(SettingsService.boxName);
    SettingsService.setTestInstance(settingsBox);
    await SettingsService().init();
  });

  tearDown(() {
    snapshotDir.deleteSync(recursive: true);
  });

  tearDownAll(() async {
    await Hive.close();
    hiveDir.deleteSync(recursive: true);
  });

  test('writes the Today snapshot through the file sink', () async {
    await mockBox.putList(
      MockBox.createMockList(
        'Shopping',
        0,
        items: [TodoItem(text: 'Milk')],
        dueDate: DateTime(2026, 12, 11, 9),
        hasDueTime: true,
      ),
    );
    final sink = FileWidgetSnapshotSink(snapshotDir);

    await WidgetService(
      sink: sink,
      clock: () => DateTime(2026, 12, 11, 12),
    ).sync();

    final snapshot = WidgetSnapshot.decode(await sink.file.readAsString());
    expect(snapshot, isNotNull);
    expect(snapshot!.title, 'Today');
    expect(snapshot.items.single.text, 'Milk');
  });

  test('writes the chosen list and its name as the title', () async {
    await mockBox.putList(
      MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
    );
    await SettingsService().setWidgetListName('Shopping');
    final sink = RecordingSink();

    await WidgetService(sink: sink).sync();

    final snapshot = WidgetSnapshot.decode(sink.documents.single);
    expect(snapshot!.title, 'Shopping');
    expect(snapshot.items.single.text, 'Milk');
  });

  test('falls back to Today when the chosen list is gone', () async {
    await SettingsService().setWidgetListName('Gone');
    final sink = RecordingSink();

    await WidgetService(sink: sink).sync();

    expect(WidgetSnapshot.decode(sink.documents.single)!.title, 'Today');
    expect(SettingsService().getWidgetListName(), isNull);
  });

  test(
    'writes Today even when clearing the stale list setting fails',
    () async {
      await SettingsService().setWidgetListName('Gone');
      await Hive.box<Settings>(SettingsService.boxName).close();
      final sink = RecordingSink();

      await WidgetService(sink: sink).sync();

      expect(WidgetSnapshot.decode(sink.documents.single)!.title, 'Today');
      expect(SettingsService().getWidgetListName(), 'Gone');
    },
  );

  test('rewrites when the lists change after start', () async {
    final shopping = MockBox.createMockList('Shopping', 0);
    await mockBox.putList(shopping);
    final sink = RecordingSink();
    final service = WidgetService(
      sink: sink,
      clock: () => DateTime(2026, 12, 11, 12),
    );
    service.start();
    expect(await _settle(() => sink.documents.isNotEmpty), isTrue);

    await mockBox.putList(
      shopping.copyWith(
        dueDate: DateTime(2026, 12, 11, 9),
        items: [TodoItem(text: 'Milk')],
      ),
    );
    expect(await _settle(() => sink.documents.length >= 2), isTrue);

    expect(
      WidgetSnapshot.decode(sink.documents.last)!.items.single.text,
      'Milk',
    );
    service.stop();
  });

  testWidgets('rewrites the snapshot when the app resumes', (tester) async {
    final sink = RecordingSink();
    final service = WidgetService(sink: sink);
    service.start();
    expect(await _settle(() => sink.documents.isNotEmpty), isTrue);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(await _settle(() => sink.documents.length >= 2), isTrue);
    service.stop();
  });

  test('stop unsubscribes from storage changes', () async {
    final sink = RecordingSink();
    final service = WidgetService(sink: sink);
    service.start();
    expect(await _settle(() => sink.documents.isNotEmpty), isTrue);
    service.stop();

    await mockBox.putList(MockBox.createMockList('Shopping', 0));
    await _drain();

    expect(sink.documents, hasLength(1));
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
