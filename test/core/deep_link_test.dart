import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/deep_link.dart';

void main() {
  group('parseDeepLink', () {
    test('opens a list by name', () {
      final link = parseDeepLink(Uri.parse('pandoo://list/Shopping'));

      expect(
        link,
        isA<OpenListLink>().having((l) => l.listName, 'listName', 'Shopping'),
      );
    });

    test('decodes a percent-encoded list name', () {
      final link = parseDeepLink(Uri.parse('pandoo://list/Shopping%20List'));

      expect(
        link,
        isA<OpenListLink>().having(
          (l) => l.listName,
          'listName',
          'Shopping List',
        ),
      );
    });

    test('opens the list that contains an item', () {
      final link = parseDeepLink(
        Uri.parse('pandoo://list/Shopping/item/item_42'),
      );

      expect(
        link,
        isA<OpenItemLink>()
            .having((l) => l.listName, 'listName', 'Shopping')
            .having((l) => l.itemId, 'itemId', 'item_42'),
      );
    });

    test('adds an item from the query string', () {
      final link = parseDeepLink(
        Uri.parse('pandoo://list/Shopping/add?text=Milk%20and%20eggs'),
      );

      expect(
        link,
        isA<AddItemLink>()
            .having((l) => l.listName, 'listName', 'Shopping')
            .having((l) => l.text, 'text', 'Milk and eggs'),
      );
    });

    test('opens Today', () {
      expect(parseDeepLink(Uri.parse('pandoo://today')), isA<OpenTodayLink>());
      expect(parseDeepLink(Uri.parse('pandoo://today/')), isA<OpenTodayLink>());
    });

    test('opens quick add with the shared text', () {
      expect(
        parseDeepLink(Uri.parse('pandoo://quick-add?text=Milk%20and%20eggs')),
        isA<QuickAddLink>().having((l) => l.text, 'text', 'Milk and eggs'),
      );
    });

    test('opens an empty quick add', () {
      expect(
        parseDeepLink(Uri.parse('pandoo://quick-add')),
        isA<QuickAddLink>().having((l) => l.text, 'text', ''),
      );
    });

    test('builds the link the intent handler opens', () {
      final link = parseDeepLink(buildQuickAddLink('Pay rent 5pm'));

      expect(
        link,
        isA<QuickAddLink>().having((l) => l.text, 'text', 'Pay rent 5pm'),
      );
    });

    test('rejects a quick add with a path', () {
      expect(parseDeepLink(Uri.parse('pandoo://quick-add/x')), isNull);
    });

    test('rejects a missing list name', () {
      expect(parseDeepLink(Uri.parse('pandoo://list')), isNull);
      expect(parseDeepLink(Uri.parse('pandoo://list/')), isNull);
    });

    test('rejects an empty item id', () {
      expect(parseDeepLink(Uri.parse('pandoo://list/Shopping/item')), isNull);
      expect(parseDeepLink(Uri.parse('pandoo://list/Shopping/item/')), isNull);
    });

    test('rejects add without text', () {
      expect(parseDeepLink(Uri.parse('pandoo://list/Shopping/add')), isNull);
      expect(
        parseDeepLink(Uri.parse('pandoo://list/Shopping/add?text=%20')),
        isNull,
      );
    });

    test('completes an item from a widget link', () {
      final link = parseDeepLink(
        buildCompleteItemLink(listName: 'Shopping List', itemId: 'item_42'),
      );

      expect(
        link,
        isA<CompleteItemLink>()
            .having((l) => l.listName, 'listName', 'Shopping List')
            .having((l) => l.itemId, 'itemId', 'item_42'),
      );
    });

    test('rejects a completion without an item id', () {
      expect(
        parseDeepLink(Uri.parse('pandoo://list/Shopping/complete')),
        isNull,
      );
      expect(
        parseDeepLink(Uri.parse('pandoo://list/Shopping/item/x/done')),
        isNull,
      );
    });

    test('rejects unknown hosts and paths', () {
      expect(parseDeepLink(Uri.parse('pandoo://unknown/x')), isNull);
      expect(parseDeepLink(Uri.parse('pandoo://list/Shopping/other')), isNull);
      expect(
        parseDeepLink(Uri.parse('pandoo://list/Shopping/item/item_42/extra')),
        isNull,
      );
      expect(parseDeepLink(Uri.parse('pandoo://today/x')), isNull);
      expect(parseDeepLink(Uri.parse('pandoo://')), isNull);
    });

    test('rejects another scheme', () {
      expect(parseDeepLink(Uri.parse('https://list/Shopping')), isNull);
      expect(parseDeepLink(Uri.parse('other://list/Shopping')), isNull);
    });
  });
}
