// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/core/os_intent.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:path_provider/path_provider.dart';

/// Where [TodaySnapshotService] writes the small `today.txt` document.
abstract interface class TodaySnapshotSink {
  Future<void> write(String document);
}

/// Writes `today.txt` in a fixed directory, atomically through a temp file.
///
/// `writeAsString` truncates the target before writing, so a reader racing the
/// write could see an empty file. Writing `today.txt.tmp` first and renaming it
/// over the target means a reader sees either the old document or the new one,
/// never a half-written one.
class FileTodaySnapshotSink implements TodaySnapshotSink {
  const FileTodaySnapshotSink(this.directory);

  static const String fileName = 'today.txt';

  final Directory directory;

  File get file => File('${directory.path}/$fileName');

  @override
  Future<void> write(String document) async {
    final temp = File('${directory.path}/$fileName.tmp');
    await temp.writeAsString(document, flush: true);
    await temp.rename(file.path);
  }
}

/// Writes into the iOS Documents directory, where the Read Today intent looks.
class DocumentsTodaySnapshotSink implements TodaySnapshotSink {
  const DocumentsTodaySnapshotSink();

  @override
  Future<void> write(String document) async {
    final directory = await getApplicationDocumentsDirectory();
    await FileTodaySnapshotSink(directory).write(document);
  }
}

/// Keeps `today.txt` beside the Hive boxes for the iOS Read Today intent.
///
/// The file carries its local date, so a read on a later day can tell the
/// snapshot is stale instead of answering with yesterday's items. It is
/// written on start, after every stored change, and on resume (the same points
/// the home-screen widget refreshes), because the app runs no background work.
/// The intent then reads the stamped document without opening a Hive box.
class TodaySnapshotService with WidgetsBindingObserver {
  factory TodaySnapshotService() => _instance;
  TodaySnapshotService.withDependencies({
    TodaySnapshotSink? sink,
    StorageService? storage,
    DateTime Function()? clock,
    bool? enabled,
  }) : _sink = sink ?? const DocumentsTodaySnapshotSink(),
       _storage = storage ?? StorageService(),
       _clock = clock ?? DateTime.now,
       _enabled = enabled ?? Platform.isIOS;

  static final TodaySnapshotService _instance =
      TodaySnapshotService.withDependencies();

  final TodaySnapshotSink _sink;
  final StorageService _storage;
  final DateTime Function() _clock;
  final bool _enabled;

  ValueListenable<Box<ListModel>>? _boxes;
  bool _running = false;
  bool _dirty = false;
  bool _listening = false;

  /// Subscribes to storage and lifecycle, then writes once. Android does not
  /// run the Read Today intent, so there it does nothing.
  void start() {
    if (!_enabled || _listening) return;
    _listening = true;
    _boxes = _storage.getBoxNotifier()..addListener(_onChanged);
    WidgetsBinding.instance.addObserver(this);
    unawaited(sync());
  }

  /// Unsubscribes; pending writes finish. Tests call this between cases.
  void stop() {
    if (!_listening) return;
    _listening = false;
    _boxes?.removeListener(_onChanged);
    _boxes = null;
    WidgetsBinding.instance.removeObserver(this);
  }

  /// The snapshot is stamped with its day, so an overnight resume rewrites it.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(sync());
  }

  void _onChanged() => unawaited(sync());

  /// Writes the current snapshot. A change during a write queues one more pass,
  /// so a burst of edits costs at most two writes. A failed write is logged:
  /// a missing snapshot must never break the app.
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
      debugPrint('TodaySnapshotService failed to write today.txt: $error');
    } finally {
      _running = false;
    }
  }

  Future<void> _writeSnapshot() async {
    await _sink.write(buildTodaySnapshot(_storage.getAllLists(), _clock()));
  }
}
