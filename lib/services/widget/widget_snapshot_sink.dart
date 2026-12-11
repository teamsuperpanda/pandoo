// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter/services.dart';

/// Where the widget service writes the snapshot both native widgets read.
abstract interface class WidgetSnapshotSink {
  Future<void> write(String json);
}

/// Hands the document to the platform, which stores it where its widget
/// process can read it: Android `SharedPreferences`, the iOS App Group
/// defaults. The native side also asks its widget host to redraw.
class PlatformWidgetSnapshotSink implements WidgetSnapshotSink {
  const PlatformWidgetSnapshotSink();

  static const MethodChannel channel = MethodChannel('pandoo/widget');

  @override
  Future<void> write(String json) => channel.invokeMethod<void>('save', json);
}

/// Writes the document to a plain file. Used by tests, and the reason the sink
/// is injectable: a widget cannot read a file inside the app sandbox.
class FileWidgetSnapshotSink implements WidgetSnapshotSink {
  const FileWidgetSnapshotSink(this.directory);

  final Directory directory;

  File get file => File('${directory.path}/widget_snapshot.json');

  @override
  Future<void> write(String json) => file.writeAsString(json, flush: true);
}
