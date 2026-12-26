import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/services/settings_service.dart';

/// Current on-disk schema version.
///
/// Bump this whenever `ListModel`, `TodoItem` or `Settings` changes in a way
/// that needs code to run before the first read. Add the matching entry to
/// [buildSchemaMigrations] and a test that walks the previous version forward.
const int currentSchemaVersion = 17;

typedef SchemaMigration = Future<void> Function();

/// Ordered, idempotent migrations keyed by the version they produce.
///
/// Version 1 is the baseline. Version 2 added `TodoItem.completedAt` and
/// `TodoItem.isArchived`, version 4 added the item due date fields (since moved
/// to the list in version 16), version 5 added `TodoItem.priorityIndex` and
/// version 6 `TodoItem.note`; all of them decode as null/false/zero/empty when
/// absent, so no rewrite was needed. Version 3 rewrites the `lists` box from list-name keys
/// to stable id keys. Version 7 fills in `TodoItem.order`, which decodes as 0
/// when absent, so existing lists need their insertion order made explicit.
/// Version 8 added `TodoItem.tags`, which decodes as an empty list when absent.
/// Version 9 added `ListModel.icon` (retired in version 17) and
/// `ListModel.color`, which decode as null when absent, so it has nothing to
/// rewrite. Version 10
/// added `TodoItem.parentId`, which decodes as null (top level) when absent.
/// Version 11 added `Settings.widgetListName`, which decodes as null (Today)
/// when absent, so it has nothing to rewrite. Version 12 added
/// `TodoItem.recurrenceIndex` and `TodoItem.recurrenceInterval`; the repeat
/// feature has since been removed, and a record that still carries those
/// fields decodes with them ignored and drops them on its next write, so it
/// has nothing to rewrite either.
/// Version 13 retired `Settings.theme`: the adapter still reads legacy field 1
/// so an upgraded launch honors the saved light/dark choice until the user
/// changes it, and writes keep a `ThemeMode.system` placeholder, so it has
/// nothing to rewrite. Version 14 sets `Settings.onboardingDismissed` for an
/// existing install so an upgraded user with no lists does not see the
/// first-run screen; a fresh install has no settings record yet and keeps the
/// default false. Version 15 added `Settings.hapticsEnabled`, which decodes as
/// enabled when absent, so it has nothing to rewrite either. Version 16 moved
/// the due date from items to lists: `ListModel.dueDate` and
/// `ListModel.hasDueTime` decode as null and false when absent, and a record
/// still carrying the retired `TodoItem.dueDate` and `TodoItem.hasDueTime`
/// fields decodes with them ignored and drops them on its next write, so it
/// has nothing to rewrite either. Version 17 retired `ListModel.icon`, so the
/// adapter reads field 5 without using it and drops it on the next write; the
/// list colour now tints the dashboard card, so it has nothing to rewrite
/// either.
///
/// The lists box must already be open: versions 3 and 7 need decoded records,
/// and the quarantine probe has to run before anything touches the raw file.
Map<int, SchemaMigration> buildSchemaMigrations({
  required Box<ListModel> Function() listsBox,
  required Future<Box<Settings>> Function() settingsBox,
}) {
  return {
    1: () async {},
    2: () async {},
    3: () => migrateListsToIdKeys(listsBox()),
    4: () async {},
    5: () async {},
    6: () async {},
    7: () => migrateItemsToOrder(listsBox()),
    8: () async {},
    9: () async {},
    10: () async {},
    11: () async {},
    12: () async {},
    13: () async {},
    14: () async {
      await _dismissOnboardingForExistingInstall(await settingsBox());
    },
    15: Future<void>.value,
    16: Future<void>.value,
    17: Future<void>.value,
  };
}

/// Marks onboarding dismissed only when [box] already has a settings record.
///
/// Settings init runs after storage init and writes a default record into an
/// empty box, so a fresh install has no record here and stays undismissed.
Future<void> _dismissOnboardingForExistingInstall(Box<Settings> box) async {
  final current = box.get(SettingsService.settingsKey);
  if (current == null || current.onboardingDismissed) return;
  await box.put(
    SettingsService.settingsKey,
    current.copyWith(onboardingDismissed: true),
  );
}

/// Stable id derived from a legacy list name (FNV-1a, so it is the same in
/// every process and every app version).
///
/// A legacy record has no stored id, so the adapter generates a fresh random one
/// on every decode. Deriving the id from the name instead means an interrupted
/// migration converges on the next run: it rewrites the same key and deletes the
/// name key, rather than adding a second copy of the list.
String legacyListId(String name) {
  var hash = 0x811c9dc5;
  for (final unit in name.codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0xFFFFFFFF;
  }
  return 'list_legacy_${hash.toRadixString(16).padLeft(8, '0')}';
}

/// Rewrites every name-keyed entry in [box] under its list id.
///
/// Safe to interrupt: the id-keyed copy is written before the name key is
/// deleted, and the id is derived from the name, so a crash between the two
/// writes leaves the same list under two keys only until the next run, which
/// finishes the job. Also safe to re-run when [box] is already id-keyed: every
/// entry keyed by its own id is left alone.
///
/// A record that cannot be converted is collected and reported by throwing, so
/// the caller must not advance the stored schema version and the next open
/// retries. Throwing after the loop (not on the first failure) converts every
/// record it can, which keeps the eventual retry small.
Future<void> migrateListsToIdKeys(Box<ListModel> box) async {
  final failed = <dynamic>[];
  for (final key in box.keys.toList()) {
    try {
      final list = box.get(key);
      if (list == null || key == list.id) continue;
      // Anything not keyed by its own id is legacy data or a copy a crash left
      // behind. Both resolve to the id derived from the name.
      final id = legacyListId(list.name);
      await box.put(id, list.copyWith(id: id));
      if (id != key) await box.delete(key);
    } on Object catch (e) {
      debugPrint('Schema migration: cannot convert record $key: $e');
      failed.add(key);
    }
  }
  if (failed.isNotEmpty) {
    throw StateError(
      'Schema migration could not convert ${failed.length} list record(s): '
      '${failed.join(', ')}',
    );
  }
}

/// Gives every item its current insertion index as an explicit [TodoItem.order],
/// so a list that relied on insertion order looks the same afterwards.
///
/// Idempotent: an already-ordered list is left alone, and re-running rewrites
/// the same values. A record that cannot be converted is collected and reported
/// by throwing, so the caller does not advance the stored version and retries.
Future<void> migrateItemsToOrder(Box<ListModel> box) async {
  final failed = <dynamic>[];
  for (final key in box.keys.toList()) {
    try {
      final list = box.get(key);
      if (list == null) continue;
      var changed = false;
      final items = <TodoItem>[];
      for (var index = 0; index < list.items.length; index++) {
        final item = list.items[index];
        if (item.order == index) {
          items.add(item);
          continue;
        }
        changed = true;
        items.add(item.copyWith(order: index));
      }
      if (changed) await box.put(key, list.copyWith(items: items));
    } on Object catch (e) {
      debugPrint('Schema migration: cannot order items in record $key: $e');
      failed.add(key);
    }
  }
  if (failed.isNotEmpty) {
    throw StateError(
      'Schema migration could not order items in ${failed.length} list '
      'record(s): ${failed.join(', ')}',
    );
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
