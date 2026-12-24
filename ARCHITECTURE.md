# Architecture Overview

This document describes the codebase as it exists on `main`. Update it when the
tree changes.

## 1. Project Structure

```
pandoo/
├── lib/                    # Application source
│   ├── main.dart           # Entry point, service init, splash screen, MaterialApp
│   ├── core/
│   │   ├── due_date.dart           # Due date status and due date ordering
│   │   ├── priority.dart           # Item priority ordering
│   │   ├── recurrence.dart         # Repeat rules and their next occurrence
│   │   ├── tags.dart               # Tag normalisation, parsing and counting
│   │   ├── subtasks.dart           # Child lookup, parent progress and block reorder
│   │   ├── agenda.dart             # Today and upcoming selection by due day
│   │   ├── list_order.dart        # List ordering normalization
│   │   ├── item_order.dart        # Manual item ordering and normalization
│   │   ├── layout/
│   │   │   └── app_layout.dart    # Two-pane breakpoint, pane and content widths
│   │   ├── deep_link.dart         # Parses pandoo:// links into routes
│   │   ├── os_intent.dart         # OS intent links, list lookup by name and Today snapshot
│   │   ├── widget_snapshot.dart   # Home-screen widget data contract and JSON
│   │   ├── quick_add_parser.dart  # Offline English date/time reading for quick add
│   │   ├── startup.dart           # Startup recovery result and helpers
│   │   └── theme/
│   │       ├── app_theme.dart     # Light and dark ThemeData (Material 3, bamboo green)
│   │       ├── theme_controller.dart # Light/dark mode: legacy choice, session override, system fallback
│   │       ├── app_accent.dart    # Accent seed colors and their stored names
│   │       └── app_spacing.dart   # Spacing, gap and radius tokens
│   ├── dialog/             # Modal dialogs
│   │   ├── recurrence_dialog.dart  # Repeat rule picker and its row label
│   │   ├── clean_dialog.dart        # "Archive completed items" confirmation
│   │   ├── delete_list_dialog.dart  # "Delete list" confirmation
│   │   ├── list_name_dialog.dart    # New / rename list with validation
│   │   ├── notification_permission_dialog.dart # Due reminder permission explanation
│   │   ├── settings.dart            # Settings screen: state, persistence, sections
│   │   └── settings/                # Settings screen pieces
│   │       ├── settings_section.dart        # Titled card group and row divider
│   │       ├── settings_theme_section.dart  # Accent swatch grid
│   │       ├── settings_language_section.dart # Language row and picker dialog
│   │       ├── language_picker_dialog.dart  # Searchable language picker
│   │       ├── settings_backup_section.dart # Storage usage, encrypt toggle, export and import with inline status
│   │       ├── settings_widget_section.dart # Home-screen widget source picker
│   │       ├── settings_other_section.dart  # FAB animation, What's new and About
│   │       ├── passphrase_dialog.dart       # Backup passphrase prompt
│   │       └── import_preview_dialog.dart   # Import preview and mode choice
│   ├── l10n/               # 75 ARB files, the committed generated
│   │                       # app_localizations*.dart, plus l10n.dart,
│   │                       # language_options.dart, locale_resolution.dart
│   │                       # and the generated untranslated.json
│   ├── models/
│   │   ├── list_model.dart          # ListModel + TodoItem Hive objects
│   │   ├── list_model.g.dart        # Committed Hive adapter (typeIds 0 and 1)
│   │   ├── settings_model.dart      # Settings Hive object
│   │   ├── settings_model.g.dart    # Committed Hive adapter (typeId 2)
│   │   ├── locale_adapter.dart      # TypeAdapter<Locale> (typeId 101)
│   │   ├── theme_mode_adapter.dart  # TypeAdapter<ThemeMode> (typeId 100)
│   │   └── changelog_entry.dart     # In-app changelog group and entry model
│   ├── screens/
│   │   ├── home_screen.dart         # List overview, first-run onboarding, FAB
│   │   ├── detail.dart              # Todo items for one list, search (with an
│   │   │                            # optional note match), add item, due dates,
│   │   │                            # priorities, notes, tags, subtasks,
│   │   │                            # drag-to-reorder, sorting and priority and
│   │   │                            # tag filter chips
│   │   ├── tag_list_screen.dart     # Every tag with its item count, and the
│   │   │                            # items carrying one across all lists
│   │   ├── agenda_screen.dart       # Today and Upcoming tabs across all lists
│   │   ├── about_screen.dart        # Version, licenses and source links
│   │   ├── quick_add_screen.dart    # Preview a typed or shared line before saving
│   │   └── startup_error_screen.dart # Recovery screen when storage init fails
│   ├── services/
│   │   ├── storage_service.dart     # Thin facade over the lists-store repositories
│   │   ├── storage/
│   │   │   ├── lists_store.dart     # `lists`/`meta` boxes, quarantine, migrations, lock
│   │   │   ├── list_repository.dart # ListRepository and its Hive implementation
│   │   │   ├── item_repository.dart # ItemRepository and its Hive implementation
│   │   │   └── storage_result.dart  # StorageResult outcomes and LibraryRestoreException
│   │   ├── settings_service.dart    # Settings box CRUD (queued mutations)
│   │   ├── haptics.dart              # Shared light haptic, gated by the setting
│   │   ├── deep_link_service.dart   # Single pandoo:// handler (cold and warm start)
│   │   ├── quick_add_intent_service.dart # Android share and process-text text into quick add
│   │   ├── today_snapshot_service.dart # Writes the dated today.txt for the Read Today intent
│   │   ├── notifications/
│   │   │   ├── notification_scheduler.dart # Due reminder model, stable ids, scheduler interface
│   │   │   ├── local_notification_scheduler.dart # flutter_local_notifications backend, permission and settings
│   │   │   ├── notification_window_keeper.dart # Rolls lapsed repeats and re-arms the window on resume
│   │   │   └── notification_service.dart  # Which items get a reminder, and tap to list routing
│   │   ├── widget/
│   │   │   ├── widget_service.dart  # Renders and pushes the widget snapshot
│   │   │   └── widget_snapshot_sink.dart # Platform channel sink and file sink
│   │   ├── backup_service.dart      # Versioned JSON backup export, parser and optional AES-GCM encryption
│   │   ├── storage_usage.dart       # On-disk box size and byte formatting for the backup section
│   │   ├── csv_export.dart          # RFC 4180 CSV export of a single list
│   │   ├── ics_export.dart          # Calendar export of task due dates
│   │   ├── changelog_data.dart      # Generated in-app changelog from CHANGELOG.md
│   │   └── schema_migration.dart    # Ordered Hive schema migrations
│   └── widgets/
│       ├── lists/
│       │   ├── show_lists.dart     # ReorderableListView of ListCards
│       │   └── list_card.dart      # List card: drag handle, pin, menu, swipe actions
│       ├── onboarding/
│       │   └── onboarding_welcome.dart # Three-card welcome dialog and sample list
│       └── shared/
│           ├── add_input_bar.dart  # Text field plus submit button
│           ├── app_snackbar.dart   # Error snackbar helper
│           ├── content_width.dart  # Centres and caps a single column of content
│           └── hero_title.dart     # Card-to-app-bar title Hero, honours reduce motion
├── test/                   # 60 Dart files: 55 test suites, 5 support files
│   ├── benchmark/          # Large-library performance budgets (9.1)
│   ├── fixtures/hive_v2/   # A lists and meta box written by hive 2.2.3
│   ├── helpers/            # Hive init, MaterialApp l10n and widget wrappers
│   ├── core/               # Due date, list ordering, list style, deep link, startup and theme tests
│   ├── dialog/             # Per-dialog tests
│   ├── l10n/               # Locale resolution and language option tests
│   ├── models/             # Model and adapter tests
│   ├── screens/            # Screen-level widget tests
│   ├── services/           # Service CRUD, migration, backup and schema version tests
│   ├── widgets/            # Widget tests, popup menu theme test and mock box
│   ├── golden/             # Committed screenshots, 5 devices x raw/store
│   ├── main_test.dart      # App bootstrap test
│   ├── pandoo_golden_test.dart  # Store screenshots, 5 devices x light/dark
│   ├── tablet_golden_test.dart  # Landscape tablet two-pane screenshots
│   └── store_frame.dart         # Store screenshot frame
├── assets/
│   ├── fonts/              # Inter Regular, Medium, SemiBold, Bold (bundled)
│   └── images/             # Icons, launch screen art, GitHub banner
├── android/                # Android platform files
├── ios/                    # iOS platform files
├── .github/                # CI and release workflows, templates, dependabot
├── tool/                   # Store metadata, changelog, l10n and release checks
├── CHANGELOG.md            # Curated in-app changelog source for 3.0.0
├── release_notes.json      # Play-keyed store release notes for 32 store locales
├── release-please-config.json
├── pubspec.yaml
├── analysis_options.yaml
├── l10n.yaml
├── README.md
├── CONTRIBUTING.md
├── LICENSE
└── ARCHITECTURE.md
```

