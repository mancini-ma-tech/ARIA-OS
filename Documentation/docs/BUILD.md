[English](./BUILD.md) | [Italiano](./BUILD.it.md)

# Build plan

**Status:** build configuration not implemented or tested. The commands below prepare a proposed Debian development environment, not an ARIA OS ISO.

## Host
Use a Debian stable x86-64 VM (recommended on Windows) or a compatible Debian host. Suggested VM resources: 4 CPU threads, 8 GB RAM and 40 GB free disk, adjusted to available hardware. Take a snapshot before experimenting.

```bash
sudo apt update
sudo apt install git live-build xorriso qemu-system-x86
```

## Future build pipeline
1. Pin Debian release and package inputs.
2. Add live-build configuration under `live/` and review hooks.
3. Build in an isolated Linux environment with appropriate privileges.
4. Boot the generated ISO in QEMU and test a graphical session.
5. Generate SHA-256 checksums and publish test results.
6. Copy the ISO to an existing Ventoy drive and test boot on physical hardware.

Do not repartition or format the host disk. Ventoy installation itself can erase the selected USB drive; back it up first. Secure Boot and hardware compatibility require testing. Do not claim Ventoy support until validated.
