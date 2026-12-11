/// One navigation target decoded from a `pandoo://` link.
sealed class DeepLink {
  const DeepLink();
}

/// `pandoo://list/<name>`
class OpenListLink extends DeepLink {
  const OpenListLink(this.listName);

  final String listName;
}

/// `pandoo://list/<name>/item/<itemId>`
class OpenItemLink extends DeepLink {
  const OpenItemLink({required this.listName, required this.itemId});

  final String listName;
  final String itemId;
}

/// `pandoo://list/<name>/add?text=<item>`
class AddItemLink extends DeepLink {
  const AddItemLink({required this.listName, required this.text});

  final String listName;
  final String text;
}

/// `pandoo://today`
class OpenTodayLink extends DeepLink {
  const OpenTodayLink();
}

/// `pandoo://list/<name>/item/<itemId>/complete`
///
/// Sent by a home-screen widget checkbox. Unlike [OpenItemLink] it does work:
/// the handler marks the item complete before opening its list.
class CompleteItemLink extends DeepLink {
  const CompleteItemLink({required this.listName, required this.itemId});

  final String listName;
  final String itemId;
}

/// Builds the link that completes one item.
Uri buildCompleteItemLink({required String listName, required String itemId}) =>
    Uri(
      scheme: deepLinkScheme,
      host: 'list',
      pathSegments: [listName, 'item', itemId, 'complete'],
    );

/// `pandoo://quick-add?text=<item>`
class QuickAddLink extends DeepLink {
  const QuickAddLink(this.text);

  /// Empty when the screen is opened without a shared or typed line.
  final String text;
}

/// The host of the quick-add route.
const String quickAddHost = 'quick-add';

/// Builds the link that opens the quick-add preview with [text].
Uri buildQuickAddLink(String text) => Uri(
  scheme: deepLinkScheme,
  host: quickAddHost,
  queryParameters: {'text': text},
);

/// The only URL scheme Pandoo registers.
const String deepLinkScheme = 'pandoo';

/// The list name the `today` route opens.
const String todayListName = 'Today';

/// Parses [uri] into a [DeepLink], or null when it is not a valid Pandoo link.
///
/// Lists are keyed by name, so a link's id is the list name, percent-encoded.
DeepLink? parseDeepLink(Uri uri) {
  if (uri.scheme != deepLinkScheme) return null;
  final segments = uri.pathSegments.where((segment) => segment.isNotEmpty);

  switch (uri.host) {
    case 'today':
      return segments.isEmpty ? const OpenTodayLink() : null;
    case quickAddHost:
      if (segments.isNotEmpty) return null;
      return QuickAddLink(uri.queryParameters['text']?.trim() ?? '');
    case 'list':
      final parts = segments.toList();
      if (parts.isEmpty) return null;
      final listName = parts.first;
      if (parts.length == 1) return OpenListLink(listName);
      if (parts.length == 3 && parts[1] == 'item' && parts[2].isNotEmpty) {
        return OpenItemLink(listName: listName, itemId: parts[2]);
      }
      if (parts.length == 4 &&
          parts[1] == 'item' &&
          parts[2].isNotEmpty &&
          parts[3] == 'complete') {
        return CompleteItemLink(listName: listName, itemId: parts[2]);
      }
      if (parts.length == 2 && parts[1] == 'add') {
        final text = uri.queryParameters['text']?.trim() ?? '';
        return text.isEmpty
            ? null
            : AddItemLink(listName: listName, text: text);
      }
      return null;
    default:
      return null;
  }
}