There is no `web/` directory. The app ships for Android and iOS only.

## 2. High-Level System Diagram

```
[User] <--> [Flutter App (Hive)]
                  |
                  No backend. No sync. No accounts.
                  All data stays on device.
```

Hive (key-value NoSQL) is the only data store, through the maintained
`hive_ce` fork of Hive 2. The app is fully offline: there is no HTTP client
dependency, no analytics SDK and no account system.

## 3. Core Components

### 3.1. Flutter App

**Description:** A local-first, offline todo list. Multiple lists with pinning,
drag reordering and swipe actions; per-list search; add, complete and delete
items; a manual per-item order that a drag handle rewrites while the list is
unsorted, with open rows always above completed ones; one level of subtasks, a
child rendered indented under its parent with a `2 of 5 completed` progress
line, a parent completion that offers to complete its children and a parent
delete that removes them after naming how many; per-item due dates with an
optional time and overdue, today and upcoming
styling; an optional repeat rule (daily, weekly, monthly, yearly or every N of
one of them) that produces the next occurrence on completion or when a due date
lapses; none, low, medium and high priorities with a marker, an optional sort
and filter chips; an optional multi-line note per item, hinted on the row and
expandable in place, which the search can include; light and dark themes; 75
locales; an optional FAB animation.

**Technologies:** Flutter 3.44+, Dart 3.12+, `hive_ce` (Hive 2 format),
Material 3, the bundled Inter font.

### 3.2. Data Layer

Two Hive boxes accessed through singleton services:

- `StorageService` - a thin facade over the `lists` box of `ListModel` objects,
  keyed by the list id. The UI still addresses lists by name, so the
  repositories resolve name to record; a rename rewrites the record in place
  and keeps its id. Name uniqueness is a rule over the records, checked at add
  and rename time. `ListsStore` owns the `lists` and `meta` boxes (opening,
  corrupt-box quarantine, schema migrations) and the `_AsyncLock` that
  serializes mutations across `ListRepository` and `ItemRepository`.
- `SettingsService` - the `settings_db` box holding one `Settings` object under
  `app_settings`. Mutations are serialized through a chained promise.

