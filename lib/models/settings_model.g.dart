// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SettingsAdapter extends TypeAdapter<Settings> {
  @override
  final int typeId = 2;

  @override
  Settings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Settings(
      locale: fields[0] as Locale?,
      // Field 1 is the pre-3.0 saved choice; system or an unknown value means
      // follow the system.
      legacyTheme: switch (fields[1]) {
        ThemeMode.dark => ThemeMode.dark,
        ThemeMode.light => ThemeMode.light,
        _ => null,
      },
      fabAnimation: fields[2] as bool? ?? true,
      onboardingDismissed: fields[3] as bool? ?? false,
      accent: fields[4] as String? ?? 'green',
      widgetListName: fields[5] as String?,
      hapticsEnabled: fields[6] as bool? ?? true,
    );
  }

  @override
  void write(BinaryWriter writer, Settings obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.locale)
      // Field 1 is still written as a ThemeMode so an older build can decode
      // the record, with system as the placeholder once the choice is cleared.
      ..writeByte(1)
      ..write(obj.legacyTheme ?? ThemeMode.system)
      ..writeByte(2)
      ..write(obj.fabAnimation)
      ..writeByte(3)
      ..write(obj.onboardingDismissed)
      ..writeByte(4)
      ..write(obj.accent)
      ..writeByte(5)
      ..write(obj.widgetListName)
      ..writeByte(6)
      ..write(obj.hapticsEnabled);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
