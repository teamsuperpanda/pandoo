// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:async';
import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/core/widget_snapshot.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/services/widget/widget_snapshot_sink.dart';

/// Renders the home-screen widget snapshot and writes it to the platform store.
///
/// The app is the only writer: the widget process reads the document and never
/// touches the Hive boxes. This runs on start, on every list or settings change,
/// on resume, and once more after a check-off, so the widget follows the app.
class WidgetService with WidgetsBindingObserver {
  WidgetService({
    WidgetSnapshotSink? sink,
    StorageService? storage,
    SettingsService? settings,
    DateTime Function()? clock,
  }) : _sink = sink ?? const PlatformWidgetSnapshotSink(),
       _storage = storage ?? StorageService(),
       _settings = settings ?? SettingsService(),
       _clock = clock ?? DateTime.now;

  final WidgetSnapshotSink _sink;
  final StorageService _storage;
  final SettingsService _settings;
  final DateTime Function() _clock;

  /// The listenable handed to us, kept so [stop] removes the same one it added.
  ValueListenable<Box<ListModel>>? _boxes;
  bool _running = false;
  bool _dirty = false;
  bool _listening = false;

  /// Subscribes to storage, settings and lifecycle, then writes once.
  void start() {
    if (!_listening) {
      _listening = true;
      _boxes = _storage.getBoxNotifier()..addListener(_onChanged);
      _settings.notifier.addListener(_onChanged);
      WidgetsBinding.instance.addObserver(this);
    }
    unawaited(sync());
  }

  /// Unsubscribes. Writes in flight finish; tests call this instead of leaking
  /// listeners between cases.
  void stop() {
    if (!_listening) return;
    _listening = false;
    _boxes?.removeListener(_onChanged);
    _boxes = null;
    _settings.notifier.removeListener(_onChanged);
    WidgetsBinding.instance.removeObserver(this);
  }

  /// Today's snapshot is fixed when written, so it is stale after midnight.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(sync());
  }

  void _onChanged() => unawaited(sync());

  /// Writes the current snapshot. A change during a write queues one more pass,
  /// so a burst of edits costs at most two writes. A failed platform write is
  /// logged: a missing widget must never break the app.
  Future<void> sync() async {
    if (_running) {
      _dirty = true;
      return;
    }
    _running = true;
    try {
      do {
        _dirty = false;
        await _writeSnapshot();
      } while (_dirty);
    } on Object catch (error) {
      debugPrint('WidgetService failed to update the widgets: $error');
    } finally {
      _running = false;
    }
  }

  Future<void> _writeSnapshot() async {
    final lists = _storage.getAllLists();
    var listName = _settings.getWidgetListName();
    // The chosen list was renamed or deleted: show Today and keep the settings
    // sheet honest about what the widget is showing.
    final stale =
        listName != null && !lists.any((list) => list.name == listName);
    if (stale) listName = null;
    final snapshot = buildWidgetSnapshot(
      lists: lists,
      listName: listName,
      title: listName ?? _todayTitle(),
      now: _clock(),
    );
    await _sink.write(snapshot.encode());
    if (!stale) return;
    try {
      await _settings.setWidgetListName(null);
    } on Object catch (error) {
      debugPrint('WidgetService failed to clear the widget list: $error');
    }
  }

  /// "Today" in the language the app is showing, independent of any widget.
  String _todayTitle() {
    final locale = _settings.getLocale() ?? PlatformDispatcher.instance.locale;
    try {
      return lookupAppLocalizations(locale).todayTab;
    } on Object {
      return lookupAppLocalizations(const Locale('en')).todayTab;
    }
  }
}