Both expose a `ValueListenable` so widgets rebuild when data changes:
`StorageService().getBoxNotifier()` and `SettingsService().notifier`.

`StorageService.init` scans the `lists` box on a scratch copy before opening it.
Records that fail to decode are counted, the raw box file is moved to
`lists.hive.quarantine-<timestamp>` and read from disk on demand for export, and
only the salvaged records are written into a fresh box. The home screen shows
"N items could not be read" with an export action when the count is non-zero.

**Adapters:** `ListModel` (0), `TodoItem` (1), `Settings` (2),
`ThemeModeAdapter` (100, kept registered so legacy records and the retired
Settings field still decode), `LocaleAdapter` (101). The generated `*.g.dart`
adapters are committed, so `build_runner` is not part of the build.

**Schemas:**
- `ListModel` - `id` (the box key), `name`, `items` (`List<TodoItem>`),
  `order`, `pinned`, `icon` (a Material icon key from `core/list_style.dart`, an
  emoji, or null), `color` (an ARGB int, or null)
- `TodoItem` - `text`, `isCompleted`, `id`, `completedAt`, `isArchived`,
  `dueDate`, `hasDueTime`, `priorityIndex` (the `ItemPriority` index), `note`,
  `order`, `tags`, `parentId` (the id of the item this one is a subtask of, or
  null at the top level; one level only), `recurrenceIndex` (the
  `RecurrenceFrequency` index; 0 is no repeat) and `recurrenceInterval` (every
  N days, weeks, months or years, so a custom interval needs no extra value)

**Tags:** `core/tags.dart` owns the canonical form. A tag is trimmed, its inner
whitespace collapsed to one space and lower-cased, so `Work`, ` work ` and
`WORK` are one tag. `normalizeTags` drops blank, over-long (over
`maxTagLength`) and duplicate entries and stops at `maxTagsPerItem` instead of
throwing, so user input and an old backup both store cleanly.
`ItemRepository.setTags` writes the canonical list and keeps every other field.

Item rows render in ascending `order` within the open block, then within the
completed block, so the manual order survives a completion toggle. A drag from
the row handle rewrites the whole list's order to 0..n-1 in one write through
`ItemRepository.reorderItems`; a row cannot cross the completed boundary, and
the handle is hidden while a due-date or priority sort or a search is active,
because neither has a single insertion point. New items take one past the
highest order, and the undo path renumbers on restore.
- `Settings` - `locale`, `legacyTheme` (the pre-3.0 light/dark choice,
  honored at launch until the user changes the theme, then cleared back to the
  `ThemeMode.system` placeholder), `fabAnimation`, `onboardingDismissed`,
  `accent` (the `AppAccent` name, defaulting to `green`), `widgetListName`
  (the list the home-screen widget mirrors, or null for Today) and
  `hapticsEnabled` (light app haptics, defaulting to true).

**Backups:** `services/backup_service.dart` builds a versioned JSON document
(`schemaVersion`, `hiveSchemaVersion`, `exportedAt`, `settings`, and every list
with `name`, `order`, `pinned`, `icon`, `color` and its items' `id`, `text`, `isCompleted`,
`isArchived`, `completedAt`, `dueDate`, `hasDueTime`, `priority`, `note`,
`order` and `tags`) and encodes it with `compute`, so both mapping and `jsonEncode` run
off the UI thread. `hiveSchemaVersion` records the storage schema version the
data was written under, so an import can run migrations from there instead of
from 0.
The document carries no list id, because a backup must restore onto another
device: the import assigns every list a fresh id.
The file is written as `pandoo-backup-YYYY-MM-DD.json` to the documents
directory; a second export on the same day gets `-2`, then `-3`, and so on,
so an earlier backup is never overwritten. The settings screen exposes it as
"Export backup", hands the file to the OS share sheet through `share_plus`,
and shows the path inline in the Backup section (or an error icon and message
if writing or sharing fails), alongside a storage-used row sized from the open
box files. An "Encrypt export" switch wraps the document in an AES-256-GCM
wrapper (key from PBKDF2-HMAC-SHA256, salt and nonce stored beside it, never
the passphrase) before writing; import detects the wrapper and asks for the
passphrase, failing cleanly on a wrong one. `parseBackup` accepts
`schemaVersion` 1 to 11 (the current `backupSchemaVersion` is 11, which drops
`settings.theme`; a legacy `theme` key is ignored whatever its value. It adds the
item archive fields, the accent, the item priority, the item note, the item
order, the item tags, the list icon and colour, the item `parentId` and then the
item repeat rule (`repeat` and `repeatInterval`, an unknown name is refused); an
item
without a `priority` reads as none, one without a `note` as no note, one
without an `order` takes its position in the document, one without `tags` as no
tags, one without a `parentId` as top level, and a list without an `icon` or
`color` as the default look) and reads the document back; it
powers the round-trip test and is the base for import. Imported tags go
through `normalizeTags`, so a hand-edited file cannot store duplicates or an
over-long tag.

**CSV export:** `services/csv_export.dart` writes one list as RFC 4180 CSV
(`text`, `completed`, `dueDate`, `priority`, `note`, `order`, `tags`, CRLF line ends,
fields
quoted when they hold a comma, quote or line break) as UTF-8 with a BOM so Excel
picks the right encoding. `dueDate` is the due date as an ISO 8601 UTC instant, empty when
the item has none. `priority` is the `ItemPriority` name, `none` for an
unprioritised item, `note` is the item's note, empty when it has none, and
`order` is the item's manual position and `tags` is the item's tags joined by
commas. The
file is `pandoo-<list>-YYYY-MM-DD.csv` in the documents
directory and goes to the share sheet from the detail screen's overflow menu.
The JSON backup stays the restore format; CSV is the one-way exit and carries
no ids or completion times and skips archived items.

