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
Developer ID yet), so macOS blocks the first launch with "Apple could not
verify Velta…". The app is not damaged. Approve it once, either:

- try to open Velta, then open **System Settings → Privacy & Security**,
  scroll down and click **Open Anyway** (confirm with your password), or
- clear the download quarantine in Terminal:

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
