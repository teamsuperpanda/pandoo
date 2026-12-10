import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/tags.dart';
import 'package:pandoo/models/list_model.dart';

void main() {
  group('normalizeTag', () {
    test('trims, collapses inner whitespace and lower-cases', () {
      expect(normalizeTag('  Work  '), 'work');
      expect(normalizeTag('Home   Depot'), 'home depot');
      expect(normalizeTag('WORK'), 'work');
    });

    test('rejects blank and over-long input instead of throwing', () {
      expect(normalizeTag('   '), isNull);
      expect(normalizeTag('x' * (maxTagLength + 1)), isNull);
      expect(normalizeTag('x' * maxTagLength), 'x' * maxTagLength);
    });
  });

  group('parseTags', () {
    test('splits on commas and whitespace and de-duplicates', () {
      expect(parseTags('Work, work ,home'), ['work', 'home']);
      expect(parseTags('a b,a'), ['a', 'b']);
      expect(parseTags('   '), isEmpty);
    });

    test('caps the number of tags', () {
      final parsed = parseTags([for (var i = 0; i < 20; i++) 't$i'].join(','));
      expect(parsed, hasLength(maxTagsPerItem));
    });
  });

  group('normalizeTags', () {
    test('canonicalises, de-duplicates and keeps the order', () {
      expect(normalizeTags([' Work ', 'home', 'work']), ['work', 'home']);
    });

    test('drops invalid entries and anything past the cap', () {
      expect(
        normalizeTags([
          '',
          '  ',
          'x' * (maxTagLength + 1),
          for (var i = 0; i < maxTagsPerItem + 3; i++) 't$i',
        ]),
        hasLength(maxTagsPerItem),
      );
    });
  });

  group('tagCounts', () {
    test('counts live items per tag across lists, ordered alphabetically', () {
      final lists = [
        ListModel(
          name: 'One',
          order: 0,
          items: [
            TodoItem(text: 'a', tags: const ['work', 'home']),
            TodoItem(text: 'b', tags: const ['work']),
            TodoItem(text: 'c', tags: const ['work'], isArchived: true),
          ],
        ),
        ListModel(
          name: 'Two',
          order: 1,
          items: [
            TodoItem(text: 'd', tags: const ['home']),
          ],
        ),
      ];

      expect(tagCounts(lists), {'home': 2, 'work': 2});
    });

    test('is empty when nothing is tagged', () {
      expect(tagCounts([ListModel(name: 'Empty', order: 0)]), isEmpty);
    });
  });
}
