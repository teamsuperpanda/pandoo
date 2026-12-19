# Contributing

Contributions are welcome. This project is MIT licensed and ships without
network access, accounts or telemetry; keep it that way.

## Getting started

1. Fork the repository and clone your fork.
2. Install dependencies: `flutter pub get`.
3. Generate the localization code: `flutter gen-l10n`.
4. Check your setup: `flutter analyze && flutter test`.

`*.g.dart` Hive adapters and the `lib/l10n/app_localizations*.dart` output are
committed. A normal build needs no code generation. If you change a Hive model
field, update the matching `*.g.dart` adapter by hand to keep it in sync
(`build_runner` is not a dependency).

## Branches and pull requests

- `main` is the development branch and holds the unreleased 3.0.0; releases
  are tagged from it.
- Branch from `main`, keep the change focused, and open the PR against it.
- Do not push directly to `main`; merges go through CI.

## License headers

Every new file must declare its licence so `reuse lint` passes. Either add an
SPDX header:

```dart
// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT
```

or add the file to the matching `[[annotations]]` block in `REUSE.toml`.
Code is MIT, bundled artwork is CC BY 4.0, and the Inter font is OFL-1.1.

## Translations

Every ARB file under `lib/l10n` carries every key in `app_en.arb`. The
regional English files (`app_en_AU.arb` and the like) override regional
spellings; the other 68 locales hold translated strings. Community
translation PRs are welcome and can target a single locale:

1. Edit `lib/l10n/app_<locale>.arb` (the file name uses the locale code, e.g.
   `app_iw.arb` for Hebrew).
2. Keep every placeholder (`{path}`, `{name}`, `{query}`, `{version}`,
   `{count}`) and ICU plural block (`{count, plural, ...}`) intact; translate
   only the readable text.
3. Run `flutter gen-l10n && dart run tool/check_l10n.dart` and commit the
   regenerated `lib/l10n/app_localizations*.dart` files.
4. Open one PR per locale (or a small set of related locales) and name the
   locale in the title.

English copy lives in `app_en.arb`. A PR that adds an English string must add
its translation to every ARB in the same change. `flutter gen-l10n` writes
`lib/l10n/untranslated.json`, and CI runs `dart run tool/check_l10n.dart`,
which fails on any key missing from a locale and on any non-English value
identical to English that is not a deliberate cognate or brand on the
allowlist in `tool/check_l10n.dart`. If a translation is genuinely not
possible yet, record the gap in `tool/l10n_baseline.json` in the same PR and
explain why in the PR body. The baseline is currently empty; removing entries
is always welcome, and do not expand it silently.

## Manual adapter workflow

`build_runner` and `hive_generator` are not dependencies; the `*.g.dart`
adapters are committed and edited by hand. When a Hive model changes:

1. Add the field with a new `@HiveField` index; never reuse or reorder one.
2. Update the matching `*.g.dart` adapter's field count, read map and write map.
3. Run the schema migration rules in ARCHITECTURE.md (bump the version, add a
   migration, add a fixture test).
4. Use `copyWith` at mutation sites; never rebuild a model by hand and drop a
   field that was just added.
5. Run `flutter analyze` and the storage tests.

## Release signing

Release builds need a keystore. Create `android/key.properties` (gitignored) or
set environment variables, then the Gradle build signs with the upload key:

```
storeFile=/absolute/path/to/upload-keystore.jks
storePassword=...
keyAlias=upload
keyPassword=...
```

The same keys can be set as uppercased environment variables (`STOREFILE`,
`STOREPASSWORD`, `KEYALIAS`, `KEYPASSWORD`), with `KEYSTORE_PATH` accepted as an
alias for `storeFile`. The release build fails with a clear message rather than
fall back to the debug key. Never commit a keystore or its passwords.

## Labels

Unlabelled issues default to `medium`. New work targets the current milestone.

## Dependencies

A new runtime dependency needs a justification in the PR and must not add
network access, telemetry or an account.
