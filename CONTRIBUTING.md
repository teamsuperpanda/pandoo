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

## Checks

CI runs these in addition to the test suite:

- `bash tool/check_docs.sh` - documentation paths and commands resolve
- `dart run tool/check_l10n.dart` - localization key parity
- `dart run tool/dcl_ratchet.dart` - dart_code_linter findings stay at or under
  `tool/dcl_baseline.json`; burn the baseline down with refactors, not `--update`
- `tool/asset_budget.sh` - runtime asset byte budget
- `tool/coverage_gate.sh coverage/lcov.info` - app-only line coverage floor of
  55%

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

## Releasing

Releases are driven by release-please: merge the release PR and it bumps the
`pubspec.yaml` version and build number, creates the `vMAJOR.MINOR.PATCH` tag and
a draft GitHub Release. `release-please-config.json` sets `skip-changelog`, so
`CHANGELOG.md` stays the curated, user-facing source of truth and is never
replaced by release-please's commit list. The Release Please workflow runs with
the repository `GITHUB_TOKEN` and calls `.github/workflows/release.yml` in the
same run.

The release workflow validates that the tag is `vMAJOR.MINOR.PATCH` and matches
`pubspec.yaml`, checks that `CHANGELOG.md` has an entry for the version and that
the bundled `lib/services/changelog_data.dart` is current, and checks every store
locale's release notes and listing metadata. A second job re-runs the CI checks
on the tagged commit. Only then does it call the reusable
`.github/workflows/play.yml` and `.github/workflows/apple.yml` workflows with
`upload: true`, publishing to the Google Play production track and the App Store
destination. The GitHub Release stays a draft until both store uploads succeed,
then the release workflow publishes it. Google Play submissions go to review
automatically when the upload finishes; Apple uploads the build and localized
metadata, creates any missing App Store localizations, submits the version for
review and releases it automatically after approval. The release workflow also
runs when a `v*` tag is pushed or when it is dispatched from the Actions tab
with a tag input. No PAT secret is required. Because release-please uses
`GITHUB_TOKEN`, GitHub holds the release PR's CI run for owner approval; approve
it in the Actions tab and wait for green before merging the release PR.

Both store workflows can also be run on their own from the Actions tab with
"Run workflow", against any branch or tag:

- `upload` (both, default `false`): `false` builds and signs without uploading,
  `true` publishes. A Play dry run still needs the upload keystore; an Apple dry
  run still needs App Store Connect credentials.
- Google Play `track`: `internal` (default) or `production`. Play uploads the
  listing copy and the per-locale changelog for the build number from
  `android/fastlane/metadata/android/<locale>/changelogs/<build>.txt`, and prunes
  locale folders that have no store listing in the Play Console (Play rejects
  changelogs for those languages). Currently the listing has 27 languages;
  `en-GB`, `pt-PT`, `vi`, `zh-TW` and `uk` are pruned before upload.