### 3.3. Theme Engine

`AppTheme` builds Material 3 light and dark `ThemeData` from a bamboo-green
palette and sets `fontFamily: 'Inter'`. Inter is bundled under `assets/fonts/`
and registered in `pubspec.yaml`; the app never fetches fonts at runtime.

`ThemeController` owns the effective light/dark mode. The app follows the
system brightness live while open (it is a `WidgetsBindingObserver` and
`MaterialApp` listens to it). At launch it adopts a light or dark choice saved
by a pre-3.0 build and keeps it while the system changes. The saved choice is
cleared when the user taps the home app bar toggle, so the toggle sets a
session-only override to the opposite of the effective mode and the next launch
follows the system again. The icon and tooltip always show the effective light
or dark mode, never an auto/system option. The Settings "Theme color" section
only picks the accent seed.

`AppAccent` offers green, blue, purple and orange seeds. Every accent other
than green derives its `primary`/`onPrimary` pair with `ColorScheme.fromSeed`;
green keeps the shipped `#4CAF50` light and `#66BB6A` dark pair so the default
look is unchanged. Schemes are memoised per accent and brightness, so a
settings change reuses them instead of reseeding.

### 3.4. UI / Navigation

No routing package. Navigation is `Navigator.push` with `MaterialPageRoute`
from the home list to the detail screen. Pushing a list card flies its title
into the detail app bar through matching `Hero` widgets tagged with the list
id, and the flight is skipped when the platform asks for reduced motion. A
list with a custom icon or colour also shows a round badge on its card and in
the detail app bar, flown between them by a second Hero tagged `<id>-icon`; an
unstyled list renders no badge, so the default look is unchanged. The card menu
opens `ListStyleDialog` to pick an icon, an emoji or one of
the app accent colours, and the foreground of the badge is chosen from the
colour's luminance so it stays readable in both themes.
Settings open as a full-screen page pushed with `MaterialPageRoute`. The page
groups its controls into rounded, titled section cards; the accent picker is a
swatch grid and the language row opens a separate searchable picker dialog.

The app runs in every orientation. From `twoPaneBreakpoint` (840 logical
pixels, `core/layout/app_layout.dart`) upward the home screen stops pushing the
detail screen and puts it in a second pane beside a `listPaneWidth` list pane
instead: `ShowLists` calls back in place of `Navigator.push`, and the opened
list is addressed by its stable id so a rename keeps the pane open.
`DetailScreen` renders without a `Scaffold` or back button when `embedded` is
set. On a single-pane screen a wide layout still caps a column of content at
`maxContentWidth` (600) through `ContentWidth`, and the settings page keeps
its safe area. Both layouts resize with the on-screen keyboard.

The home screen app bar opens the agenda: a Today tab listing every open item
due today and an Upcoming tab grouping the open items due in the next seven
days by day, each with its list name. Tapping an item opens its list. Items due
on an earlier day stay on their list, and undated ones stay there too.

`pandoo://` links are the one navigation entry point for notifications,
widgets, shortcuts and intents. A widget checkbox sends
`pandoo://list/<name>/item/<itemId>/complete`, which is the one route that also
does work before navigating: it marks the item complete, then opens its list.
`parseDeepLink` in `core/deep_link.dart` turns a
URI into a route, and `DeepLinkService.handleUri` in
`services/deep_link_service.dart` resolves it against storage, pushes the
detail screen through the app-level navigator key, or shows a snackbar when the
target is gone. `pandoo://today` opens the agenda, because Today is a view of
the due items rather than a list. The scheme is registered in
`AndroidManifest.xml` and `Info.plist`; the routes are documented in the README.

**Quick add.** The home app bar button (the overflow menu on a narrow screen),
`pandoo://quick-add?text=<item>`, the Android launcher shortcut and the Android
share sheet all open `QuickAddScreen`, which previews a line before saving it.
`core/quick_add_parser.dart` is the only reading logic: pure Dart, no network,
English words only, and a phrase it does not recognise stays in the title, so a
failed parse saves the raw text with no due date. A bare time that has already
passed means tomorrow. The field stops at `TodoItem.maxTextLength`, and a longer
shared line is cut to it. Android delivers a share or a text selection through
`MainActivity` on the `pandoo/quick_add_intent` channel
(`services/quick_add_intent_service.dart`), which turns the text into the same
`pandoo://quick-add` link. There is no iOS share extension; an extension target
needs Xcode, so iOS uses the in-app button and the link.

**OS integration contract.** `core/os_intent.dart` holds the contract native
and Dart share. `buildIntentAddLink`, `buildIntentListLink` and
`buildIntentTodayLink` build the same `pandoo://` routes that `parseDeepLink`
reads, with a slash in a list name percent-encoded so "Home/Work" stays one
path segment. `findListByName` prefers an exact name before trimming and
ignoring case, so a spoken name reaches a stored list while a typed link never
lands in a list that differs only by case; `DeepLinkService` resolves every
list route through it and opens the canonical stored name. `todaySummary`
renders the Today tab's `dueToday` entries as `- item (list)` lines, and
`buildTodaySnapshot` prefixes them with a `date=YYYY-MM-DD` local date stamp
(an empty day still carries the stamp).

`services/today_snapshot_service.dart` writes `today.txt` in the iOS Documents
directory through an injectable `TodaySnapshotSink`. It writes on start, after
every stored change, and on resume, covering the same points as the widget
refresh because the app runs no background work. `FileTodaySnapshotSink`
writes `today.txt.tmp` and renames it over `today.txt`, so a reader racing a
write sees either the old complete document or the new one, never a truncated
file. The date stamp lets a later-day read reject yesterday's snapshot instead
of speaking stale items. The document is started from `main.dart` and is iOS
only.

