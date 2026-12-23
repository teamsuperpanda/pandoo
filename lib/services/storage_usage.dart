import 'dart:io';

import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';

/// On-disk footprint of the open data boxes, for the backup settings section.
int readStorageUsage() {
  var bytes = 0;
  for (final path in _boxPaths()) {
    final file = File(path);
    if (file.existsSync()) bytes += file.lengthSync();
  }
  return bytes;
}

Iterable<String> _boxPaths() sync* {
  if (Hive.isBoxOpen(StorageService.listsBoxName)) {
    final path = Hive.box<ListModel>(StorageService.listsBoxName).path;
    if (path != null) yield path;
  }
  if (Hive.isBoxOpen(StorageService.metaBoxName)) {
    final path = Hive.box<dynamic>(StorageService.metaBoxName).path;
    if (path != null) yield path;
  }
  if (Hive.isBoxOpen(SettingsService.boxName)) {
    final path = Hive.box<Settings>(SettingsService.boxName).path;
    if (path != null) yield path;
  }
}

/// Short size for a stored figure: "0 B", "512 KB", "3.5 MB", "1.2 GB".
String formatStorageBytes(int bytes) {
  const units = ['B', 'KB', 'MB', 'GB', 'TB'];
  var value = bytes.toDouble();
  var unit = 0;
  while (value >= 1024 && unit < units.length - 1) {
    value /= 1024;
    unit++;
  }
  final rounded = unit == 0 || value >= 10
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(1);
  return '$rounded ${units[unit]}';
}
