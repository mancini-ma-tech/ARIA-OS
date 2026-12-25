# ARIA OS · Genesis 0.2.0 Beta

[Italiano](README.md) · [Tested source](https://github.com/mancini-ma-tech/ARIA-OS/tree/dde50de4b1f8e9f5d4943eb9924b1ebdaa28e695) · [UEFI test log](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51572989819/job/159401618337)

![Underground desktop in the Italian Live session](Documentation/underground.png)

ARIA OS is a Debian 13 Live distribution created by [Massimiliano Mancini](https://github.com/mancini-ma-tech). Underground combines KDE Plasma on Wayland with a violet desktop theme, a floating panel and the Calamares installer.

## Current Beta

[Download the verified ISO and SHA256SUMS](https://github.com/mancini-ma-tech/ARIA-OS/releases). The Beta introduces Chromium, ARIA Center, Store, Update, hardware reports and compressed RAM swap. Releases from main are gated by VM validation. Physical hardware and Secure Boot still need testing.

## Historical Alpha validation

1. Open the [tested build](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51572989819) and download the temporary **ARIA-OS-Genesis-amd64** artifact while available. Sign in to GitHub first. If it has expired, check [Releases](https://github.com/mancini-ma-tech/ARIA-OS/releases).
2. Extract the ZIP and run `sha256sum -c SHA256SUMS` in the extracted directory. Stop if verification fails.
3. Start with an isolated x86-64 UEFI VM, 2 virtual CPUs, 4 GiB RAM and an empty 32 GiB virtual disk. Attach the ISO read-only. Keep physical disks disconnected.
4. Choose **Live system (amd64)**. Use `aria-info` to identify the system and `aria-check` to inspect services. The Live session defaults to Italian.

On 24 December 2026, QEMU reached the [installer](Documentation/installer.png), [completed installation](Documentation/complete.png) and showed the [installed login screen](Documentation/login.png) after removing the ISO. The temporary account was absent from the installed disk.

Physical USB boot, Secure Boot and device compatibility remain unverified. Use Live mode only on physical hardware. Report issues [here](https://github.com/mancini-ma-tech/ARIA-OS/issues/new/choose).

Glass, Core, Intelligence, Terminal, Store, Connect and Bridge are planned components. See [the Italian overview](README.md) for milestones.

© 2026 Massimiliano Mancini · Original materials are subject to the [proprietary license](LICENSE). Third-party licenses remain in effect.
