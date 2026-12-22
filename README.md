# 4ndrs/apps

Shared macOS [Homebrew tap](https://docs.brew.sh/Taps) for apps by 4ndrs.

## PureViewer 0.1.0

The [release](https://github.com/4ndrs/pureviewer/releases/tag/v0.1.0) app is ad hoc signed and lacks Developer ID signing and notarization. Gatekeeper may block first launch. Keep quarantine enabled and stop if macOS blocks the app. Distribution validation is still pending.

Review the tap and its updates before installing. Homebrew [implicitly trusts the named package](https://docs.brew.sh/Tap-Trust) when you install by fully qualified name. Both definitions share a name and commands, so choose one and specify its type.

- For Finder and Applications integration, use `brew install --cask 4ndrs/apps/pureviewer`. Homebrew selects the native Apple Silicon or Intel DMG and links both commands to the app executable. Leave binary linking enabled.
- For a local build without an Applications bundle, use `brew install --formula --build-from-source 4ndrs/apps/pureviewer`. This requires the macOS build tools. Homebrew supplies Rust and Cargo uses the release lockfile. No bottle is required.

Run `brew update`, review the changes, then use `brew upgrade --cask 4ndrs/apps/pureviewer` or `brew upgrade --formula --build-from-source 4ndrs/apps/pureviewer`. Check `test "$(command -v pview)" -ef "$(command -v pureviewer)"` and launch each command with an image path containing spaces.

Quit PureViewer and back up preferences before migrating. Use `brew install --cask --adopt 4ndrs/apps/pureviewer` only for an identical existing app. If versions differ or adoption fails, preserve the old bundle outside Applications and resolve any existing CLI links with their owner first. Keep newer builds until you intend to downgrade. Avoid force, overwrite and zap.

To switch or remove, quit and run either `brew uninstall --cask 4ndrs/apps/pureviewer` or `brew uninstall --formula 4ndrs/apps/pureviewer` for the installed type. Verify both names are free before installing the alternative. The definitions check the opposite package directory in the same Homebrew prefix. Check other prefixes and manual copies separately. If a directory remains, inspect it before proceeding. Preserve backups until both commands work and preferences are intact. Remove a failed managed installation normally before restoring backups. Untap only when no other installed apps use this tap.

## Maintainer checks

Run `ruby tools/check.rb` with Ruby 3.1 or later. Synthetic inputs exercise the [release layout](https://github.com/4ndrs/pureviewer/issues/117), digest rejection, Ruby syntax, architecture selection, link declarations and switching using a minimal Ruby fixture. No Homebrew installation is performed.

For each approved release, independently confirm its tag, checked commit and immutable published assets against the approved workflow output. Download the two DMGs, source tarball, LICENSE, THIRD-PARTY-NOTICES.txt and SHA256SUMS into a clean directory. Checksums alone cannot establish provenance. Run e.g. `ruby tools/generate.rb 0.1.0 /path/to/assets /path/to/new-output`. The output directory must be new. Review both generated files and manually copy only Casks/pureviewer.rb and Formula/pureviewer.rb into the corresponding tap directories in one update PR. Reject reused versions. Keep other packages intact.

Before distribution validate the actual Homebrew loaders, audit and style in an isolated test installation. On native Intel and Apple Silicon, test both fresh installs, both conflict directions, switching, adoption and different-version migration. Confirm the app ID dev.4ndrs.pureviewer, version, architecture and signature. Keep quarantine enabled. Ad hoc signing provides no Developer ID or notarization. Record Gatekeeper assessment and Finder first launch separately. A blocked launch fails distribution validation. Test a second authorized release, repeat update and upgrade, verify preserved preferences, then uninstall and check unrelated packages remain intact. Record results and pending checks in [PureViewer #12](https://github.com/4ndrs/pureviewer/issues/12).
