// Benchmarks the large-library path described in ARCHITECTURE.md
// "Performance budgets". These are budgets, not micro-benchmarks: each
// threshold has headroom for a shared GitHub runner.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/list_card.dart';
import 'package:pandoo/widgets/lists/show_lists.dart';

import '../helpers/widget_wrapper.dart';

const _listCount = 50;
const _itemsPerList = 200;
const int _totalItems = _listCount * _itemsPerList;

/// Opening the box and reading every list and item, cold.
const _coldReadBudget = Duration(milliseconds: 2000);

/// A single add or toggle is a read-modify-write of one list. Kept wide
/// because `flutter test` runs other suites in parallel on a shared runner,
/// so the median is measured under CPU contention.
const _writeBudget = Duration(milliseconds: 100);

/// First frame of the 50-list home (visible cards only). The harness has no
/// raster thread, so this measures build and layout only. ~3x the local
/// measurement, enough headroom for a loaded shared runner.
const _homeBuildBudget = Duration(milliseconds: 750);

/// One rebuild of a 200-item list after a toggle (write plus rebuild).
const _detailRebuildBudget = Duration(milliseconds: 300);

void main() {
  late Directory hiveDir;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    hiveDir = Directory.systemTemp.createTempSync('pandoo_bench_');
    Hive.init(hiveDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ListModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TodoItemAdapter());
    }
    final box = await Hive.openBox<ListModel>(StorageService.listsBoxName);
    await box.putAll({
      for (var list = 0; list < _listCount; list++)
        'List $list': ListModel(
          name: 'List $list',
          order: list,
          items: [
            for (var item = 0; item < _itemsPerList; item++)
              TodoItem(text: 'Item $list-$item', id: 'item-$list-$item'),
          ],
        ),
    });
    await Hive.close();
  });

  tearDownAll(() async {
    await Hive.close();
    hiveDir.deleteSync(recursive: true);
  });

  Future<StorageService> openStorage() async {
    await StorageService().init(testPath: hiveDir.path);
    return StorageService();
  }

  test('cold read of 10,000 items', () async {
    final watch = Stopwatch()..start();
    final storage = await openStorage();
    final lists = storage.getAllLists();
    var items = 0;
    for (final list in lists) {
      items += storage.getList(list.name)!.items.length;
    }
    watch.stop();
    _report('cold read: ${lists.length} lists, $items items', watch.elapsed);

    expect(lists, hasLength(_listCount));
    expect(items, _totalItems);
    expect(watch.elapsed, lessThan(_coldReadBudget));
  });

  test('single add and single toggle stay under budget', () async {
    final storage = await openStorage();
    final list = storage.getList('List 0')!;
    final firstItemId = list.items.first.id;

    // Warm up both code paths before timing.
    await storage.addItemToList('List 0', 'warmup');
    await storage.toggleItemCompletion('List 0', firstItemId);

    final addTimes = <Duration>[];
    for (var i = 0; i < 20; i++) {
      final watch = Stopwatch()..start();
      await storage.addItemToList('List 0', 'benchmark add $i');
      addTimes.add(watch.elapsed);
    }

    final toggleTimes = <Duration>[];
    for (var i = 0; i < 20; i++) {
      final watch = Stopwatch()..start();
      await storage.toggleItemCompletion('List 0', firstItemId);
      toggleTimes.add(watch.elapsed);
    }

    final addMedian = _median(addTimes);
    final toggleMedian = _median(toggleTimes);
    _report('add median (20 samples)', addMedian);
    _report('toggle median (20 samples)', toggleMedian);

    expect(storage.getList('List 0')!.items.length, greaterThan(_itemsPerList));
    expect(addMedian, lessThan(_writeBudget));
    expect(toggleMedian, lessThan(_writeBudget));
  });

  group('frame build', () {
    late StorageService storage;

    setUp(() async {
      storage = await openStorage();
    });

    testWidgets('home list builds 50 cards', (tester) async {
      // Warm the l10n and binding caches so the timed frame measures the
      // list build, not one-time process setup.
      await tester.pumpWidget(wrapWithMaterialApp(const SizedBox()));
      final watch = Stopwatch()..start();
      await tester.pumpWidget(wrapWithMaterialApp(const ShowLists()));
      await tester.pump();
      watch.stop();
      final built = find.byType(ListCard).evaluate().length;
      _report('home list build: $built of $_listCount cards', watch.elapsed);

      expect(find.text('List 0'), findsOneWidget);
      expect(built, greaterThan(0));
      expect(built, lessThanOrEqualTo(_listCount));
      expect(watch.elapsed, lessThan(_homeBuildBudget));
    });

    testWidgets('detail list builds and rebuilds after a toggle', (
      tester,
    ) async {
      // List 1 is untouched by the other tests, so it still holds exactly
      // _itemsPerList items and its first item starts uncompleted.
      const listTitle = 'List 1';
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: listTitle)),
      );
      await tester.pump();

      final before = storage.getList(listTitle)!;
      final itemCount = before.items.length;
      final beforeCompleted = before.items.first.isCompleted;
      final itemId = before.items.first.id;
      expect(beforeCompleted, isFalse);
      final watch = Stopwatch()..start();
      // Hive's file I/O needs the real event loop inside a widget test.
      await tester.runAsync(
        () => storage.toggleItemCompletion(listTitle, itemId),
      );
      await tester.pump();
      watch.stop();
      _report(
        'detail toggle: write and rebuild ($itemCount items)',
        watch.elapsed,
      );

      final toggled = storage
          .getList(listTitle)!
          .items
          .firstWhere((item) => item.id == itemId);
      expect(toggled.isCompleted, isTrue);
      expect(find.byType(ListTile), findsWidgets);
      expect(find.text('Item 1-1'), findsOneWidget);
      expect(watch.elapsed, lessThan(_detailRebuildBudget));
    });
  });
}

void _report(String label, Duration elapsed) {
  stdout.writeln(
    '[benchmark] $label: ${elapsed.inMilliseconds} ms '
    '(${elapsed.inMicroseconds} us)',
  );
}

Duration _median(List<Duration> samples) {
  final sorted = [...samples]..sort();
  return sorted[sorted.length ~/ 2];
}
