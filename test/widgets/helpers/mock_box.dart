import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/models/list_model.dart';

class MockBox extends Fake implements Box<ListModel> {
  MockBox() {
    _listenable = _MockValueListenable(this);
  }

  final Map<dynamic, ListModel> _store = {};
  final StreamController<BoxEvent> _events =
      StreamController<BoxEvent>.broadcast();
  bool _isOpen = true;
  late final _MockValueListenable _listenable;
  Error? putError;
  Error? deleteError;

  /// Holds every [put] until completed, to exercise writes still in flight.
  Completer<void>? putGate;

  dynamic putErrorKey;
  dynamic deleteErrorKey;

  @override
  ListModel? get(dynamic key, {ListModel? defaultValue}) {
    return _store[key] ?? defaultValue;
  }

  @override
  Future<void> put(dynamic key, ListModel value) async {
    final gate = putGate;
    if (gate != null) await gate.future;
    _throwIfPutFails(key);
    _store[key] = value;
    _listenable.notifyListeners();
    _events.add(BoxEvent(key, value, false));
  }

  /// Seeds [list] under the key the storage layer uses: its id.
  Future<void> putList(ListModel list) => put(list.id, list);

  @override
  Future<void> putAll(Map<dynamic, ListModel> entries) async {
    entries.keys.forEach(_throwIfPutFails);
    _store.addAll(entries);
    _listenable.notifyListeners();
    entries.forEach((key, value) => _events.add(BoxEvent(key, value, false)));
  }

  void _throwIfPutFails(dynamic key) {
    if (putError != null && (putErrorKey == null || putErrorKey == key)) {
      throw putError!;
    }
  }

  @override
  bool containsKey(dynamic key) => _store.containsKey(key);

  @override
  Iterable<ListModel> get values => _store.values;

  @override
  Iterable<dynamic> get keys => _store.keys;

  @override
  Map<dynamic, ListModel> toMap() => Map.of(_store);

  @override
  Future<void> deleteAll(Iterable<dynamic> keys) async {
    for (final key in keys.toList()) {
      _store.remove(key);
      _events.add(BoxEvent(key, null, true));
    }
    _listenable.notifyListeners();
  }

  @override
  Future<int> clear() async {
    final count = _store.length;
    final keys = _store.keys.toList();
    _store.clear();
    _listenable.notifyListeners();
    for (final key in keys) {
      _events.add(BoxEvent(key, null, true));
    }
    return count;
  }

  @override
  Future<void> delete(dynamic key) async {
    if (deleteError != null &&
        (deleteErrorKey == null || deleteErrorKey == key)) {
      throw deleteError!;
    }
    _store.remove(key);
    _listenable.notifyListeners();
    _events.add(BoxEvent(key, null, true));
  }

  @override
  int get length => _store.length;

  @override
  bool get isOpen => _isOpen;

  @override
  Future<void> close() async {
    _isOpen = false;
  }

  ValueListenable<Box<ListModel>> listenable({List<dynamic>? keys}) {
    return _listenable;
  }

  @override
  Stream<BoxEvent> watch({dynamic key}) => _events.stream;

  // Helper method for creating mock lists
  static ListModel createMockList(
    String name,
    int order, {
    List<TodoItem>? items,
    bool pinned = false,
    DateTime? dueDate,
    bool hasDueTime = false,
  }) {
    return ListModel(
      name: name,
      order: order,
      items: items,
      pinned: pinned,
      dueDate: dueDate,
      hasDueTime: hasDueTime,
    );
  }
}

class _MockValueListenable extends ValueListenable<Box<ListModel>> {
  _MockValueListenable(this.box);

  final Box<ListModel> box;
  final List<VoidCallback> _listeners = [];

  void notifyListeners() {
    for (final listener in List<VoidCallback>.from(_listeners)) {
      listener();
    }
  }

  @override
  void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }

  @override
  Box<ListModel> get value => box;
}
