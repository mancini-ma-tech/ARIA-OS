#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

ERRORS=0

check_file() {
    if [[ -s "$1" ]]; then
        echo "[ OK ] $1"
    else
        echo "[FAIL] $1"
        ERRORS=$((ERRORS + 1))
    fi
}

echo "========================================"
echo " ARIA OS - GENESIS PREFLIGHT"
echo "========================================"

echo
echo "[1/5] Build infrastructure"

check_file ".github/workflows/build-iso.yml"
check_file "scripts/build.sh"
check_file "live/auto/config"

echo
echo "[2/5] Package lists"

check_file "live/config/package-lists/aria-base.list.chroot"
check_file "live/config/package-lists/aria-installer.list.chroot"

echo
echo "[3/5] Calamares"

BASE="live/config/includes.chroot"

check_file "$BASE/etc/calamares/settings.conf"
check_file "$BASE/etc/calamares/branding/aria/branding.desc"
check_file "$BASE/etc/calamares/branding/aria/aria-logo.svg"
check_file "$BASE/etc/calamares/modules/unpackfs.conf"
check_file "$BASE/etc/calamares/modules/bootloader.conf"
check_file "$BASE/etc/calamares/modules/packages.conf"

echo
echo "[4/5] System integration"

check_file "$BASE/usr/share/applications/aria-installer.desktop"
check_file "$BASE/usr/share/icons/hicolor/scalable/apps/aria-installer.svg"
check_file "$BASE/etc/default/grub.d/99-aria.cfg"
check_file "$BASE/etc/apt/sources.list"
check_file "$BASE/usr/share/calamares/helpers/calamares-sources-final"

echo
echo "[5/5] Shell syntax"

for script in \
    scripts/build.sh \
    live/auto/config \
    "$BASE/usr/share/calamares/helpers/calamares-sources-final"
do
    if bash -n "$script"; then
        echo "[ OK ] $script"
    else
        echo "[FAIL] $script"
        ERRORS=$((ERRORS + 1))
    fi
done

echo
echo "========================================"

if [[ "$ERRORS" -eq 0 ]]; then
    echo " PREFLIGHT PASSED"
    echo " Static file checks completed."
    exit 0
else
    echo " PREFLIGHT FAILED: $ERRORS errors"
    exit 1
fi
