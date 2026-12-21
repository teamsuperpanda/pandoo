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
    // Field 1 (the retired Settings.theme) is ignored so legacy records keep
    // decoding.
    return Settings(
      locale: fields[0] as Locale?,
      fabAnimation: fields[2] as bool? ?? true,
      onboardingDismissed: fields[3] as bool? ?? false,
      accent: fields[4] as String? ?? 'green',
      widgetListName: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Settings obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.locale)
      // Field 1 (the retired Settings.theme) is still written as a placeholder
      // so an older build can still decode the record.
      ..writeByte(1)
      ..write(ThemeMode.system)
      ..writeByte(2)
      ..write(obj.fabAnimation)
      ..writeByte(3)
      ..write(obj.onboardingDismissed)
      ..writeByte(4)
      ..write(obj.accent)
      ..writeByte(5)
      ..write(obj.widgetListName);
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
