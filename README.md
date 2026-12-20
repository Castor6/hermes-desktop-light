# Hermes Light for Apple Silicon

**English** · [简体中文](README.zh-CN.md)

Unofficial macOS builds of [Hermes Agent](https://github.com/NousResearch/hermes-agent) using the upstream `light` variant. Connect to a remote machine without bundling a local agent or Python runtime. This project is independent of Nous Research.

[Latest download](../../releases/latest) · [Build history](../../actions/workflows/light.yml)

Choose the DMG or ZIP for macOS 13+ on Apple Silicon. These builds are not Developer ID signed or notarized. macOS may block them. Verify the checksum against SHA256SUMS.txt before installing. Install updates manually.

A Linux job checks the latest stable release daily at 04:23 UTC or via Actions → Hermes Light → Run workflow. Published versions are skipped. An isolated macOS job builds the app with read-only permissions. A separate Linux job publishes the packages, upstream MIT license, source revision and checksums. GitHub may disable scheduled runs after 60 days of repository inactivity. Re-enable the schedule from Actions if needed.

## Homebrew

On Apple Silicon with macOS 13 or newer, run these commands once.

```sh
brew tap castor6/hermes-desktop-light https://github.com/Castor6/hermes-desktop-light.git
brew install --cask castor6/hermes-desktop-light/hermes-light
```

Quit Hermes Light before manually upgrading.

```sh
brew upgrade --cask hermes-light
```

The cask uses the separate `-adhoc.zip` asset with its own `.sha256` file. CI signs the app ad hoc and verifies the unpacked bundle with `codesign --verify --deep --strict`. Homebrew checks the download against the cask's SHA-256. Neither check establishes the developer's identity or provides Apple notarization. Gatekeeper may block launch. No automatic upgrade service is installed.
