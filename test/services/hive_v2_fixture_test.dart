import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/models/list_model.dart';

/// Proves the committed v2 fixture is really name-keyed before any migration
/// runs, so the migration test cannot pass by migrating data this code wrote
/// itself.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory hiveDir;

  setUp(() {
    hiveDir = Directory.systemTemp.createTempSync('pandoo_hive_v2_raw_');
    File(
      'test/fixtures/hive_v2/lists.hive',
    ).copySync('${hiveDir.path}/lists.hive');
    Hive.init(hiveDir.path);
    Hive.registerAdapter(ListModelAdapter());
    Hive.registerAdapter(TodoItemAdapter());
  });

  tearDown(() async {
    await Hive.close();
    hiveDir.deleteSync(recursive: true);
  });

  test('the fixture is keyed by list name, not by id', () async {
    final box = await Hive.openBox<ListModel>('lists', crashRecovery: false);

    expect(box.keys, unorderedEquals(['Groceries', 'Work']));
    for (final key in box.keys) {
      final list = box.get(key)!;
      expect(key, list.name);
      expect(list.id, startsWith('list_'));
    }
  });
}
