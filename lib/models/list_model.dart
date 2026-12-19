// ignore_for_file: avoid_equals_and_hash_code_on_mutable_classes -- Hive model with mutable test mock

import 'dart:math';

import 'package:hive_ce/hive.dart';

part 'list_model.g.dart';

@HiveType(typeId: 0)
class ListModel {
  ListModel({
    required this.name,
    required this.order,
    List<TodoItem>? items,
    this.pinned = false,
    String? id,
    this.icon,
    this.color,
  }) : id = id ?? newListId(),
       items = items ?? [];

  /// Maximum length of a list name after trimming.
  static const int maxNameLength = 80;

  /// Longest stored icon value: a Material icon key or a few emoji.
  static const int maxIconLength = 16;

  /// The `lists` box key. Names are not unique identifiers: renaming a list
  /// must not move it, so every record carries a stable id instead.
  @HiveField(4)
  final String id;

  @HiveField(0)
  final String name;

  @HiveField(1)
  final List<TodoItem> items;

  @HiveField(2)
  final int order;

  @HiveField(3)
  final bool pinned;

  /// A Material icon key from `core/list_style.dart`, an emoji, or null for
  /// the default look. A record written before lists had icons (no field 5)
  /// decodes as null.
  @HiveField(5)
  final String? icon;

  /// The list accent as an ARGB int, or null for the theme primary. A record
  /// written before lists had colours (no field 6) decodes as null.
  @HiveField(6)
  final int? color;

  /// Whether the list carries a custom look, so an unstyled list renders
  /// exactly as it did before this existed.
  bool get hasStyle => icon != null || color != null;

  ListModel copyWith({
    String? id,
    String? name,
    List<TodoItem>? items,
    int? order,
    bool? pinned,
    String? icon,
    bool clearIcon = false,
    int? color,
    bool clearColor = false,
  }) {
    return ListModel(
      id: id ?? this.id,
      name: name ?? this.name,
      order: order ?? this.order,
      items: items ?? this.items,
      pinned: pinned ?? this.pinned,
      icon: clearIcon ? null : icon ?? this.icon,
      color: clearColor ? null : color ?? this.color,
    );
  }
}

/// Generates a list id with the same shape as [newItemId].
///
/// A record read from a name-keyed box has no stored id and gets one here; the
/// schema migration then rewrites its box key to it.
String newListId() {
  _listIdCounter++;
  final random = _random.nextInt(0xFFFFFF).toRadixString(16).padLeft(6, '0');
  return 'list_${DateTime.now().microsecondsSinceEpoch}_'
      '${_listIdCounter.toRadixString(36)}_$random';
}

/// Generates a collision-resistant item id.
///
/// The timestamp keeps ids roughly sortable, the monotonic counter makes two
/// adds in the same microsecond distinct, and the random suffix protects
/// against collisions across app restarts and devices. Existing ids are plain
/// strings and remain valid.
String newItemId() {
  _itemIdCounter++;
  final random = _random.nextInt(0xFFFFFF).toRadixString(16).padLeft(6, '0');
  return 'item_${DateTime.now().microsecondsSinceEpoch}_'
      '${_itemIdCounter.toRadixString(36)}_$random';
}

final Random _random = Random.secure();
int _itemIdCounter = 0;
int _listIdCounter = 0;

/// How urgent an item is, ordered least to most, so a descending index sort
/// puts the most urgent first and undated work last.
enum ItemPriority { none, low, medium, high }

/// How often a repeating item comes back. Stored as its index, and ordered so
/// a record with an unknown index falls back to [none].
///
/// A custom interval ("every 3 weeks") is one of these plus
/// [TodoItem.recurrenceInterval], so it needs no extra value.
enum RecurrenceFrequency { none, daily, weekly, monthly, yearly }

@HiveType(typeId: 1)
class TodoItem {
  TodoItem({
    required this.text,
    this.isCompleted = false,
    String? id,
    this.completedAt,
    this.isArchived = false,
    this.dueDate,
    this.hasDueTime = false,
    this.priorityIndex = 0,
    this.note = '',
    this.order = 0,
    this.tags = const [],
    this.parentId,
    this.recurrenceIndex = 0,
    this.recurrenceInterval = 1,
  }) : id = id ?? newItemId();

  /// Maximum length of todo item text after trimming.
  static const int maxTextLength = 500;

  /// Maximum length of an item note after trimming.
  static const int maxNoteLength = 2000;

  @HiveField(0)
  final String text;

  @HiveField(1)
  final bool isCompleted;

  @HiveField(2)
  final String id;

  /// When the item was last marked complete; null while it is open.
  @HiveField(3)
  final DateTime? completedAt;

  /// Archived items leave the list and its counts but stay on disk.
  @HiveField(4)
  final bool isArchived;

  /// The calendar day the item is due on, in local time. Null when undated.
  @HiveField(5)
  final DateTime? dueDate;

  /// Whether [dueDate] carries a meaningful time of day.
  @HiveField(6)
  final bool hasDueTime;