- Apple `destination`: `testflight` (default) or `app-store`. `testflight` sets
  the en-AU What to Test note from `ios/fastlane/metadata/en-AU/release_notes.txt`
  (Pandoo's primary App Store locale is `en-AU`); `app-store` uploads the build
  plus the localized metadata and `release_notes.txt` for every locale folder in
  `ios/fastlane/metadata` (32 locales), creates any missing App Info and Version
  localizations, submits the version for review and sets automatic release after
  approval.

Put the publishing secrets in a `Release` environment (Settings ->
Environments). Do not add required reviewers: both stores publish automatically
from a tag. Secret names:

- Android: `ANDROID_KEYSTORE_BASE64`, `ANDROID_STORE_PASSWORD`,
  `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`, and `PLAY_SERVICE_ACCOUNT_KEY`
  (only needed when `upload` is true). The service account needs Play Console
  app access with release and store-listing permissions.
- iOS signing and upload: `TEAM_ID`, `ASC_KEY_ID`, `ASC_ISSUER_ID`,
  `ASC_KEY_CONTENT` (the App Store Connect API key `.p8`, raw or base64). The
  iOS lane uses Xcode automatic signing with the API key; no `match` repo is
  needed.


### Store metadata and release notes

Store listings are localized beside the release copy for 32 locales:

- App Store folders in `ios/fastlane/metadata/<locale>` hold `name.txt` (brand
  `Pandoo`), `subtitle.txt`, `description.txt`, `keywords.txt`,
  `support_url.txt`, `privacy_url.txt` and the generated `release_notes.txt`.
  The folder names use App Store Connect locale shortcodes (`zh-Hans`, `es-MX`,
  `hi`, `id`, `vi`, ...); Pandoo's primary App Store locale is `en-AU`.
- Google Play folders in `android/fastlane/metadata/android/<locale>` hold
  `title.txt` (brand `Pandoo`), `short_description.txt`,
  `full_description.txt` and the generated `changelogs/<build>.txt`. The folder
  names use Play locale codes (`es-419`, `hi-IN`, `it-IT`, ...).

Store copy lives in `release_notes.json`, keyed by Play locale code, for every
locale in the store locale tables in `tool/release_notes.dart` (Play allows 500
characters per note). Every note must mention the current `pubspec.yaml`
version. The newest `## ` section of `CHANGELOG.md` supplies the `en-US` note,
truncated to 500 characters; an explicit `en-US` entry in `release_notes.json`
is only the fallback when the changelog is missing or has no entry. `iosLocales` maps each Play code to its App Store folder shortcode:
`en-US` -> `en-AU` because the primary App Store locale is `en-AU` (and e.g.
`ar` -> `ar-SA`, `es-419` -> `es-MX`, `iw-IL` -> `he`, `zh-CN` -> `zh-Hans`,
`zh-TW` -> `zh-Hant`). `dart run tool/release_notes.dart` regenerates the
per-locale Play changelogs and iOS release notes, and CI runs
`dart run tool/release_notes.dart --check` so stale or missing copy fails before
release. `--check` also validates every listing folder: required files must be
non-empty, App Store fields must fit their limits (name 30, subtitle 30,
description 4000, keywords 100, release notes 4000, optional promotional text
170), Play fields must fit theirs (title 30, short description 80, full
description 4000), titles must be exactly `Pandoo`, and no listing text or
release note may contain an em dash (use a hyphen, comma or parentheses).

`CHANGELOG.md` is the curated in-app changelog source. Run
`dart run tool/build_changelog.dart` to regenerate
`lib/services/changelog_data.dart`; `--check` fails when the generated file is
stale or when `pubspec.yaml` has no non-empty `CHANGELOG.md` entry.

The Play listing locale set and the metadata folders must match. If a language
has no Play listing in the Play Console, either add the listing there or remove
its folder; the Play workflow prunes folders without a listing before upload.
`--check` requires a note for every metadata folder and a folder for every note
in both stores. For Apple, deliver uploads every locale folder present and
creates missing App Info and Version localizations, so adding a language means
adding the matching folder and a `release_notes.json` entry. App Store version
metadata is locked while a version is waiting for review or in review, so apply
metadata changes before submitting or in the next version.

To add a new language, add folders under both metadata trees with their listing
files, extend the `playLocales` and `iosLocales` maps in
`tool/release_notes.dart`, and add a matching Play-keyed `release_notes.json`
entry.

### Privacy manifest and data safety

`release_notes.json` is the single source of store changelog copy. Re-audit the
iOS privacy manifest (`ios/Runner/PrivacyInfo.xcprivacy`), which declares the
required-reason codes `C617.1` and `CA92.1` and must keep
`ITSAppUsesNonExemptEncryption` false, and the Play Data safety form on every
dependency bump.

### Release checklist

Before merging a release PR:

1. Add or refresh the curated `CHANGELOG.md` entry for the target version. The
   in-app changelog data is generated from this file with
   `dart run tool/build_changelog.dart`.
2. Update `release_notes.json` for the target version in all 32 store locales
   and mention the version (Play limit 500 characters). An explicit `en-US`
   entry is only the fallback; normally `en-US` is generated from the newest
   `CHANGELOG.md` entry and truncated to 500 characters. Keep the
   localized listing copy in `ios/fastlane/metadata` and
   `android/fastlane/metadata/android` within each store's limits.
3. Run `flutter gen-l10n`, `flutter analyze`,
   `flutter test --concurrency=2`,
   `dart run tool/build_changelog.dart`,
   `dart run tool/release_notes.dart`,
   `dart run tool/dcl_ratchet.dart`, `bash tool/check_docs.sh`,
   `tool/asset_budget.sh`, `tool/coverage_gate.sh coverage/lcov.info`,
   `dart run tool/build_changelog.dart --check`, and
   `dart run tool/release_notes.dart --check`. Commit any regenerated files
   so `git status` is clean.
4. Push any changelog or release-note edits to `main` and let Release Please
   refresh its PR, then merge the release PR once CI is green. Release Please
   bumps `pubspec.yaml`, tags `vX.Y.Z` and creates a draft GitHub Release.
5. Merging the release PR starts the release workflow, which builds and uploads
   automatically: Google Play gets the production release with localized
   listing copy and notes (Play review then publishes it) and the App Store
   gets the build with localized metadata and release notes, a review
   submission, and automatic release after Apple approves. The GitHub Release is
   published only after both store uploads succeed.
6. Before a release, dry-run the Play and Apple workflows with
   `upload: false` to check both builds and their signing; the release workflow
   itself publishes to production on both stores with no internal/TestFlight
   promotion step.
7. If `release-please-config.json` ever pins `release-as` for a one-off version,
   remove it after the release PR merges so later versions use normal semver
   bumps.

## Labels

Unlabelled issues default to `medium`. New work targets the current milestone.

## Dependencies

A new runtime dependency needs a justification in the PR and must not add
network access, telemetry or an account.
