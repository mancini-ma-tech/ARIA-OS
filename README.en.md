<div align="center">

# ARIA OS — Project Genesis

**UNDERGROUND / 0.2.0 BETA**

[Italiano](README.md) · [Documentation](Documentation/README.md) · [Releases](https://github.com/mancini-ma-tech/ARIA-OS/releases) · [Builds](https://github.com/mancini-ma-tech/ARIA-OS/actions)

![Underground desktop](Documentation/underground.png)

*Dark by design. Built on Linux.*

</div>

## Identity
ARIA OS is an experimental Debian 13 Trixie distribution by [Massimiliano Mancini](https://github.com/mancini-ma-tech). Underground pairs KDE Plasma on Wayland with a violet desktop theme, floating panel and Calamares. The Beta includes Chromium, ARIA Center, Store, Update, Hardware Test, zram and new-account Baloo defaults.

## Validation
Alpha and Beta reached the installed login screen in QEMU; the Beta checks Live desktop, applications, zram and offline account state. [Alpha test](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51572989819) · [Beta test](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51746789945). A physical Chromebook Blooglet rev4 test and local APT Core upgrade were reported by the project; broader compatibility, Secure Boot, actual installed-session login and snapshot recovery still require validation.

## Native updates
`genesis/updates` contains the first `aria-core` package (0.2.1-1) and development workflow. The remote signed APT repository and integrated ARIA version upgrades are planned, not installed features. ISO release publication is under correction. See [Core](Documentation/ARIA-CORE.md), [APT repository](Documentation/APT-REPOSITORY.md) and [release process](Documentation/RELEASE-PROCESS.md).

## Start safely
Use a verified ISO and SHA256SUMS from Releases when both are available, or a successful build/boot artifact. Try a disposable QEMU/OVMF VM or read-only Live USB before installation; back up important data.

- [Installation](Documentation/INSTALLATION.md) · [Live USB](Documentation/LIVE.md) · [Hardware](Documentation/HARDWARE.md)
- [Documentation index](Documentation/README.md) · [Roadmap](Documentation/docs/ROADMAP.md) · [Troubleshooting](Documentation/TROUBLESHOOTING.md)
- [Contributing](Documentation/CONTRIBUTING.md) · [Security](Documentation/SECURITY.md)

© 2026 Massimiliano Mancini · [License](LICENSE) for original ARIA OS materials; third-party components keep their own licenses.