  /// [ItemPriority] as its index, so a record written before priorities existed
  /// (no field 7) decodes as [ItemPriority.none].
  @HiveField(7)
  final int priorityIndex;

  ItemPriority get priority =>
      ItemPriority.values[priorityIndex.clamp(
        0,
        ItemPriority.values.length - 1,
      )];

  /// Free-form note, empty when the item has none, so a record written before
  /// notes existed (no field 8) decodes as no note.
  @HiveField(8)
  final String note;

  /// Manual position within the list, ascending, so the user's own order
  /// survives completion toggles. Records written before the field existed
  /// (no field 9) decode as 0 and tie-break on insertion order.
  @HiveField(9)
  final int order;

  /// Freeform labels shared across lists, stored canonical (see
  /// `core/tags.dart`). A record written before tags existed (no field 10)
  /// decodes as no tags.
  @HiveField(10)
  final List<String> tags;

  /// The item this one is a subtask of, or null at the top level. Nesting is
  /// one level, so a subtask never stores a subtask of its own. A record
  /// written before subtasks existed (no field 11) decodes as top level, and so
  /// does a parent id that no longer resolves to an item.
  @HiveField(11)
  final String? parentId;

  bool get isSubtask => parentId != null;

  /// [RecurrenceFrequency] as its index, so a record written before repeats
  /// existed (no field 12) decodes as [RecurrenceFrequency.none].
  @HiveField(12)
  final int recurrenceIndex;

  /// The gap between occurrences in [recurrenceIndex] units: 1 is every day,
  /// week, month or year, 3 is a custom "every 3" rule. A record written before
  /// repeats existed (no field 13) decodes as 1.
  @HiveField(13)
  final int recurrenceInterval;

  RecurrenceFrequency get recurrence {
    if (recurrenceIndex < 0 ||
        recurrenceIndex >= RecurrenceFrequency.values.length) {
      return RecurrenceFrequency.none;
    }
    return RecurrenceFrequency.values[recurrenceIndex];
  }

  /// Whether completing this item, or its due date passing, produces the next
  /// occurrence.
  bool get isRecurring => recurrence != RecurrenceFrequency.none;

  TodoItem copyWith({
    String? text,
    bool? isCompleted,
    String? id,
    DateTime? completedAt,
    bool clearCompletedAt = false,
    bool? isArchived,
    DateTime? dueDate,
    bool clearDueDate = false,
    bool? hasDueTime,
    ItemPriority? priority,
    String? note,
    int? order,
    List<String>? tags,
    String? parentId,
    bool clearParentId = false,
    RecurrenceFrequency? recurrence,
    int? recurrenceInterval,
  }) {
    return TodoItem(
      text: text ?? this.text,
      isCompleted: isCompleted ?? this.isCompleted,
      id: id ?? this.id,
      completedAt: clearCompletedAt ? null : completedAt ?? this.completedAt,
      isArchived: isArchived ?? this.isArchived,
      dueDate: clearDueDate ? null : dueDate ?? this.dueDate,
      hasDueTime: hasDueTime ?? this.hasDueTime,
      // None is the cleared state, so omitting the argument keeps it.
      priorityIndex: (priority ?? this.priority).index,
      // An empty string is the cleared state; omitting the argument keeps it.
      note: note ?? this.note,
      order: order ?? this.order,
      // An empty list is the cleared state; omitting the argument keeps it.
      tags: tags ?? this.tags,
      parentId: clearParentId ? null : parentId ?? this.parentId,
      // None is the cleared state, so omitting the argument keeps it.
      recurrenceIndex: (recurrence ?? this.recurrence).index,
      recurrenceInterval: recurrenceInterval ?? this.recurrenceInterval,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TodoItem &&
          runtimeType == other.runtimeType &&
          text == other.text &&
          isCompleted == other.isCompleted &&
          id == other.id &&
          completedAt == other.completedAt &&
          isArchived == other.isArchived &&
          dueDate == other.dueDate &&
          hasDueTime == other.hasDueTime &&
          priorityIndex == other.priorityIndex &&
          note == other.note &&
          order == other.order &&
          parentId == other.parentId &&
          recurrenceIndex == other.recurrenceIndex &&
          recurrenceInterval == other.recurrenceInterval &&
          _sameTags(tags, other.tags);

  @override
  int get hashCode =>
      text.hashCode ^
      isCompleted.hashCode ^
      id.hashCode ^
      completedAt.hashCode ^
      isArchived.hashCode ^
      dueDate.hashCode ^
      hasDueTime.hashCode ^
      priorityIndex.hashCode ^
      note.hashCode ^
      order.hashCode ^
      parentId.hashCode ^
      recurrenceIndex.hashCode ^
      recurrenceInterval.hashCode ^
      Object.hashAll(tags);
}

bool _sameTags(List<String> a, List<String> b) {
  if (a.length != b.length) return false;
  for (var index = 0; index < a.length; index++) {
    if (a[index] != b[index]) return false;
  }
  return true;
}
