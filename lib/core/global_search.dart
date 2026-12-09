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
  return SearchIndex(
    lists,
  ).search(query: query, includeArchived: includeArchived);
}

/// A [searchLists] index over a snapshot of the lists.
///
/// The normalised name and text of every item are computed once when the index
/// is built, so each keystroke only compares tokens instead of re-normalising
/// the whole library. Rebuild it when the lists change.
class SearchIndex {
  SearchIndex(List<ListModel> lists)
    : _lists = [for (final list in lists) _IndexedList(list)];

  final List<_IndexedList> _lists;

  List<SearchGroup> search({
    required String query,
    bool includeArchived = false,
  }) {
    final tokens = searchTokens(query);
    if (tokens.isEmpty) return const [];

    final groups = <({int order, SearchGroup group})>[];
    var order = 0;
    for (final list in _lists) {
      final nameMatch = tokens.every(
        (token) => _matches(token, list.name, list.nameWords),
      );

      final matches = <SearchItemMatch>[];
      for (final indexed in list.items) {
        if (indexed.item.isArchived && !includeArchived) continue;
        if (tokens.every(
          (token) => _matches(token, indexed.text, indexed.words),
        )) {
          matches.add(
            SearchItemMatch(item: indexed.item, position: indexed.position),
          );
        }
      }

      if (!nameMatch && matches.isEmpty) continue;
      matches.sort((a, b) => b.position.compareTo(a.position));
      groups.add((
        order: order++,
        group: SearchGroup(
          list: list.list,
          nameMatch: nameMatch,
          items: matches,
        ),
      ));
    }

    groups.sort((a, b) {
      if (a.group.nameMatch != b.group.nameMatch) {
        return a.group.nameMatch ? -1 : 1;
      }
      final byPosition = b.group.bestPosition.compareTo(a.group.bestPosition);
      if (byPosition != 0) return byPosition;
      return a.order.compareTo(b.order);
    });
    return [for (final entry in groups) entry.group];
  }
}

class _IndexedList {
  _IndexedList(this.list)
    : name = normalizeSearchText(list.name),
      items = [
        for (var index = 0; index < list.items.length; index++)
          _IndexedItem(list.items[index], index),
      ] {
    nameWords = name.split(' ');
  }

  final ListModel list;
  final String name;
  late final List<String> nameWords;
  final List<_IndexedItem> items;
}

class _IndexedItem {
  _IndexedItem(this.item, this.position)
    : text = normalizeSearchText(item.text) {
    words = text.split(' ');
  }

  final TodoItem item;
  final int position;
  final String text;
  late final List<String> words;
}

/// The offsets in [text] matched by the tokens of [query].
///
/// Ranges are located on the same normalised text the search matches, so an
/// unaccented token still highlights "Café" and a one-edit token still
/// highlights the word it stood in for, then mapped back to the original
/// offsets. Sorted, non-overlapping and merged.
List<List<int>> highlightRanges(String text, String query) {
  final tokens = searchTokens(query);
  if (tokens.isEmpty) return const [];

  final mapped = _MappedText(text);
  final ranges = <List<int>>[
    for (final token in tokens) ...mapped.locate(token),
  ]..sort((a, b) => a[0].compareTo(b[0]));

  final merged = <List<int>>[];
  for (final range in ranges) {
    if (merged.isNotEmpty && range[0] <= merged.last[1]) {
      if (range[1] > merged.last[1]) merged.last[1] = range[1];
    } else {
      merged.add(range);
    }
  }
  return merged;
}

/// [normalizeSearchText] with a record of which original character produced
/// each normalised one, so a match can be reported against the source text.
class _MappedText {
  _MappedText(String input) {
    final buffer = StringBuffer();
    var offset = 0;
    var spaceStart = -1;
    var spaceEnd = -1;
    for (final rune in input.runes) {
      final charStart = offset;
      final char = String.fromCharCode(rune);
      offset += char.length;
      for (final lowered in char.toLowerCase().runes) {
        if (lowered >= _combiningMarkStart && lowered <= _combiningMarkEnd) {
          continue;
        }
        final letter =
            _diacritics[String.fromCharCode(lowered)] ??
            String.fromCharCode(lowered);
        for (final mapped in letter.runes) {
          final out = String.fromCharCode(mapped);
          if (out.trim().isEmpty) {
            if (buffer.isNotEmpty && spaceStart < 0) {
              spaceStart = charStart;
              spaceEnd = offset;
            }
            continue;
          }
          if (spaceStart >= 0) {
            buffer.write(' ');
            _starts.add(spaceStart);
            _ends.add(spaceEnd);
            spaceStart = -1;
          }
          buffer.write(out);
          // One entry per output code unit: locate() indexes these lists with
          // indexOf offsets, so an astral character must consume two entries.
          for (var unit = 0; unit < out.length; unit++) {
            _starts.add(charStart);
            _ends.add(offset);
          }
        }
      }
    }
    text = buffer.toString();
  }

  final List<int> _starts = [];
  final List<int> _ends = [];
  late final String text;

  /// Ranges of [text] hit by [token], as offsets in the original input.
  List<List<int>> locate(String token) {
    final ranges = <List<int>>[];
    var from = 0;
    while (true) {
      final found = text.indexOf(token, from);
      if (found < 0) break;
      ranges.add([_starts[found], _ends[found + token.length - 1]]);
      from = found + token.length;
    }
    if (ranges.isNotEmpty || token.length <= 4) return ranges;
    for (final word in _words()) {
      if (!_isOneEditOrLess(token, word.text)) continue;
      ranges.add([_starts[word.start], _ends[word.end - 1]]);
    }
    return ranges;
  }

  Iterable<({String text, int start, int end})> _words() sync* {
    var start = 0;
    for (var end = 0; end <= text.length; end++) {
      if (end < text.length && text[end] != ' ') continue;
      if (end > start) {
        yield (text: text.substring(start, end), start: start, end: end);
      }
      start = end + 1;
    }
  }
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
