# Submix Homebrew tap

Install [Submix](https://github.com/tirthdhedhi/submix), a macOS menu-bar audio mixer:

```sh
brew install --cask tirthdhedhi/submix/submix
```

No separate `brew tap` command is required.

If a recent Homebrew version asks you to trust this cask, use `brew trust --cask tirthdhedhi/submix/submix`, then repeat the install.

Requires macOS 15+ and Apple Silicon. This tap currently distributes the **0.6.0 Beta 3, build 17** DMG with a pinned SHA-256 checksum.

## First launch

The beta is ad-hoc signed and **not notarized by Apple**. macOS may block it. If you trust the download, attempt to open Submix, then use the per-app **Open Anyway** control under System Settings → Privacy & Security. Do not disable Gatekeeper globally. Managed Macs may not permit exceptions.

Allow system-audio access for processing. Accessibility is optional for media-key controls; Bluetooth access is optional for paired-device discovery. Microphone audio is not recorded.

## Update or remove

```sh
brew update
brew upgrade --cask tirthdhedhi/submix/submix
brew uninstall --cask submix
```

Uninstall does not intentionally erase saved preferences. Quit Submix before replacing or removing it. If an existing manual installation conflicts, resolve that installation first rather than forcing an overwrite.

## Maintainers

For each release, update the cask version, immutable release URL and SHA-256 together. Validate with `brew info --cask tirthdhedhi/submix/submix` and `brew fetch --cask tirthdhedhi/submix/submix`, and test installation in an isolated app directory. Never replace a published DMG without issuing a new version/checksum. No quarantine-removal scripts or Gatekeeper bypasses belong in this tap.

Source and issues: https://github.com/tirthdhedhi/submix

License: GPL-3.0-only; see LICENSE.
