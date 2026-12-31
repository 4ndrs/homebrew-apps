# 4ndrs/apps

Shared macOS [Homebrew tap](https://docs.brew.sh/Taps) for apps by 4ndrs.

## AniTrack 0.6.0

For the [released app](https://github.com/4ndrs/anitrack/releases/tag/v0.6.0)
in Applications, review the tap and install the cask. Homebrew selects the
Apple silicon or Intel DMG and links the `anitrack` command.

```sh
brew install --cask 4ndrs/apps/anitrack
```

Already installed manually? Quit AniTrack and back up your library.
For an identical app, use `brew install --cask --adopt 4ndrs/apps/anitrack`
instead. If it differs, preserve the old app outside Applications before
installing. Resolve any existing `anitrack` command first. Keep quarantine
enabled. Both release DMGs and their apps are signed with Developer ID
and notarized by Apple. On the first launch after upgrading, macOS may
ask for Keychain access to read your saved AniList login.

For a command-line installation of the desktop app without an Applications
bundle, use `brew install --formula --build-from-source 4ndrs/apps/anitrack`.
This requires macOS build tools. Homebrew supplies Rust and Cargo uses the
locked dependencies included in the release archive.

Run `anitrack -v` or `anitrack --version` to confirm that either installation
prints `AniTrack 0.6.0` without opening a window.

Run `brew update` and review tap changes. Once a newer release is in the
tap, quit AniTrack and run the matching command.

- Cask — `brew upgrade --cask 4ndrs/apps/anitrack`
- Formula — `brew upgrade --formula --build-from-source 4ndrs/apps/anitrack`

Both packages own `anitrack`. Before switching, uninstall the current type
with `brew uninstall --cask 4ndrs/apps/anitrack` or
`brew uninstall --formula 4ndrs/apps/anitrack`. Avoid force, overwrite and zap.

## PureStitch 0.2.0

Install the [testing release](https://github.com/4ndrs/purestitch/releases/tag/v0.2.0)
as a command-line tool. Homebrew supplies Rust at build time and FFmpeg at
runtime. The archive includes the locked Cargo dependencies.

```sh
brew install --formula --build-from-source 4ndrs/apps/purestitch
pstitch --version
pstitch episode.mkv 12:33.500 12:37.200
```

Replace the example with your local video and the times around one pan.
The CLI and mpv helper save PNGs in `~/Pictures/PureStitch/` using Unix
microsecond filenames. Existing files are protected. See the
[save settings](https://github.com/4ndrs/purestitch/blob/v0.2.0/README.md#saving-stitches)
to change the directory or use video names.

### Optional mpv helper

Install [PureMPV](https://github.com/4ndrs/PureMPV#installation) in an mpv
build with JavaScript support. Link the helper as your normal user. If you
already have a copy, move it aside or keep it and skip this step.

```sh
mkdir -p ~/.config/mpv/scripts
ln -s "$(brew --prefix purestitch)/share/purestitch/pstitch-helper.js" ~/.config/mpv/scripts/pstitch-helper.js
```

Restart mpv with PureMode on. Mark the start and end with **Ctrl+E**,
optionally crop with **C**, then press **Ctrl+J**. If mpv cannot find
`pstitch`, set `executable` in `~/.config/mpv/script-opts/pstitch-helper.conf`
to the absolute path printed by `command -v pstitch`. Make sure mpv can
also find `ffmpeg` on its PATH.

Use `brew upgrade --formula --build-from-source 4ndrs/apps/purestitch`
to upgrade or `brew uninstall --formula 4ndrs/apps/purestitch` to remove.
Remove your helper symlink if you uninstall.

## PureViewer 0.29.0

The [release](https://github.com/4ndrs/pureviewer/releases/tag/v0.29.0) includes disk images for Apple silicon and Intel. Both are signed with Developer ID and notarized by Apple. Keep quarantine enabled. After installing the cask, run `spctl -a -vv /Applications/PureViewer.app` and look for `accepted` and `source=Notarized Developer ID`. The source formula builds locally.

Review the tap and its updates before installing. Homebrew [implicitly trusts the named package](https://docs.brew.sh/Tap-Trust) when you install by fully qualified name. Both definitions share a name and commands, so choose one and specify its type.

- For Finder and Applications integration, use `brew install --cask 4ndrs/apps/pureviewer`. Homebrew selects the native Apple Silicon or Intel DMG and links both commands to the app executable. Leave binary linking enabled.
- For a local build without an Applications bundle, use `brew install --formula --build-from-source 4ndrs/apps/pureviewer`. This requires the macOS build tools. Homebrew supplies Rust (1.95 or later required) and Cargo uses the release lockfile. No bottle is required.

Run `brew update`, review the changes, then use `brew upgrade --cask 4ndrs/apps/pureviewer` or `brew upgrade --formula --build-from-source 4ndrs/apps/pureviewer`. Check `test "$(command -v pview)" -ef "$(command -v pureviewer)"` and launch each command with an image path containing spaces.

Quit PureViewer and back up preferences before migrating. Use `brew install --cask --adopt 4ndrs/apps/pureviewer` only for an identical existing app. If versions differ or adoption fails, preserve the old bundle outside Applications and resolve any existing CLI links with their owner first. Keep newer builds until you intend to downgrade. Avoid force, overwrite and zap.

To switch or remove, quit and run either `brew uninstall --cask 4ndrs/apps/pureviewer` or `brew uninstall --formula 4ndrs/apps/pureviewer` for the installed type. Verify both names are free before installing the alternative. The definitions check the opposite package directory in the same Homebrew prefix. Check other prefixes and manual copies separately. If a directory remains, inspect it before proceeding. Preserve backups until both commands work and preferences are intact. Remove a failed managed installation normally before restoring backups. Untap only when no other installed apps use this tap.

## Maintainer checks

Run `ruby tools/check.rb` with Ruby 3.1 or later. Synthetic inputs exercise the [release layout](https://github.com/4ndrs/pureviewer/issues/117), digest rejection, Ruby syntax, architecture selection, link declarations and switching using a minimal Ruby fixture. No Homebrew installation is performed.

### AniTrack

Verify the signed tag, successful release workflow and asset digests.
Download all seven release assets including the AppImage into a clean
directory. The AppImage is included in checksum verification only.
Run `ruby tools/generate.rb --anitrack 0.6.0 /path/to/assets /path/to/new-output`
with the new version. Review and copy only `Casks/anitrack.rb` and
`Formula/anitrack.rb` together in an update PR. Never reuse a version.

Run the fixture suite, Homebrew loaders, audit and style. On each Mac
architecture, check adoption, install, upgrade, conflicts and removal
in isolation. Confirm the signature, version, architecture, bundle ID
`dev.4ndrs.anitrack`, CLI link and Finder launch with quarantine enabled.
Check that both version flags print `AniTrack 0.6.0` for the native DMG
and the offline source build. Verify the library and settings survive an
upgrade. Keep validation results in the corresponding tap PR.

### PureStitch

Verify the upstream signed tag and published SHA256SUMS. Check the source
and helper against the reviewed tree and pin the source digest in
`Formula/purestitch.rb`. Run `ruby tools/check.rb`, Homebrew style and audit,
and an isolated offline source build. Check `brew test 4ndrs/apps/purestitch`,
compare the installed helper to the standalone asset and stitch a synthetic
pan. Check the user-created symlink across an upgrade.

### PureViewer

For each approved release, verify the signed tag and commit, then compare the published assets with the verified local release output. Download the two DMGs, source tarball, LICENSE, THIRD-PARTY-NOTICES.txt and SHA256SUMS into a clean directory. For owner-authorized PureViewer updates only, mutable GitHub assets are acceptable when all six downloads match the final verified files byte for byte and the package digests are pinned. Compare the source, license and notices with the approved CI build. Verify the signed and stapled DMGs against the final manifest from the signing Mac. Checksums alone cannot establish provenance. Run e.g. `ruby tools/generate.rb 0.29.0 /path/to/assets /path/to/new-output`. The output directory must be new. Review both generated files and manually copy only Casks/pureviewer.rb and Formula/pureviewer.rb into the corresponding tap directories in one update PR. Reject reused versions. Keep other packages intact.

Before distribution validate the actual Homebrew loaders, audit and style in an isolated test installation. On native Intel and Apple Silicon, test both fresh installs, both conflict directions, switching, adoption and different-version migration. Confirm the app ID dev.4ndrs.pureviewer, version, architecture and signature. Keep quarantine enabled. Verify Developer ID and notarization for both disk images and mounted apps. Record Gatekeeper assessment and Finder first launch separately. A blocked launch fails distribution validation. Test a second authorized release, repeat update and upgrade, verify preserved preferences, then uninstall and check unrelated packages remain intact. Record results and pending checks in [PureViewer #12](https://github.com/4ndrs/pureviewer/issues/12).
