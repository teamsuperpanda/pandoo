import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/core/os_intent.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/agenda_screen.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/quick_add_screen.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';

/// The single entry point every `pandoo://` link goes through: notifications,
/// widgets, shortcuts and intents all call [handleUri].
class DeepLinkService {
  factory DeepLinkService() => _instance;
  DeepLinkService._();
  static final DeepLinkService _instance = DeepLinkService._();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  final _controller = StreamController<Uri>.broadcast();
  StreamSubscription<Uri>? _subscription;

  Stream<Uri> get links => _controller.stream;

  /// Starts delivering platform links. `uriLinkStream` also replays the link
  /// that launched a cold start. [linkStream] lets tests inject the platform.
  void start({Stream<Uri>? linkStream}) {
    unawaited(_subscription?.cancel());
    _subscription = (linkStream ?? AppLinks().uriLinkStream).listen(
      _controller.add,
    );
  }

  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  /// Opens [uri], or shows a message when its target is missing.
  Future<void> handleUri(Uri uri) async {
    final navigator = navigatorKey.currentState;
    final context = navigatorKey.currentContext;
    if (navigator == null || context == null) return;
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return;
    final storage = StorageService();
    final lists = storage.getAllLists();

    switch (parseDeepLink(uri)) {
      case null:
        _showMessage(l10n.deepLinkNotFoundTitle, l10n.deepLinkInvalid);
      case OpenListLink(:final listName):
        final list = findListByName(lists, listName);
        if (list == null) {
          _showMessage(
            l10n.deepLinkNotFoundTitle,
            l10n.deepLinkListNotFound(listName),
          );
          return;
        }
        _openList(navigator, list.name);
      case OpenItemLink(:final listName, :final itemId):
        final list = findListByName(lists, listName);
        if (!_hasItem(list, l10n, requestedName: listName, itemId: itemId)) {
          return;
        }
        _openList(navigator, list!.name);
      case CompleteItemLink(:final listName, :final itemId):
        final list = findListByName(lists, listName);
        if (!_hasItem(list, l10n, requestedName: listName, itemId: itemId)) {
          return;
        }
        final result = await storage.setItemCompletion(
          list!.name,
          itemId,
          completed: true,
        );
        if (result is StorageFailure) {
          _showMessage(l10n.storageErrorTitle, l10n.storageErrorMessage);
          return;
        }
        _openList(navigator, list.name);
      case AddItemLink(:final listName, :final text):
        final list = findListByName(lists, listName);
        if (list == null) {
          _showMessage(
            l10n.deepLinkNotFoundTitle,
            l10n.deepLinkListNotFound(listName),
          );
          return;
        }
        final result = await storage.addItemToList(list.name, text);
        if (result is StorageFailure) {
          _showMessage(l10n.storageErrorTitle, l10n.storageErrorMessage);
          return;
        }
        _openList(navigator, list.name);
      case QuickAddLink(:final text):
        navigator.push(
          MaterialPageRoute<bool>(
            builder: (_) => QuickAddScreen(initialText: text),
            settings: const RouteSettings(name: '/quick-add'),
          ),
        );
      case OpenTodayLink():
        navigator
          ..popUntil((route) => route.isFirst)
          ..push(
            MaterialPageRoute<void>(
              builder: (_) => const AgendaScreen(),
              settings: const RouteSettings(name: '/agenda'),
            ),
          );
    }
  }

  /// Whether [list] still holds [itemId], showing the not-found message with
  /// the requested name when it does not so the caller can just return.
  bool _hasItem(
    ListModel? list,
    AppLocalizations l10n, {
    required String requestedName,
    required String itemId,
  }) {
    if (list != null && list.items.any((item) => item.id == itemId)) {
      return true;
    }
    _showMessage(
      l10n.deepLinkNotFoundTitle,
      l10n.deepLinkItemNotFound(requestedName),
    );
    return false;
  }

  void _openList(NavigatorState navigator, String listName) {
    navigator
      ..popUntil((route) => route.isFirst)
      ..push(
        MaterialPageRoute<void>(
          builder: (_) => DetailScreen(listTitle: listName),
        ),
      );
  }

  void _showMessage(String title, String message) {
    final context = navigatorKey.currentContext;
    if (context == null) return;
    showErrorSnackBar(context, title: title, message: message);
  }
}
