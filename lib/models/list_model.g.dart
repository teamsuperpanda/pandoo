// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ListModelAdapter extends TypeAdapter<ListModel> {
  @override
  final int typeId = 0;

  @override
  ListModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ListModel(
      name: fields[0] as String,
      items: (fields[1] as List?)?.cast<TodoItem>(),
      order: fields[2] as int,
      pinned: fields[3] as bool,
      id: fields[4] as String?,
      icon: fields[5] as String?,
      color: fields[6] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, ListModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.items)
      ..writeByte(2)
      ..write(obj.order)
      ..writeByte(3)
      ..write(obj.pinned)
      ..writeByte(4)
      ..write(obj.id)
      ..writeByte(5)
      ..write(obj.icon)
      ..writeByte(6)
      ..write(obj.color);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TodoItemAdapter extends TypeAdapter<TodoItem> {
  @override
  final int typeId = 1;

  @override
  TodoItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TodoItem(
      text: fields[0] as String,
      isCompleted: fields[1] as bool,
      id: fields[2] as String?,
      completedAt: fields[3] as DateTime?,
      isArchived: fields[4] as bool? ?? false,
      dueDate: fields[5] as DateTime?,
      hasDueTime: fields[6] as bool? ?? false,
      priorityIndex: fields[7] as int? ?? 0,
      note: fields[8] as String? ?? '',
      order: fields[9] as int? ?? 0,
      tags: (fields[10] as List?)?.cast<String>() ?? const [],
      parentId: fields[11] as String?,
      recurrenceIndex: fields[12] as int? ?? 0,
      recurrenceInterval: fields[13] as int? ?? 1,
    );
  }

  @override
  void write(BinaryWriter writer, TodoItem obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.text)
      ..writeByte(1)
      ..write(obj.isCompleted)
      ..writeByte(2)
      ..write(obj.id)
      ..writeByte(3)
      ..write(obj.completedAt)
      ..writeByte(4)
      ..write(obj.isArchived)
      ..writeByte(5)
      ..write(obj.dueDate)
      ..writeByte(6)
      ..write(obj.hasDueTime)
      ..writeByte(7)
      ..write(obj.priorityIndex)
      ..writeByte(8)
      ..write(obj.note)
      ..writeByte(9)
      ..write(obj.order)
      ..writeByte(10)
      ..write(obj.tags)
      ..writeByte(11)
      ..write(obj.parentId)
      ..writeByte(12)
      ..write(obj.recurrenceIndex)
      ..writeByte(13)
      ..write(obj.recurrenceInterval);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TodoItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
