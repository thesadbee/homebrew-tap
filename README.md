# homebrew-tap

Official Homebrew Tap for [TriFecta](https://github.com/thesadbee/TriFecta) — a tri-color grouping Chinese input method for macOS based on Rime/Squirrel.

## Install

```bash
brew install --cask thesadbee/tap/trifecta
```

Or tap first, then install:

```bash
brew tap thesadbee/tap
brew install --cask trifecta
```

## Upgrade

```bash
brew upgrade --cask thesadbee/tap/trifecta
```

## Uninstall

Uninstall the input method while keeping your personal dictionary and Rime settings (`~/Library/Rime`):

```bash
brew uninstall --cask trifecta
```

To also remove `~/Library/Rime` and all preferences/caches:

```bash
brew uninstall --cask --zap trifecta
```
