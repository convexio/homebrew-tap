# Convexio Homebrew Tap

Official Homebrew tap for [Convexio](https://convexio.de) command-line tools.

```sh
brew tap convexio/tap
```

## Available Tools

| Tool | macOS (Cask — no Xcode CLT required) | Linux / Formula | Project |
| --- | --- | --- | --- |
| `stratactl` | `brew install --cask convexio/tap/stratactl` | `brew install convexio/tap/stratactl` | [Strataplane](https://strataplane.com) telemetry control plane CLI |
| `seponio` | `brew install --cask convexio/tap/seponio` *(from v0.4.1)* | `brew install convexio/tap/seponio` | [Seponio](https://www.seponio.com) fleet backup & data vault CLI |
| `passage` | — | `brew install convexio/tap/passage` | [Passage](https://github.com/convexio/passage) age-backed password manager CLI |

Additional CLIs (`excubioctl`, `obsigio`, `seriesgate`, `dirlume`) publish automatically to this tap on their next tagged release.
