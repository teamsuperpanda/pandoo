import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/widget_wrapper.dart';

class _CorruptRecord {
  const _CorruptRecord(this.payload);

  final String payload;
}

class _CorruptRecordAdapter extends TypeAdapter<_CorruptRecord> {
  @override
  final int typeId = 61;

  @override
  _CorruptRecord read(BinaryReader reader) =>
      throw HiveError('deliberately corrupt record');

  @override
  void write(BinaryWriter writer, _CorruptRecord obj) {
    writer.write(obj.payload);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory hiveDir;

  setUp(() async {
    hiveDir = Directory.systemTemp.createTempSync('pandoo_banner_test_');
    Hive.init(hiveDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ListModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TodoItemAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(SettingsAdapter());
    }
    if (!Hive.isAdapterRegistered(100)) {
      Hive.registerAdapter(ThemeModeAdapter());
    }
    if (!Hive.isAdapterRegistered(101)) {
      Hive.registerAdapter(LocaleAdapter());
    }
    if (!Hive.isAdapterRegistered(61)) {
      Hive.registerAdapter(_CorruptRecordAdapter());
    }

    final lists = await Hive.openBox<dynamic>(StorageService.listsBoxName);
    await lists.putAll({
      'Good': ListModel(name: 'Good', order: 0),
      'Broken': const _CorruptRecord('raw-export-marker'),
    });
    await lists.close();

    await StorageService().init(testPath: hiveDir.path);
    await SettingsService().init();
  });

  tearDown(() async {
    await Hive.close();
    hiveDir.deleteSync(recursive: true);
  });

  testWidgets('shows the unreadable count and exports the raw bytes', (
    tester,
  ) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    String? clipboard;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        clipboard = (call.arguments as Map)['text'] as String;
      }
      return null;
    });

    await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
    await tester.pump();

    expect(find.text('1 item could not be read'), findsOneWidget);
    expect(find.text('Good'), findsOneWidget);

    await tester.tap(find.text('Export raw data'));
    await tester.pump();

    expect(clipboard, isNotNull);
    expect(
      latin1.decode(base64Decode(clipboard!)),
      contains('raw-export-marker'),
    );
    expect(find.text('Raw data copied'), findsOneWidget);
  });
}