**Native shells.** The Swift and Kotlin targets only route and format; they
hold no list or item logic.

- iOS: `ios/Runner/OsIntents.swift` defines `AddItemIntent`,
  `OpenListIntent`, `ReadTodayIntent`, the offline `PandooShortcuts` phrases,
  `OsIntentsLink` and `TodaySnapshot`. Add and Open build a `pandoo://` link
  with the same percent-encoding as Dart (a slash, `?`, `#` or `%` in a list
  name stays inside one path segment) and open the app once from `perform`
  with `openAppWhenRun` off, so iOS cannot foreground the app without the
  link and drop the preview. Read Today runs without opening the app, checks
  the `date=` stamp of `today.txt` against the current local date and speaks
  the lines; a missing file answers `Nothing is due today.`, a stale day asks
  the user to open Pandoo to refresh. `AppDelegate` calls
  `OsIntents.updateShortcuts()` on launch, and `project.pbxproj` lists
  `OsIntents.swift` in the Runner target. The deployment target stays at
  13.0: the App Intents are `@available(iOS 16.0, *)` guarded and simply do
  not appear before iOS 16.
- Android: `res/xml/shortcuts.xml` declares the quick-add and Today static
  shortcuts, both opening the shared routes through `MainActivity`.
  `QuickAddTileService` is a stateless `TileService` that opens
  `pandoo://quick-add` with `startActivityAndCollapse` (the `PendingIntent`
  overload on API 34+). `AndroidManifest.xml` registers it with the
  system-held `android.permission.BIND_QUICK_SETTINGS_TILE`; it adds no
  `uses-permission`, so the app set stays `POST_NOTIFICATIONS`,
  `RECEIVE_BOOT_COMPLETED` and `SCHEDULE_EXACT_ALARM` (no `INTERNET`).
  `res/values/strings.xml` holds the English native labels and
  `res/drawable/ic_quick_add_tile.xml` the tile glyph; ARB files cannot
  localize launcher labels or intents.

**OS integration setup to confirm on a Mac.** The iOS shell needs Xcode to
compile and run on a device:

1. Confirm `OsIntents.swift` is in the Runner target (file group and Sources
   phase in `project.pbxproj`), build, and check Siri, Spotlight and the
   Shortcuts app show Add item, Open list and Read Today and their phrases.
   No Info.plist key or App Group is needed while the intents live in the app
   target; moving them to an intent extension needs both, plus the App Group
   id in both targets.
2. Confirm the deployment target can stay at iOS 13.0 (the intents are
   availability-guarded for iOS 16+) and that `Read Today` returns the current
   day's lines after `TodaySnapshotService` writes a fresh `today.txt`.
3. Android: build, confirm both launcher shortcuts appear from
   `android.app.shortcuts` and add the tile from the quick settings edit
   screen; the tile must open the quick-add preview and the Today shortcut
   must open the Today and Upcoming agenda. The permission set stays as
   listed above.

### 3.5. Home-screen Widgets

One Dart contract feeds both widgets. `core/widget_snapshot.dart` renders a
`WidgetSnapshot` for either Today or one list: the header title (the list name,
or the localized "Today"), the link that opens it, and up to `widgetMaxItems`
open items, each with its due instant and a `pandoo://list/<name>/item/<id>/complete`
link. Today is exactly the Today tab's set. `services/widget/widget_service.dart`
builds the document and writes it through an injectable `WidgetSnapshotSink`:
`PlatformWidgetSnapshotSink` over the `pandoo/widget` channel in the app, and
`FileWidgetSnapshotSink` in tests. Nothing in the native code selects, sorts or
stores list data; it only formats the document and forwards taps.

The widget shows the list named by `Settings.widgetListName`, or Today when
that is null. The settings screen's widget section sets it; a renamed or deleted
list falls back to Today and clears the stored name after the fallback write,
so a failure to clear the setting never loses the snapshot. The document is
rewritten on start, on any list or settings change, and when the app resumes,
so a Today snapshot does not keep yesterday's items.

**Storage.** WidgetKit runs out of process, so the snapshot cannot live in a
Hive box. The app target stores the JSON in the App Group defaults
(`group.com.teamsuperpanda.pandoo`, key `snapshot`); on Android both processes
run in one app, so `SharedPreferences` (`pandoo_widget`, key `snapshot`) is
enough. Both stores hold one small document, not a mirror of the lists.

**Check-off.** A checkbox sends the `complete` link. The deep link handler is
the only writer: it sets the item complete and opens its list. The widget
never writes Hive, so the two cannot disagree about list data.

**Refresh strategy and OS throttling.** The app writes once on start, on every
`lists` box or settings change (coalesced to at most one extra pass), and the
write itself asks the platform to redraw: `GlanceAppWidget.updateAll` on
Android, `WidgetCenter.reloadAllTimelines()` on iOS. As a fallback for an app
that stays closed, the Android provider declares `updatePeriodMillis` at the
OS floor of 30 minutes, and the iOS timeline asks for a new entry 30 minutes
out. Neither platform guarantees either fallback: Android batches widget
updates and may delay them, and WidgetKit honours a daily reload budget
(roughly 40 to 70 timeline reloads) and can ignore a request. The widget
therefore always re-reads the last written document, so a delayed refresh
shows stale but valid data rather than an error. A check-off is delivered to
the app even when the widget is stale, and the handler rejects an item that is
gone.

