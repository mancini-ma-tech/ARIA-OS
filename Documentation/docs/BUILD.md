[English](BUILD.md) · [Italiano](BUILD.it.md)

# Build guide

## Prerequisites
Use an isolated Debian x86-64 development VM or disposable CI runner with enough disk space. The build downloads many packages and uses elevated privileges; do not run the privileged workflow on a production host. The 4 GiB VM in CI is the **boot test**, not a minimum build specification.

Clone the repository, inspect the branch and hooks, then on a disposable Debian Trixie environment install build dependencies:

```bash
sudo apt-get update
sudo apt-get install -y git sudo live-build debootstrap xorriso squashfs-tools ca-certificates
bash scripts/preflight.sh
```

The CI marks `live/auto/config` and hooks executable before running `bash scripts/build.sh` in a privileged Debian Trixie container. Replicate those steps only in an isolated environment; see [workflow](../../.github/workflows/build-iso.yml). Run `bash scripts/build.sh` from the repository root after preparing permissions. It calls `lb config` and `lb build`, and moves the ISO to `dist/ARIA-OS-Genesis-amd64.iso`.

```bash
cd dist
sha256sum ARIA-OS-Genesis-amd64.iso > SHA256SUMS
sha256sum -c SHA256SUMS
```

Building is not validation; follow [Testing](../TESTING.md). Local builds can differ because package repositories and runner images change. Never claim byte-for-byte reproducibility without pinned inputs and comparison. See [release process](../RELEASE-PROCESS.md).
