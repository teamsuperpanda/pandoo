// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/os_intent.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:path_provider/path_provider.dart';

/// Keeps `today.txt` beside the Hive boxes for the iOS Read Today intent.
///
/// The intent runs in the app target but cannot open a Hive box, so it reads
/// this file instead. It is written on start and after every stored change,
/// and the app is the only writer, so it is current whenever an intent reads
/// it. The file holds item text, in the Documents directory the app already
/// excludes from backups.
class TodaySnapshotService {
  factory TodaySnapshotService() => _instance;
  TodaySnapshotService._();
  static final TodaySnapshotService _instance = TodaySnapshotService._();

  static const String fileName = 'today.txt';

  ValueListenable<Box<ListModel>>? _listenable;
  Future<void>? _pending;

  /// Starts following storage. Only iOS reads the file, and only once.
  void start() {
    if (!Platform.isIOS || _listenable != null) return;
    final listenable = StorageService().getBoxNotifier();
    listenable.addListener(_write);
    _listenable = listenable;
    _write();
  }

  void _write() {
    // Writes queue behind each other so a burst of edits ends on the last one.
    _pending = (_pending ?? Future<void>.value()).then((_) => _writeNow());
  }

  Future<void> _writeNow() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      await File('${directory.path}/$fileName').writeAsString(
        todaySummary(StorageService().getAllLists(), DateTime.now()),
      );
    } on Object catch (_) {
      // A missing directory must not break the app; the intent then reads the
      // previous summary.
    }
  }
}