**Native code, isolated.**
- Android: `android/app/src/main/kotlin/com/teamsuperpanda/pandoo/widget/`
  (`PandooWidget`, `PandooWidgetReceiver`, `WidgetBridge`, `WidgetSnapshot`),
  the receiver in `AndroidManifest.xml`, `res/xml/pandoo_widget_info.xml` and
  the `widget_*` strings in `res/values/strings.xml`. Glance needs the Compose
  compiler plugin, declared in `app/build.gradle.kts` and
  `settings.gradle.kts`; the dependency is `androidx.glance:glance-appwidget`.
- iOS: `ios/PandooWidget/` (bundle, timeline provider, shared snapshot reader,
  `en.lproj/Localizable.strings`) plus the `pandoo/widget` handler in
  `Runner/AppDelegate.swift` and `Runner/Runner.entitlements`.
- The authoring container has no JDK, Android SDK or Xcode, so neither native
  target was compiled. `flutter analyze` and the Dart tests cover the contract,
  the snapshot writer, the check-off payload and the links only.

**Maintainer setup (Xcode).** Create a Widget Extension target named
`PandooWidget` with bundle id `com.teamsuperpanda.pandoo.PandooWidget` and iOS
17 or newer (the view uses `containerBackground`), add the Swift files under
`ios/PandooWidget/` to it, and add
`WidgetSnapshot.swift` to the Runner target as well. Add the App Group
`group.com.teamsuperpanda.pandoo` capability to both targets (the Runner
entitlements file is committed; set `CODE_SIGN_ENTITLEMENTS` to it and enable
the capability in the developer portal). Add `PandooWidget` to the Runner's
"Embed App Extensions" (or "Embed Foundation Extensions") build phase. The
Android receiver, metadata and Gradle wiring are committed; open the module in
Android Studio once to let Gradle sync resolve Glance and the Compose compiler
plugin.

**Native strings.** The header and item text come from Dart, already
localized. The empty state lives in each platform's resources
(`res/values/strings.xml` and `PandooWidget/en.lproj/Localizable.strings`) and
is documented here because it is the one string the app cannot supply.

### 3.6. State Management

No state management package. Widgets subscribe to Hive through
`ValueListenableBuilder` and to settings through `SettingsService().notifier`.

### 3.7. Due Reminders

`NotificationService` owns which items get a reminder. An item earns one when
it has a due time, is open, its due instant is still ahead, and it falls inside
a rolling 14-day window (`reminderWindow`). Nothing further out is ever
scheduled: a due date can move, and a pending alarm for a date months away
would only waste one of the platform's limited slots.

The window is re-armed, not merely topped up. `syncWindow` gathers every
earned reminder, sorts by due instant, keeps the soonest
`maxPendingNotifications` (64, the iOS cap), and cancels the rest. It is the
only reminder path, so the cap has one owner: it runs on app start (`main`), on
every return to the foreground (`NotificationWindowKeeper` observing
`AppLifecycleState.resumed`), after a backup import, and after any edit that
changes a reminder (a due time, a completion, a delete undo or a list rename).
The soonest-first order is what makes the cap safe on iOS: the
OS drops pending notifications past 64, so the ones that survive are the ones
due first.

Android exact alarms are optional. `syncWindow` reads
`NotificationService.canScheduleExact()` once per sweep and passes the answer to
`LocalNotificationScheduler.schedule`, which uses `exactAllowWhileIdle` when
granted and `inexactAllowWhileIdle` otherwise, so a missing
`SCHEDULE_EXACT_ALARM` grant degrades the reminder time instead of dropping the
reminder, and a batch of reminders costs one platform read rather than one
each. The permission is declared in the manifest, requested once notification
permission is granted, and offered again from the settings row when an earlier
grant left it missing. Android 13+ `POST_NOTIFICATIONS` is requested through
the same flow, and a denial falls back to the notification settings screen.
Exact alarm availability is exposed by `NotificationService.canScheduleExact()`.

Reboots need no Dart work. The manifest registers the plugin's
`ScheduledNotificationBootReceiver` for `BOOT_COMPLETED` and
`MY_PACKAGE_REPLACED`, and the plugin re-registers the alarms it persisted,
with the exact or inexact mode each was scheduled with. The Dart side only
re-arms the rolling window, which is why app start and resume are the
mechanism and a separate boot handler would duplicate the plugin.

iOS behaviour to document, not to code around: only the next 64 pending
notifications survive, so the window caps at 64 and orders soonest first; a
denied permission leaves reminders unscheduled until it is re-enabled, and the
app never reschedules behind the user's back; delivery can drift by seconds to
minutes because the system coalesces alarms, which inexact mode widens. A
timezone change does not move a reminder because due instants are scheduled in
UTC.

### 3.7 Repeating items

An item carries one rule: none, daily, weekly, monthly, yearly, plus an
interval, so "every 3 weeks" is one weekly rule at interval 3. The rule lives
on the open occurrence only. `core/recurrence.dart` is the single copy of the
arithmetic: `nextOccurrence` builds the next date from the local calendar
fields, so the wall-clock time survives a DST change (09:00 stays 09:00 and the
UTC instant moves by the hour the zone shifted) and a day the target month does
not have is clamped (31 January plus one month is 28 or 29 February).
`nextOccurrenceOnOrAfter` jumps straight to the first occurrence at or after a
given instant, so a task missed for years lands on the right day without
stepping one interval at a time.

Two paths create the next occurrence, and both leave the previous one where it
is:

- **Completion.** `ItemRepository.setCompletion` (and `toggleCompletion`)
  appends a fresh open copy on the next occurrence and clears the rule on the
  finished one, so the rule always sits on the active occurrence and one
  completion can never produce two successors. The finished copy stays as
  history in the list.
