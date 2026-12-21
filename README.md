<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/images/github/banner.png">
  <img src="assets/images/github/banner.png" alt="Pandoo">
</picture>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License"></a>
  <img src="https://img.shields.io/badge/Dart-3.12+-blue?logo=dart" alt="Dart">
  <img src="https://img.shields.io/badge/Flutter-3.44+-blue?logo=flutter" alt="Flutter">
  <img src="https://img.shields.io/github/last-commit/teamsuperpanda/pandoo" alt="Last commit">
</p>

<p align="center">
  <a href="https://play.google.com/store/apps/details?id=com.teamsuperpanda.pandoo"><img src="https://img.shields.io/badge/Google%20Play-414141?logo=google-play&logoColor=white" alt="Google Play"></a>
  <a href="https://apps.apple.com/us/app/pandoo/id1559676245"><img src="https://img.shields.io/badge/App%20Store-0D96F6?logo=apple&logoColor=white" alt="App Store"></a>
</p>

**Fast. Minimal. Private. No clouds, no accounts.** Pandoo is a local-first todo list.

Pandoo keeps your lists and tasks on your device and nothing else. There is no signup, no sync and no telemetry. The source is on [GitHub](https://github.com/teamsuperpanda/pandoo) under the [MIT license](LICENSE).

Built by [Team Super Panda](https://www.teamsuperpanda.com).

---

## What it does

Pandoo does the small number of things a todo list should do, and nothing else.

- **Multiple lists** - create, rename and delete lists.
- **Pin lists** - keep important lists at the top.
- **Reorder lists** - drag unpinned lists into the order you want.
- **Todo items** - add items, check them off, swipe to delete.
- **Search within a list** - filter items as you type.
- **Clean completed** - remove every completed item in one action.
- **Light and dark themes** - follow the system or pin a theme.
- **75 locales** - bundled ARB translations, choice of language in settings.
- **Optional FAB animation** - turn the floating button animation off.

Pandoo has no network permission, no accounts and no telemetry. Nothing you type leaves the device, and Pandoo data is excluded from Android auto-backup and iCloud backups.

---

## Security

Found a vulnerability? Report it privately through [GitHub private vulnerability reporting](https://github.com/teamsuperpanda/pandoo/security/advisories/new), not in a public issue.

---

## Deep links

Pandoo registers the `pandoo://` URL scheme on Android and iOS. Every link goes
through one handler, so notifications, home-screen widgets, Siri Shortcuts,
Tasker and any other app that can open a URL land in the same place. Links work
when Pandoo is closed (cold start) and when it is already running.

| Link | Opens |
|---|---|
| `pandoo://list/<name>` | The list called `<name>` |
| `pandoo://list/<name>/item/<itemId>` | The list that contains that item |
| `pandoo://list/<name>/item/<itemId>/complete` | Completes that item, then opens its list |
| `pandoo://list/<name>/add?text=<item>` | Adds `<item>` to the list, then opens it |
| `pandoo://today` | The Today and Upcoming agenda |
| `pandoo://quick-add?text=<item>` | Previews `<item>` as a new item before saving |

Lists are keyed by name, so a link's id is the list name. Percent-encode
anything that is not URL-safe: a space is `%20`.

```text
pandoo://list/Shopping
pandoo://list/Work/add?text=Send%20the%20report
pandoo://list/Shopping/item/item_1730000000000_1_ab12cd
pandoo://today
```

If the list or item is gone, Pandoo opens normally and shows a short message
instead of failing.

**iOS Shortcuts:** the built-in Pandoo intents cover add, open and Today, or
add an "Open URLs" action with a `pandoo://` link.
**Tasker:** use "Browse URL" (or an intent with action `VIEW` and data set to
the link). On Android, test from a shell with:

```bash
adb shell am start -a android.intent.action.VIEW -d "pandoo://list/Shopping"
```

## Quick add

The home screen's quick-add button, the `pandoo://quick-add` link, the Android
launcher shortcut and Android's share sheet all open the same preview. Nothing
is saved until you confirm.

The line is read on the device, with no network call and no model. English
words are recognised:

- `today`, `tomorrow`
- `in N days`
- a weekday name or abbreviation (`fri`, `friday`), meaning the next one
- an optional time: `5pm`, `9am`, `17:30`, with an optional leading `at`; a
  time on its own means today, or tomorrow once that time has passed

The recognised phrase is removed from the title and the due date is shown
beside it. Anything the parser does not recognise stays in the title, so an
unrecognised date word is never lost: the item is saved as typed, with no due
date. Date words in other languages are not translated yet; English is the
fallback for every locale.

**Android capture:** an `ACTION_SEND` (`text/plain`) share and the text
selection menu's `ACTION_PROCESS_TEXT` both open the preview with the shared
text. The launcher shortcuts (quick add and Today) are declared in
`android/app/src/main/res/xml/shortcuts.xml`, and the quick settings tile
`QuickAddTileService` opens the same quick-add link. No new permission is
needed.

**iOS:** Siri and the Shortcuts app ship three App Intents: add an item, open a
list by name, and read what is due today. The phrases work offline and route
through the same links, so nothing is sent off the device. Read Today uses the
dated `today.txt` summary written by the app. There is no iOS share extension
yet, because an extension target needs Xcode to build and sign; iOS gets the
in-app button and the `pandoo://quick-add` link only.

---

## Tech

| Layer | Choice |
|---|---|
| UI | Flutter with Hive reactive listeners |
| Storage | Hive (local, no server) |
| L10n | ARB + `flutter gen-l10n` |
| Fonts | Inter (bundled, no network calls) |
| Tests | `flutter_test`, golden screenshots |

No backend. No sync. No analytics. No app data leaves your device.

---

## Run it

Requirements: Flutter 3.44 or newer with Dart 3.12.

```bash
git clone https://github.com/teamsuperpanda/pandoo.git
cd pandoo
flutter pub get
flutter gen-l10n
flutter run
```

Hive adapters (`*.g.dart`) and the localization output are committed, so no
code-generation step is needed for a normal build. If you change a Hive model
field, update the matching `*.g.dart` adapter by hand (see
[CONTRIBUTING.md](CONTRIBUTING.md)).

### Tests

```bash
flutter test --concurrency=2
```

CI runs the suite with `--coverage --concurrency=2` and adds the repo checks:

- `bash tool/check_docs.sh` - documentation paths and commands stay current
- `dart run tool/check_l10n.dart` - every locale keeps the full key set
- `dart run tool/dcl_ratchet.dart` - dart_code_linter findings stay at or under
  `tool/dcl_baseline.json`
- `tool/asset_budget.sh` - runtime assets stay within budget
- `tool/coverage_gate.sh coverage/lcov.info` - app-only line coverage floor of 55%

Run the integration smoke test on a connected emulator or device with:

```bash
flutter test integration_test/app_test.dart
```

Goldens are part of the suite. Update them with
`flutter test --update-goldens` when a UI change is intentional, and commit the
new images.

Store release notes come from `release_notes.json` via
`dart run tool/release_notes.dart`; the newest `CHANGELOG.md` entry supplies
the `en-US` copy, with an explicit `en-US` entry used only as fallback (see
[CONTRIBUTING.md](CONTRIBUTING.md)).

---

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md), then look for
[good first issues](https://github.com/teamsuperpanda/pandoo/labels/good%20first%20issue).

---

## License

The code is [MIT licensed](LICENSE), copyright 2021-2026 Team Super Panda. Use
it, modify it and redistribute it, including commercially, as long as the
copyright notice is kept.

Bundled artwork is CC BY 4.0 and the Inter font is OFL 1.1; see
[LICENSES/](LICENSES/) for the full texts.

Pandoo was relicensed from PolyForm Noncommercial 1.0.0 to MIT in 2026.
