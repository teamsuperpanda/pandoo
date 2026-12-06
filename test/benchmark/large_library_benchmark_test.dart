// Benchmarks the large-library path described in ARCHITECTURE.md
// "Performance budgets". These are budgets, not micro-benchmarks: each
// threshold has headroom for a shared GitHub runner.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/show_lists.dart';

import '../helpers/widget_wrapper.dart';

const _listCount = 50;
const _itemsPerList = 200;
const int _totalItems = _listCount * _itemsPerList;

/// Opening the box and reading every list and item, cold.
const _coldReadBudget = Duration(milliseconds: 2000);

/// A single add or toggle is a read-modify-write of one list.
const _writeBudget = Duration(milliseconds: 100);

/// One build pass of the biggest screen in the widget harness. The test
/// harness has no raster thread, so this measures build and layout only.
const _frameBudget = Duration(milliseconds: 2000);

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
    setUp(() async {
      await openStorage();
    });

    testWidgets('home list builds 50 cards', (tester) async {
      final watch = Stopwatch()..start();
      await tester.pumpWidget(wrapWithMaterialApp(const ShowLists()));
      await tester.pump();
      watch.stop();
      _report('home list build: $_listCount cards', watch.elapsed);

      expect(find.text('List 0'), findsOneWidget);
      expect(watch.elapsed, lessThan(_frameBudget));
    });

    testWidgets('detail list builds and rebuilds after a toggle', (
      tester,
    ) async {
      final storage = await openStorage();
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'List 0')),
      );
      await tester.pump();

      final itemId = storage.getList('List 0')!.items.first.id;
      final watch = Stopwatch()..start();
      // Hive's file I/O needs the real event loop inside a widget test.
      await tester.runAsync(
        () => storage.toggleItemCompletion('List 0', itemId),
      );
      await tester.pump();
      watch.stop();
      _report(
        'detail toggle: write and rebuild ($_itemsPerList items)',
        watch.elapsed,
      );

      expect(watch.elapsed, lessThan(_frameBudget));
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
