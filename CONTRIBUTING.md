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

## Code quality

- `flutter gen-l10n` if you changed an ARB file.
- `dart format lib/ test/`.
- `flutter analyze` must print `No issues found!`.
- `flutter test --coverage` must pass.
- Add or update tests for behavior changes; UI changes need a widget test and,
  when the layout is intentional, updated goldens (`flutter test --update-goldens`).
- Never use `// ignore:` to silence a lint.

## Localization

Every user-facing string belongs in the ARB files. Add new keys to
`lib/l10n/app_en.arb` (the template), translate them in the other ARB files or
rely on the documented English fallback, then run `flutter gen-l10n`. Locales
that do not yet define a key fall back to English at runtime; this is documented
in `lib/l10n/README.md`. Do not hardcode English in widgets. Issue #31 completes
the translations and adds a CI gate for missing keys.

## Assets and branding

Bundled artwork is CC BY 4.0 and the code is MIT. The Pandoo name, panda mark
and store records are not licensed for reuse; see `TRADEMARKS.md`.

## Licenses

Code is MIT, bundled artwork is CC BY 4.0, and the Inter font is OFL-1.1 (see
`LICENSES/OFL-1.1.txt`, `ASSETS-LICENSE.md` and `THIRD_PARTY.md`).

## Release signing

Release builds need a keystore. Create `android/key.properties` (gitignored) or
set the environment variables:

```
storeFile=/absolute/path/to/upload-keystore.jks
storePassword=...
keyAlias=upload
keyPassword=...
```

The Gradle build fails rather than fall back to the debug key. Never commit a
keystore or its passwords.

## Pull requests

1. Create a feature branch from the active development branch.
2. Make your changes.
3. Ensure `flutter analyze` and `flutter test` pass.
4. Update tests if you add functionality.
5. Submit a PR with a clear description of the change.
