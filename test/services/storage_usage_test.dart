import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_usage.dart';

void main() {
  test('formats byte sizes for the storage row', () {
    expect(formatStorageBytes(0), '0 B');
    expect(formatStorageBytes(512), '512 B');
    expect(formatStorageBytes(1024), '1.0 KB');
    expect(formatStorageBytes(1536), '1.5 KB');
    expect(formatStorageBytes(10 * 1024), '10 KB');
    expect(formatStorageBytes(3686400), '3.5 MB');
    expect(formatStorageBytes(1288490189), '1.2 GB');
  });

  test('sums the open Hive box files on disk', () async {
    final directory = await Directory.systemTemp.createTemp('pandoo-usage-');
    addTearDown(() => directory.deleteSync(recursive: true));
    Hive.init(directory.path);
    addTearDown(Hive.close);
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(SettingsAdapter());
    }
    if (!Hive.isAdapterRegistered(100)) {
      Hive.registerAdapter(ThemeModeAdapter());
    }
    if (!Hive.isAdapterRegistered(101)) {
      Hive.registerAdapter(LocaleAdapter());
    }

    final box = await Hive.openBox<Settings>(SettingsService.boxName);
    await box.put('app_settings', Settings());

    final expected = File(box.path!).lengthSync();
    expect(expected, greaterThan(0));
    expect(readStorageUsage(), expected);
  });
}
