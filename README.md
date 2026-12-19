# Convexio Homebrew Tap

Official Homebrew tap for [Convexio](https://convexio.de) command-line tools.

```sh
brew tap convexio/tap
```

## Available Tools

| Tool | macOS (Cask — no Xcode CLT required) | Linux / Formula | Project |
| --- | --- | --- | --- |
| `stratactl` | `brew install --cask convexio/tap/stratactl` | `brew install convexio/tap/stratactl` | [Strataplane](https://strataplane.com) telemetry control plane CLI |
| `seponio` | `brew install --cask convexio/tap/seponio` | `brew install convexio/tap/seponio` | [Seponio](https://www.seponio.com) fleet backup & data vault CLI |
| `excubioctl` | `brew install --cask convexio/tap/excubioctl` | `brew install convexio/tap/excubioctl` | [Excubio](https://www.excubio.com) event correlation & on-call control plane CLI |
| `obsigio` | `brew install --cask convexio/tap/obsigio` | `brew install convexio/tap/obsigio` | [Obsigio](https://www.obsigio.com) enterprise agentic control plane CLI |
| `seriesgate` | `brew install --cask convexio/tap/seriesgate` | `brew install convexio/tap/seriesgate` | [Seriesgate](https://github.com/convexio/seriesgate) local-first Prometheus/OTLP metrics proxy CLI |
| `dirlume` | `brew install --cask convexio/tap/dirlume` | `brew install convexio/tap/dirlume` *(macOS arm64)* | [Dirlume](https://github.com/convexio/dirlume) native macOS disk explorer & Time Machine auditor CLI |
| `passage` | — | `brew install convexio/tap/passage` | [Passage](https://github.com/convexio/passage) age-backed password manager CLI |

All macOS binaries are Developer ID–signed and Apple-notarized.
