# homebrew-mistty

Homebrew tap for [Mistty](https://github.com/milch/mistty) — a native macOS terminal built on Ghostty.

## Install

```sh
brew install --cask milch/mistty/mistty
```

This installs `Mistty.app` in `/Applications` and adds `mistty-cli` to your PATH.

## Requirements

- macOS 14 (Sonoma) or newer
- Apple Silicon (arm64)

## Notes

The cask strips the `com.apple.quarantine` attribute after install, so the app launches without Gatekeeper prompts. This is necessary because Mistty is currently ad-hoc codesigned rather than signed with a Developer ID.

## Updating

The cask is updated automatically by the [release workflow](https://github.com/milch/mistty/blob/main/.github/workflows/release.yml) in the main Mistty repo on every new `v*` tag.

Save your work before upgrading from direct mode or a release older than 0.16.0. Quit Mistty with Cmd+Q, then run `brew upgrade --cask mistty` from Terminal.app. Older installations may lack the automatic quit hook.

In daemon mode, Cmd+Q leaves sessions running. Open the updated app to reconnect to a compatible daemon. Run `mistty-cli version` to compare the app, CLI and daemon versions. After you close all sessions and quit the updated app, the old daemon retires and the next launch starts the new one.

If an update is incompatible, reopen the matching release to finish your work. For an immediate restart, save your work and run `mistty-cli daemon stop` from Terminal.app with a matching CLI. Confirming the stop ends shells and foreground jobs. Restoring the saved layout starts new jobs.
