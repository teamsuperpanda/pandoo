import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/core/widget_snapshot.dart';
import 'package:pandoo/models/list_model.dart';

TodoItem item(
  String text, {
  bool completed = false,
  bool archived = false,
  int order = 0,
}) {
  return TodoItem(
    text: text,
    isCompleted: completed,
    isArchived: archived,
    order: order,
  );
}

ListModel list(
  String name,
  List<TodoItem> items, {
  DateTime? dueDate,
  bool hasDueTime = false,
}) => ListModel(
  name: name,
  order: 0,
  items: items,
  dueDate: dueDate,
  hasDueTime: hasDueTime,
);

void main() {
  group('buildWidgetSnapshot', () {
    test('Today keeps only open items due today, earliest first', () {
      final now = DateTime(2026, 12, 11, 12);
      final lists = [
        list(
          'Shopping',
          [
            item('Evening'),
            item('Done', completed: true),
            item('Archived', archived: true),
          ],
          dueDate: DateTime(2026, 12, 11, 18),
          hasDueTime: true,
        ),
        list(
          'Work',
          [item('Morning')],
          dueDate: DateTime(2026, 12, 11, 9),
          hasDueTime: true,
        ),
        list(
          'Tomorrow',
          [item('Later')],
          dueDate: DateTime(2026, 12, 12, 9),
          hasDueTime: true,
        ),
        list('Someday', [item('Undated')]),
      ];

      final snapshot = buildWidgetSnapshot(
        lists: lists,
        listName: null,
        title: 'Today',
        now: now,
      );

      expect(snapshot.title, 'Today');
      expect(snapshot.openUri, Uri.parse('pandoo://today'));
      expect(snapshot.items.map((entry) => entry.text), ['Morning', 'Evening']);
      expect(
        snapshot.items.first.due,
        DateTime(2026, 12, 11, 9).toUtc().toIso8601String(),
      );
    });

    test('a list keeps its open items in manual order and caps the count', () {
      final lists = [
        list(
          'Shopping',
          [
            for (var order = 0; order < widgetMaxItems + 2; order++)
              item('Item $order', order: order),
            item('Done', completed: true, order: -1),
            item('Archived', archived: true, order: -1),
          ],
          dueDate: DateTime(2026, 12, 11, 9),
          hasDueTime: true,
        ),
      ];

      final snapshot = buildWidgetSnapshot(
        lists: lists,
        listName: 'Shopping',
        title: 'Shopping',
        now: DateTime(2026, 12, 11),
      );

      expect(snapshot.items, hasLength(widgetMaxItems));
      expect(snapshot.items.map((entry) => entry.text), [
        for (var order = 0; order < widgetMaxItems; order++) 'Item $order',
      ]);
      expect(
        snapshot.items.first.due,
        DateTime(2026, 12, 11, 9).toUtc().toIso8601String(),
      );
    });

    test('percent-encodes a list name and keeps its links parseable', () {
      final due = DateTime.utc(2026, 12, 11, 9, 30);
      final entry = item('Milk');
      final lists = [
        list('Shopping List', [entry], dueDate: due, hasDueTime: true),
      ];

      final snapshot = buildWidgetSnapshot(
        lists: lists,
        listName: 'Shopping List',
        title: 'Shopping List',
        now: DateTime(2026, 12, 11),
      );

      expect(
        snapshot.openUri,
        Uri.parse('pandoo://list/Shopping%20List'),
        reason: 'the name must survive a native widget building the URL',
      );
      expect(
        parseDeepLink(snapshot.openUri),
        isA<OpenListLink>().having(
          (link) => link.listName,
          'listName',
          'Shopping List',
        ),
      );

      final complete = snapshot.items.single;
      expect(
        parseDeepLink(complete.completeUri),
        isA<CompleteItemLink>()
            .having((link) => link.listName, 'listName', 'Shopping List')
            .having((link) => link.itemId, 'itemId', entry.id),
      );
      expect(complete.due, '2026-12-11T09:30:00.000Z');
    });

    test('an unknown list writes an empty snapshot instead of throwing', () {
      final snapshot = buildWidgetSnapshot(
        lists: const [],
        listName: 'Gone',
        title: 'Gone',
        now: DateTime(2026, 12, 11),
      );

      expect(snapshot.items, isEmpty);
    });
  });

  group('WidgetSnapshot', () {
    final snapshot = WidgetSnapshot(
      title: 'Shopping',
      openUri: Uri.parse('pandoo://list/Shopping'),
      items: [
        WidgetSnapshotItem(
          id: 'item_1',
          text: 'Milk',
          due: '2026-12-11T09:30:00.000Z',
          completeUri: buildCompleteItemLink(
            listName: 'Shopping',
            itemId: 'item_1',
          ),
        ),
      ],
    );

    test('round trips through its JSON document', () {
      final decoded = WidgetSnapshot.decode(snapshot.encode());

      expect(decoded, isNotNull);
      expect(decoded!.title, snapshot.title);
      expect(decoded.openUri, snapshot.openUri);
      final decodedItem = decoded.items.single;
      expect(decodedItem.id, 'item_1');
      expect(decodedItem.text, 'Milk');
      expect(decodedItem.due, '2026-12-11T09:30:00.000Z');
      expect(decodedItem.completeUri, snapshot.items.single.completeUri);
    });

    test('decodes a missing or malformed document as null', () {
      expect(WidgetSnapshot.decode(null), isNull);
      expect(WidgetSnapshot.decode(''), isNull);
      expect(WidgetSnapshot.decode('{'), isNull);
      expect(WidgetSnapshot.decode('{"title": 1}'), isNull);
    });
  });
}
