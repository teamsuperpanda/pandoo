import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/global_search.dart';
import 'package:pandoo/models/list_model.dart';

ListModel _list(String name, List<String> texts, {int order = 0}) => ListModel(
  name: name,
  order: order,
  items: [for (final text in texts) TodoItem(text: text)],
);

void main() {
  group('normalizeSearchText', () {
    test('lowercases, strips diacritics and collapses whitespace', () {
      expect(normalizeSearchText('  Café   CRÈME '), 'cafe creme');
      expect(normalizeSearchText('naïve résumé'), 'naive resume');
      expect(normalizeSearchText('Über'), 'uber');
    });

    test('strips decomposed combining marks', () {
      expect(normalizeSearchText('e\u0301cole'), 'ecole');
    });

    test('keeps CJK and emoji content intact', () {
      expect(normalizeSearchText('明日の会議'), '明日の会議');
      expect(normalizeSearchText('Party 🎉'), 'party 🎉');
    });
  });

  group('highlightRanges', () {
    test('finds an unaccented token in accented text', () {
      expect(highlightRanges('Café crème', 'cafe'), [
        [0, 4],
      ]);
    });

    test('highlights the word a typo token stood in for', () {
      expect(highlightRanges('pick up receipt', 'receit'), [
        [8, 15],
      ]);
    });

    test('maps an expanding character back to its full source range', () {
      expect(highlightRanges('Straße', 'strasse'), [
        [0, 6],
      ]);
    });

    test('returns sorted ranges for every occurrence', () {
      expect(highlightRanges('milk and milk', 'milk'), [
        [0, 4],
        [9, 13],
      ]);
    });

    test('returns nothing when no token matches', () {
      expect(highlightRanges('Groceries', 'milk'), isEmpty);
      expect(highlightRanges('Groceries', '   '), isEmpty);
    });

    test('highlights past emoji without shifting or overrunning', () {
      expect(highlightRanges('party 🎉🎉 milk', 'milk'), [
        [11, 15],
      ]);
    });

    test('highlights an emoji query over a row holding emoji', () {
      expect(highlightRanges('Cake 🎉', '🎉'), [
        [5, 7],
      ]);
      expect(highlightRanges('🎉🎉 milk', '🎉'), [
        [0, 4],
      ]);
    });

    test('highlights a typo word in a row holding emoji', () {
      expect(highlightRanges('party 🎉 receipt', 'receit'), [
        [9, 16],
      ]);
    });
  });

  group('searchLists', () {
    test('returns nothing for an empty query', () {
      final lists = [
        _list('Groceries', ['Milk']),
      ];
      expect(searchLists(lists: lists, query: '   '), isEmpty);
    });

    test('requires every token in any order', () {
      final lists = [
        _list('Taxes', ['2025 tax return', '2025 only']),
      ];
      final groups = searchLists(lists: lists, query: 'tax 2025');

      expect(groups, hasLength(1));
      expect(groups.single.items.map((match) => match.item.text), [
        '2025 tax return',
      ]);
    });

    test('matches accented content from an unaccented query', () {
      final lists = [
        _list('Food', ['Café crème', 'naïve résumé']),
      ];
      final groups = searchLists(lists: lists, query: 'cafe');

      expect(groups.single.items.single.item.text, 'Café crème');
    });

    test('matches CJK text', () {
      final lists = [
        _list('予定', ['明日の会議', '買い物']),
      ];
      final groups = searchLists(lists: lists, query: '会議');

      expect(groups.single.items.single.item.text, '明日の会議');
    });

    test('matches emoji text', () {
      final lists = [
        _list('Party', ['Cake 🎉', 'Napkins']),
      ];
      final groups = searchLists(lists: lists, query: '🎉');

      expect(groups.single.items.single.item.text, 'Cake 🎉');
    });

    test('allows one edit for tokens longer than four characters', () {
      final lists = [
        _list('Errands', ['pick up receipt', 'buy milk']),
      ];
      final groups = searchLists(lists: lists, query: 'receit');

      expect(groups.single.items.single.item.text, 'pick up receipt');
    });

    test('does not apply typo tolerance to short tokens', () {
      final lists = [
        _list('Words', ['the cat']),
      ];
      expect(searchLists(lists: lists, query: 'teh'), isEmpty);
    });

    test('excludes archived items by default and includes them on request', () {
      final lists = [
        ListModel(
          name: 'Archive',
          order: 0,
          items: [
            TodoItem(text: 'old note', isArchived: true),
            TodoItem(text: 'old reminder'),
          ],
        ),
      ];

      expect(
        searchLists(lists: lists, query: 'old').single.items,
        hasLength(1),
      );
      expect(
        searchLists(
          lists: lists,
          query: 'old',
          includeArchived: true,
        ).single.items,
        hasLength(2),
      );
    });

    test('ranks a list name match above an item text match', () {
      final lists = [
        _list('Groceries', ['milk']),
        _list('Milk run', []),
      ];
      final groups = searchLists(lists: lists, query: 'milk');

      expect(groups.first.list.name, 'Milk run');
      expect(groups.first.nameMatch, isTrue);
      expect(groups.last.list.name, 'Groceries');
    });

    test('keeps a name-matched list with no item matches', () {
      final lists = [
        _list('Milk run', ['bread']),
      ];
      final groups = searchLists(lists: lists, query: 'milk');

      expect(groups.single.items, isEmpty);
      expect(groups.single.nameMatch, isTrue);
    });

    test('keeps list order when name matches tie', () {
      final lists = [_list('Milk one', []), _list('Milk two', [])];
      final groups = searchLists(lists: lists, query: 'milk');

      expect(groups.map((group) => group.list.name), ['Milk one', 'Milk two']);
    });

    test('orders item matches newest first and groups by recency', () {
      final lists = [
        _list('Older', ['note 0', 'note 1', 'note 2', 'note 3', 'note 4']),
        _list('Newer', [
          for (var index = 0; index < 8; index++) 'other $index',
          'note now',
        ]),
      ];
      final groups = searchLists(lists: lists, query: 'note');

      expect(groups.first.list.name, 'Newer');
      expect(groups.last.items.map((match) => match.position), [4, 3, 2, 1, 0]);
    });
  });
}
