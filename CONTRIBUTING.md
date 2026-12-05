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
(`build_runner` is not currently a dependency; see #58).

## Branches and pull requests

- `main` is the active development branch; v3.0 is being built there.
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

## Localization gate

`flutter gen-l10n` writes `lib/l10n/untranslated.json`. CI runs
`dart run tool/check_l10n.dart`, which fails when a key is missing in a locale
and is not already recorded in `tool/l10n_baseline.json`.

- Add new keys to `app_en.arb` and translate them in the ARB files.
- If you cannot translate yet, add the pair to the baseline in the same PR and
  say why in the PR body. Do not expand the baseline silently.
- Removing entries from the baseline is always welcome.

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

## Roadmap and labels

Milestones, the label taxonomy and triage rules are in [ROADMAP.md](ROADMAP.md).
New work targets the current milestone; unlabelled issues default to `medium`.
Check the roadmap before proposing a feature, and note that the out-of-scope list
is binding for the official app.

## Dependencies

Follow [DEPENDENCIES.md](DEPENDENCIES.md) before adding or upgrading a
package. A new runtime dependency needs a justification in the PR and must not
add network access, telemetry or an account.
