import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/models/list_model.dart';

class MockBox extends Fake implements Box<ListModel> {
  MockBox() {
    _listenable = _MockValueListenable(this);
  }

  final Map<dynamic, ListModel> _store = {};
  bool _isOpen = true;
  late final _MockValueListenable _listenable;
  Error? putError;
  Error? deleteError;
  Error? getError;
  final Set<dynamic> getErrorKeys = {};
  dynamic putErrorKey;
  dynamic deleteErrorKey;

  @override
  ListModel? get(dynamic key, {ListModel? defaultValue}) {
    if (getError != null) throw getError!;
    if (getErrorKeys.contains(key)) throw StateError('late decode failure');
    return _store[key] ?? defaultValue;
  }

  @override
  Future<void> put(dynamic key, ListModel value) async {
    _throwIfPutFails(key);
    _store[key] = value;
    _listenable.notifyListeners();
  }

  @override
  Future<void> putAll(Map<dynamic, ListModel> entries) async {
    entries.keys.forEach(_throwIfPutFails);
    _store.addAll(entries);
    _listenable.notifyListeners();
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
  Future<int> clear() async {
    final count = _store.length;
    _store.clear();
    _listenable.notifyListeners();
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
  Stream<BoxEvent> watch({dynamic key}) {
    return const Stream.empty();
  }

  // Helper method for creating mock lists
  static ListModel createMockList(
    String name,
    int order, {
    List<TodoItem>? items,
    bool pinned = false,
  }) {
    return ListModel(name: name, order: order, items: items, pinned: pinned);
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
