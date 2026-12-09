import 'package:pandoo/models/list_model.dart';

/// One item that matched a global search, with its index in the list.
class SearchItemMatch {
  const SearchItemMatch({required this.item, required this.position});

  final TodoItem item;
  final int position;
}

/// A list that matched a global search, either by name or through its items.
class SearchGroup {
  const SearchGroup({
    required this.list,
    required this.nameMatch,
    required this.items,
  });

  final ListModel list;
  final bool nameMatch;
  final List<SearchItemMatch> items;

  int get bestPosition => items.isEmpty ? -1 : items.first.position;
}

const _combiningMarkStart = 0x0300;
const _combiningMarkEnd = 0x036F;

const _diacritics = <String, String>{
  'à': 'a',
  'á': 'a',
  'â': 'a',
  'ã': 'a',
  'ä': 'a',
  'å': 'a',
  'ā': 'a',
  'ă': 'a',
  'ą': 'a',
  'ç': 'c',
  'ć': 'c',
  'č': 'c',
  'ď': 'd',
  'đ': 'd',
  'è': 'e',
  'é': 'e',
  'ê': 'e',
  'ë': 'e',
  'ē': 'e',
  'ĕ': 'e',
  'ė': 'e',
  'ę': 'e',
  'ě': 'e',
  'ğ': 'g',
  'ì': 'i',
  'í': 'i',
  'î': 'i',
  'ï': 'i',
  'ī': 'i',
  'į': 'i',
  'ı': 'i',
  'ł': 'l',
  'ñ': 'n',
  'ń': 'n',
  'ň': 'n',
  'ò': 'o',
  'ó': 'o',
  'ô': 'o',
  'õ': 'o',
  'ö': 'o',
  'ø': 'o',
  'ō': 'o',
  'ő': 'o',
  'ŕ': 'r',
  'ř': 'r',
  'ś': 's',
  'š': 's',
  'ş': 's',
  'ť': 't',
  'ù': 'u',
  'ú': 'u',
  'û': 'u',
  'ü': 'u',
  'ū': 'u',
  'ů': 'u',
  'ű': 'u',
  'ý': 'y',
  'ÿ': 'y',
  'ź': 'z',
  'ż': 'z',
  'ž': 'z',
  'æ': 'ae',
  'œ': 'oe',
  'ß': 'ss',
  'þ': 'th',
  'ð': 'd',
};

/// Lowercases, strips diacritics and collapses whitespace so a query and the
/// content it is matched against compare on the same footing.
String normalizeSearchText(String input) {
  final lower = input.toLowerCase();
  final buffer = StringBuffer();
  for (final rune in lower.runes) {
    if (rune >= _combiningMarkStart && rune <= _combiningMarkEnd) continue;
    final char = String.fromCharCode(rune);
    buffer.write(_diacritics[char] ?? char);
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// Splits a query into normalized tokens, dropping empties.
List<String> searchTokens(String query) {
  final normalized = normalizeSearchText(query);
  if (normalized.isEmpty) return const [];
  return normalized.split(' ');
}

/// Returns the matching lists grouped by list, ranked with name matches first
/// and then by the recency of their best item (later in the list is newer).
List<SearchGroup> searchLists({
  required List<ListModel> lists,
  required String query,
  bool includeArchived = false,
}) {
  final tokens = searchTokens(query);
  if (tokens.isEmpty) return const [];

  final groups = <SearchGroup>[];
  for (final list in lists) {
    final name = normalizeSearchText(list.name);
    final nameWords = name.split(' ');
    final nameMatch = tokens.every((token) => _matches(token, name, nameWords));

    final matches = <SearchItemMatch>[];
    for (var index = 0; index < list.items.length; index++) {
      final item = list.items[index];
      if (item.isArchived && !includeArchived) continue;
      final text = normalizeSearchText(item.text);
      final words = text.split(' ');
      if (tokens.every((token) => _matches(token, text, words))) {
        matches.add(SearchItemMatch(item: item, position: index));
      }
    }

    if (!nameMatch && matches.isEmpty) continue;
    matches.sort((a, b) => b.position.compareTo(a.position));
    groups.add(SearchGroup(list: list, nameMatch: nameMatch, items: matches));
  }

  groups.sort((a, b) {
    if (a.nameMatch != b.nameMatch) return a.nameMatch ? -1 : 1;
    return b.bestPosition.compareTo(a.bestPosition);
  });
  return groups;
}

bool _matches(String token, String haystack, List<String> words) {
  if (haystack.contains(token)) return true;
  if (token.length <= 4) return false;
  for (final word in words) {
    if (_isOneEditOrLess(token, word)) return true;
  }
  return false;
}

/// True when [a] and [b] differ by at most one insert, delete or substitute.
bool _isOneEditOrLess(String a, String b) {
  final shorter = a.length <= b.length ? a : b;
  final longer = a.length <= b.length ? b : a;
  if (longer.length - shorter.length > 1) return false;
  var first = 0;
  while (first < shorter.length && shorter[first] == longer[first]) {
    first++;
  }
  if (first == shorter.length) return true;
  if (shorter.length == longer.length) {
    return shorter.substring(first + 1) == longer.substring(first + 1);
  }
  return shorter.substring(first) == longer.substring(first + 1);
}
