# Homebrew tap for Velta

[Velta](https://github.com/pbuzdin/velta) is a cross-platform Delta Chat client
(Tauri 2). This tap installs the universal macOS app (Apple Silicon and Intel).

```sh
brew install --cask pbuzdin/velta/velta
```

Installing by the full name trusts only this cask (Homebrew 6+ tap trust).
To install by the short name instead:

```sh
brew tap pbuzdin/velta
brew trust --cask pbuzdin/velta/velta
brew install --cask velta
```

## First launch: Gatekeeper

The macOS build is ad-hoc signed and **not notarized** (there is no Apple
Developer ID yet). Gatekeeper blocks the first launch of a non-notarized app
downloaded from the internet, so the cask's `postflight_steps` clears the
download quarantine (`xattr -dr com.apple.quarantine`) on `Velta.app` right
after install. Velta then opens with no prompt. Once Velta is notarized this
step will be dropped.

If you installed with `--quarantine`, or dragged the app from the DMG by hand,
approve it once: open **System Settings → Privacy & Security** and click
**Open Anyway** (macOS 15+ no longer offers right-click → Open), or run:

```sh
xattr -dr com.apple.quarantine /Applications/Velta.app
```

## Updates

Velta updates itself (signed updater archive), so the cask is marked
`auto_updates true` and `brew upgrade` leaves a running install alone. Use
`brew upgrade --cask --greedy velta` to force Homebrew to reinstall the latest
release. The cask's version and checksum are bumped automatically by the
release workflow in [pbuzdin/velta](https://github.com/pbuzdin/velta).

## Uninstall

```sh
brew uninstall --cask velta          # app only
brew uninstall --cask --zap velta    # also deletes accounts, caches and logs
```

`--zap` removes `~/Library/Application Support/org.velta` — your chat
accounts and keys. Back them up first if you need them.

## License

GPLv3, like Velta itself. See [LICENSE](LICENSE).

## Velta CLI (formula, macOS and Linux)

Velta CLI and TUI (`velta`) for macOS Apple Silicon and Linux x86_64:

```sh
brew install pbuzdin/velta/velta-cli
```

The formula installs the prebuilt `velta` binary from Velta CLI `cli-v*` GitHub
Releases and is updated automatically by `.github/workflows/velta-cli.yml` in
this tap. Source and usage notes:
[velta-cli README](https://github.com/pbuzdin/velta/tree/master/packages/velta-cli).
