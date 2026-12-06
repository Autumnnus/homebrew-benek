# Homebrew tap for Benek

This tap installs [Benek](https://github.com/Autumnnus/benek), a notch companion for macOS.

## Install

```bash
brew install --cask autumnnus/benek/benek
```

## Update

```bash
brew upgrade --cask benek
```

## Uninstall

```bash
brew uninstall --cask benek
```

To also remove Benek's settings, pets, shelf files and clipboard history:

```bash
brew uninstall --zap --cask benek
```

## Problems

Report problems with the app in the [Benek repository](https://github.com/Autumnnus/benek/issues). Open an issue here only if the cask itself is broken (for example, a wrong checksum or download link).

## Maintainers

The Benek release script (`scripts/release.sh`) writes the cask for each new version to `dist/benek.rb`. Copy it to `Casks/benek.rb` here after the GitHub release with the disk image is published.