- **A lapsed due date.** `rollOverdueRecurring` runs at app start and on every
  resume, from the same two points that re-arm the reminder window. An open
  recurring item whose due date has passed keeps its place as an overdue row
  without its rule, and a new open copy appears on the next occurrence.

The limitation is honest: the app runs no background work, so a repeat that
lapses while the app is closed is only rolled forward the next time it opens or
resumes, not at the moment the due date passes. The reminder sweep runs after
the roll in `main` and in `NotificationWindowKeeper`, so the new occurrence's
reminder is armed in the same pass.

## 4. Module Boundary Convention

- `screens/` - full screens, compose widgets and may use services.
- `widgets/` - reusable components; no direct service access except the shared
  list actions that the screen wires in. Never import a screen.
- `dialog/` - modal dialogs and the settings screen; may read and write settings.
- `services/` - singleton Hive access, exposing `ValueListenable`.
- `models/` - Hive models and adapters, no app-layer dependencies.
- `core/` - cross-cutting theme and spacing tokens, list ordering, deep link
  parsing and startup recovery helpers.

## 5. Data Stores

### 5.1. Hive

- `lists` - one `ListModel` per list, keyed by the list id.
- `settings_db` - one `Settings` under `app_settings`.
- `meta` - the integer `schema_version` used by the migrations in 5.2.

All three live in the app documents directory via `path_provider` (through
`hive_ce_flutter`). Data at rest is unencrypted.

Box names, typeIds and the on-disk format are those of Hive 2: `hive_ce` is a
drop-in fork, so an install migrated from `hive` 2.2.3 opens its existing files
unchanged. `test/services/hive_v2_migration_test.dart` reads a box written by
`hive` 2.2.3 (`test/fixtures/hive_v2/`) through the app's own services to keep
that promise honest.

### 5.2. Schema migrations

The `meta` box stores an integer `schema_version`. `StorageService.init` opens
the quarantine-safe `lists` box and `meta`, then runs the ordered migrations in
`lib/services/schema_migration.dart` before anything reads the data. Version 3
rewrites the `lists` box from list-name keys to list-id keys. Version 4 added
the item due date fields, version 5 the item priority field and version 6 the
item note field; all of them decode as empty when absent, so none has anything
to rewrite. Version 7 fills in the item `order` field, rewriting each list's
items with their current insertion index so an existing list keeps its order.
Version 8 added the item `tags` field, which decodes as an empty list when
absent, so it has nothing to rewrite. Version 9 added the list `icon` and
`color` fields, which decode as null (the default look) when absent, so it has
nothing to rewrite either. Version 10 added the item `parentId` field, which
decodes as null (top level) when absent, so it has nothing to rewrite. Version
11 added `Settings.widgetListName`, which decodes as null (Today) when absent,
so it has nothing to rewrite either. Version 12 added the repeat rule fields,
which decode as no repeat when absent, so it has nothing to rewrite. Version 13
retired `Settings.theme`: the adapter still reads legacy field 1 so the saved
light/dark choice is honored at launch until the user changes it, and writes
keep a `ThemeMode.system` placeholder, so it has nothing to rewrite. Version 14
nothing to rewrite. Version 14 sets `Settings.onboardingDismissed` for an
existing install (one whose settings box already holds a record) so an upgraded
user with no lists skips the first-run screen, while a fresh install keeps the
default false. It opens the settings box through `SettingsService.openBox`,
which registers the settings adapters before `SettingsService.init` runs.
Version 15 added `Settings.hapticsEnabled`, which decodes as enabled when
absent, so it has nothing to rewrite either.

Rules for changing a model:

1. Add the new Hive field with a new `@HiveField` index. Never reuse or reorder
   an existing index.
2. Bump `currentSchemaVersion` and add an entry to `buildSchemaMigrations` for
   the new version.
3. The migration must be idempotent and must not throw on data it already
   converted.
4. Add a test that starts from the previous version and walks forward, using a
   real box fixture.
5. A migration only advances the stored version after it completes, so a
   failure is retryable and never leaves a half-version.

## 6. External Integrations / APIs

None. No HTTP client, no accounts, no telemetry, no crash reporting, no network
dependencies. Fonts are bundled as assets, never fetched at runtime. The only
platform integrations are `path_provider` (storage and backup file location),
`share_plus` (hands the backup file to the OS share sheet, under the
`applicationId.flutter.share_provider` FileProvider the plugin declares),
`flutter_native_splash` (launch screen configuration), `app_links`
(`pandoo://` links, no network access) and `package_info_plus` (version shown
on the About screen). The home-screen widget uses a plain method channel
(`pandoo/widget`) and the platform's own widget framework, so it adds no Flutter
plugin. All of them run locally.

## 7. Deployment & Infrastructure

- **CI/CD:** `.github/workflows/ci.yml` runs a `changelog` job that checks the
  bundled changelog and store release notes and metadata, a `reuse` job for
  `reuse lint`, and an analyze/test job running `bash tool/check_docs.sh`,
  `flutter pub get`, `gen-l10n`, the `check_l10n` gate, formatting, `flutter
  analyze`, `dart run tool/dcl_ratchet.dart`, `tool/asset_budget.sh`,
  `flutter test --coverage --concurrency=2`, `tool/coverage_gate.sh
  coverage/lcov.info` (55% floor on app code) and coverage uploads.
