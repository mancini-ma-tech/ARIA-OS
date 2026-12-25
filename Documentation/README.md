[English](./README.md) | [Italiano](./README.it.md)

<div align="center">

# ARIA OS
### Hybrid Intelligent Operating System

**Linux at the foundation. Intelligence at the interface.**

![Status](https://img.shields.io/badge/status-planning-8957e5)
![Target](https://img.shields.io/badge/target-0.1.0%20Genesis-8957e5)
![Platform](https://img.shields.io/badge/platform-Linux-222222)

</div>

## Official PDF manuals · Genesis 0.2.0 Beta

- [Full manual · Italian and English · 56 pages](PDF/ARIA-OS-Genesis.pdf)
- [Compact manual · Italian · 20 pages](PDF/ARIA-OS-Compatto.pdf)

## Overview
ARIA OS is a proposed Linux-based desktop operating system with a custom graphical shell, integrated AI and compatibility tools. Its goal is to combine a responsive desktop with a coherent, privacy-conscious user experience.

> **Project status:** planning. No bootable image, custom desktop or AI service has been released. All features below are targets, not existing capabilities.

## Planned modules
| Module | Purpose |
|---|---|
| ARIA Core | System service orchestration |
| ARIA Glass | Qt/QML desktop shell |
| ARIA Intelligence | Optional local or remote AI assistance |
| ARIA Terminal | Terminal with opt-in command suggestions |
| ARIA Bridge | Wine-based Windows application compatibility |
| ARIA Connect | Android device integration |
| ARIA Store | Application discovery and package management |
| ARIA Live | Bootable Debian-based live image |

## Technology proposal
Debian stable, Linux, Qt 6/QML, Wayland, Rust, Python, APT, Flatpak and Wine. Initial target: x86-64 PCs. Windows application compatibility will vary by application.

## Getting started
Read the [architecture](docs/ARCHITECTURE.md), [build plan](docs/BUILD.md), [design specification](docs/DESIGN.md) and [roadmap](docs/ROADMAP.md). No installation instructions are available yet because there is no release.

## Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md), [security policy](SECURITY.md) and [code of conduct](CODE_OF_CONDUCT.md).

## License
Pending maintainer approval. See [LICENSE](LICENSE). Third-party components retain their own licenses.
