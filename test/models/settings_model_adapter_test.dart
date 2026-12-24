import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/models/settings_model.dart';

class _MockBinaryReader extends Mock implements BinaryReader {
  @override
  int readByte() =>
      super.noSuchMethod(Invocation.method(#readByte, []), returnValue: 0)
          as int;
}

class _RecordingWriter extends Fake implements BinaryWriter {
  final List<dynamic> calls = [];

  @override
  void writeByte(int value) => calls.add(value);

  // hive_ce names the type-id flag `withTypeId`; hive 2 called it `writeTypeId`.
  @override
  void write<T>(T value, {bool withTypeId = true}) => calls.add(value);
}

class _ReplayReader extends Fake implements BinaryReader {
  _ReplayReader(this.calls);

  final List<dynamic> calls;
  int _index = 0;

  @override
  int readByte() => calls[_index++] as int;

  @override
  dynamic read([int? typeId]) => calls[_index++];
}

void main() {
  test('SettingsAdapter defaults missing FAB animation to true', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([2, 0, 1]);
    when(reader.read()).thenReturnInOrder([null, ThemeMode.dark]);

    final settings = SettingsAdapter().read(reader);

    expect(settings.fabAnimation, isTrue);
  });

  test('SettingsAdapter defaults missing haptics to enabled', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturn(0);

    final settings = SettingsAdapter().read(reader);

    expect(settings.hapticsEnabled, isTrue);
  });

  test('SettingsAdapter preserves a legacy stored theme', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([2, 0, 1]);
    when(reader.read()).thenReturnInOrder([null, ThemeMode.dark]);

    final settings = SettingsAdapter().read(reader);

    expect(settings.locale, isNull);
    expect(settings.legacyTheme, ThemeMode.dark);
    expect(settings.onboardingDismissed, isFalse);
  });

  test('SettingsAdapter treats a legacy system theme as no choice', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([2, 0, 1]);
    when(reader.read()).thenReturnInOrder([null, ThemeMode.system]);

    final settings = SettingsAdapter().read(reader);

    expect(settings.legacyTheme, isNull);
  });

  test('SettingsAdapter defaults a missing onboarding flag to false', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([3, 0, 1, 2]);
    when(reader.read()).thenReturnInOrder([null, ThemeMode.system, false]);

    final settings = SettingsAdapter().read(reader);

    expect(settings.onboardingDismissed, isFalse);
  });

  test('SettingsAdapter round-trips the onboarding flag', () {
    final writer = _RecordingWriter();
    SettingsAdapter().write(writer, Settings(onboardingDismissed: true));

    final settings = SettingsAdapter().read(_ReplayReader(writer.calls));

    expect(settings.onboardingDismissed, isTrue);
  });

  test('SettingsAdapter round-trips a legacy theme', () {
    final writer = _RecordingWriter();
    SettingsAdapter().write(writer, Settings(legacyTheme: ThemeMode.dark));

    final settings = SettingsAdapter().read(_ReplayReader(writer.calls));

    expect(settings.legacyTheme, ThemeMode.dark);
  });

  test('SettingsAdapter round-trips the haptics toggle', () {
    final writer = _RecordingWriter();
    SettingsAdapter().write(writer, Settings(hapticsEnabled: false));

    final settings = SettingsAdapter().read(_ReplayReader(writer.calls));

    expect(settings.hapticsEnabled, isFalse);
  });

  test('SettingsAdapter writes a compat placeholder for a cleared theme', () {
    final writer = _RecordingWriter();
    SettingsAdapter().write(writer, Settings());

    final themeIndex = writer.calls.indexOf(1);
    expect(themeIndex, greaterThanOrEqualTo(0));
    expect(writer.calls[themeIndex + 1], ThemeMode.system);
  });
}
