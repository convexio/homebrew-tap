# Convexio Homebrew Tap

Official Homebrew tap for Convexio tools.

## Install Passage CLI

```sh
brew install convexio/tap/passage
```

This installs the native Rust `passage` CLI (drop-in replacement for
[FiloSottile/passage](https://github.com/FiloSottile/passage) with built-in age 1.3
post-quantum & hardware-key support, `passage ask` one-time QR secret transfer, and
`passage pair` two-way QR device pairing with Passage for iOS/macOS).

## Install stratactl

On macOS (recommended — prebuilt binary cask, no Xcode Command Line Tools required):

```sh
brew install --cask convexio/tap/stratactl
```

On Linux (or macOS with Xcode Command Line Tools installed):

```sh
brew install convexio/tap/stratactl
```

This installs the `stratactl` CLI for the [Strataplane](https://strataplane.com) telemetry
agent control plane.
