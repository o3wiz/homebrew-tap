# Homebrew Tap for Nox

Official Homebrew tap for [Nox](https://github.com/o3wiz/nox) — a native GPU-accelerated log explorer written in Rust with GPUI Community Edition.

## Install

```sh
brew install --cask o3wiz/tap/nox
```

This installs **Nox.app** into `/Applications` and links the `nox` CLI binary onto your `PATH`.

> **Note:** Nox releases are ad-hoc signed (not notarized with an Apple Developer ID). If macOS Gatekeeper blocks the first launch, run:
> ```sh
> xattr -cr /Applications/Nox.app
> ```
> or right-click **Nox.app** → **Open**.

> **Note:** If Homebrew's Python `nox` formula is already installed, Homebrew keeps the formula binary at `$(brew --prefix)/bin/nox` and still installs **Nox.app** cleanly.

## Upgrade

```sh
brew upgrade --cask o3wiz/tap/nox
```

## Uninstall

```sh
# Remove Nox.app and the linked nox CLI binary
brew uninstall --cask nox

# Also remove Nox config (~/.config/nox) and session state (~/Library/Application Support/nox)
brew uninstall --cask --zap nox
```

## License

MIT — see [LICENSE](LICENSE).
