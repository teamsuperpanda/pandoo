import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/models/list_model.dart';

/// Current on-disk schema version.
///
/// Bump this whenever `ListModel`, `TodoItem` or `Settings` changes in a way
/// that needs code to run before the first read. Add the matching entry to
/// [buildSchemaMigrations] and a test that walks the previous version forward.
const int currentSchemaVersion = 3;

typedef SchemaMigration = Future<void> Function();

/// Ordered, idempotent migrations keyed by the version they produce.
///
/// Version 1 is the baseline. Version 2 added `TodoItem.completedAt` and
/// `TodoItem.isArchived`, both of which decode as null/false when absent, so no
/// rewrite was needed. Version 3 rewrites the `lists` box from list-name keys to
/// stable id keys.
///
/// The box must already be open: version 3 needs decoded records, and the
/// quarantine probe has to run before anything touches the raw file.
Map<int, SchemaMigration> buildSchemaMigrations({
  required Box<ListModel> Function() listsBox,
}) {
  return {
    1: () async {},
    2: () async {},
    3: () => migrateListsToIdKeys(listsBox()),
  };
}

/// Rewrites every name-keyed entry in [box] under its list id.
///
/// The id was generated when the record was decoded, so this is the one place
/// it gets persisted. Idempotent: an entry already keyed by its id is left
/// alone, so a second run changes nothing.
Future<void> migrateListsToIdKeys(Box<ListModel> box) async {
  for (final key in box.keys.toList()) {
    final ListModel? list;
    try {
      list = box.get(key);
    } on Object catch (e) {
      debugPrint('Schema migration: skipped unreadable record $key: $e');
      continue;
    }
    if (list == null || list.id == key) continue;
    await box.put(list.id, list);
    await box.delete(key);
  }
}

/// Runs every migration from [fromVersion] up to [targetVersion].
///
/// A migration only advances the stored version after it completes, so a
/// failure leaves the previous version in place and is safe to retry.
/// Returns the version reached.
Future<int> runSchemaMigrations({
  required int fromVersion,
  required int targetVersion,
  required Map<int, SchemaMigration> migrations,
  required Future<void> Function(int version) persistVersion,
}) async {
  if (fromVersion > targetVersion) {
    debugPrint(
      'Schema version $fromVersion is newer than the app ($targetVersion); '
      'skipping migrations.',
    );
    return fromVersion;
  }

  var version = fromVersion;
  for (var next = version + 1; next <= targetVersion; next++) {
    final migration = migrations[next];
    if (migration == null) {
      throw StateError('Missing migration to schema version $next');
    }
    await migration();
    await persistVersion(next);
    version = next;
  }
  return version;
}