- **Release:** `.github/workflows/release_please.yml` runs with the repository
  `GITHUB_TOKEN` and calls `.github/workflows/release.yml` with the new tag when
  a release PR is merged. `release.yml` also runs on a pushed `v*` tag or a
  manual dispatch, validates the tag against `pubspec.yaml`, checks the bundled
  changelog and store release notes and metadata, re-runs the CI gate on the
  tagged commit (formatting, analyze, `dart_code_linter` ratchet and tests),
  then calls `.github/workflows/play.yml` (Google Play production) and
  `.github/workflows/apple.yml` (App Store) with upload enabled. The GitHub
  Release is created as a draft and published only after both store uploads
  succeed. Both callable workflows can also be dispatched by hand and default
  to `upload: false` (build and sign only). Store changelogs come from
  `release_notes.json` (keyed
  by Play locale code, with App Store locales mapped including `en-US` ->
  `en-AU`) via `tool/release_notes.dart` across 32 store locales; the newest
  `CHANGELOG.md` section supplies the `en-US` copy, truncated to 500
  characters, and an explicit `en-US` entry in `release_notes.json` is the
  fallback when the changelog is missing or has no entry.
  The in-app changelog data comes from `CHANGELOG.md` via
  `tool/build_changelog.dart`. The Apple lane uploads the localized metadata
  folder and release notes with the build, creates missing App Store
  localizations, submits for review and releases automatically. Play prunes
  metadata folders without a Play listing before uploading.
- **Platforms:** Android and iOS.
- **Code generation:** Hive adapters are committed and edited in place; the
  in-app changelog data file is generated from `CHANGELOG.md`.
- **Distribution:** Google Play and App Store Connect; release-please creates
  the tag and draft GitHub Release, and the release workflow publishes it after
  both stores succeed.
- **Dependabot:** weekly pub and GitHub Actions updates.

## 8. Security Considerations

- **Data at rest:** Hive files in the app documents directory, not encrypted.
- **Network:** no network calls, no telemetry, no analytics, no accounts.
- **OS backups:** excluded. Android uses `allowBackup="false"` and
  `fullBackupContent="false"`; iOS excludes the Documents directory from backup
  in `AppDelegate.swift`.
- **Accessibility:** semantic labels for lists, items and actions; localized
  screen-reader strings.

## 9. Development & Testing

- **Tests:** 82 Dart files under `test/`: 76 `*_test.dart` suites covering
  core, item and list ordering, models, adapters, services, schema migrations,
  the Hive 2 to `hive_ce` fixture, backups, localization, dialogs, widgets,
  screens, bootstrap and the large-library benchmark, plus 6 support files (the
  fake notification scheduler, the Hive fixtures, the test helpers, the widget
  wrapper, the mock box and the store frame).
  Golden screenshots cover five devices in light and dark, plus a landscape
  tablet (`tablet_golden_test`) of the two-pane layout.
- **Linting:** `very_good_analysis`, plus `dart_code_linter` ratcheted against
  `tool/dcl_baseline.json` via `dart run tool/dcl_ratchet.dart`.
- **Localization:** `l10n.yaml` at the repo root, 75 ARB files in `lib/l10n`.
  Every ARB file carries every key in `app_en.arb`; the six regional English
  files override spellings and the other 68 locales hold translated strings.
  `tool/check_l10n.dart` fails on a new untranslated key or on a non-English
  value identical to English unless the key and locale are on its deliberate
  allowlist. `tool/l10n_baseline.json` is empty and exists only for documented
  exceptions.
- **Injection for tests:** `StorageService.setTestInstance()` and
  `SettingsService.setTestInstance()` swap in test boxes.
- **Mock box:** `test/widgets/helpers/mock_box.dart`.

### 9.1. Performance budgets

`test/benchmark/large_library_benchmark_test.dart` seeds 10,000 items across
50 lists in a real Hive box in a temporary directory, then measures:

| Measurement | Budget |
| --- | --- |
| Cold read: open the `lists` box and read every list and item | 2000 ms |
| Single add (median of 20 samples after a warmup) | 100 ms |
| Single toggle (median of 20 samples after a warmup) | 100 ms |
| Home list first frame of the 50-list home, visible cards only (widget harness, build and layout only) | 750 ms |
| Detail rebuild after a toggle, 200 items (write plus rebuild) | 300 ms |

`flutter test test/benchmark` enforces them; the normal CI test job runs
`flutter test --coverage`, which includes this directory, so a regression over
budget fails CI. Each run prints its measured values as `[benchmark]` lines.
These are ceilings with headroom for a shared runner, not targets. Change the
constants in the test and this table together.

The write budgets assume `flutter test` may run other suites in parallel on the
same runner, so the median is measured under CPU contention.

Not measured: dropped frames and rasterisation. The widget harness has no raster
thread, so the frame rows time build and layout only.

Not measured: search. #85 is still open, so the only filtering today is the
inline `where` in `screens/detail.dart`, not a benchmarkable API. Add a search
row here when that feature lands.

## 10. Future Considerations

Named routes are tracked as v3 work rather than implemented here. Lists already
carry stable ids and schema migrations are in place (see 5.2).

Backup export ships from the settings screen (see 3.2). Import and the in-app
restore flow are future work.

## 11. Project Identification

- **Project:** Pandoo
- **Repository:** https://github.com/teamsuperpanda/pandoo
- **License:** MIT
- **Last updated:** 2026-12-20

## 12. Glossary

**Hive / hive_ce:** embedded key-value database for Dart. Pandoo uses
`hive_ce`, the maintained fork of Hive 2 that keeps the same file format.

**ValueListenableBuilder:** Flutter widget that rebuilds when a listenable
changes.

**Singleton service:** a class exposing one shared instance through a factory
constructor.

**TypeAdapter:** Hive's serialization mechanism for custom types.

**Material 3:** Flutter's Material Design 3 implementation.
