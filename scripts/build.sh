
#!/bin/bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$ROOT/live"

echo "[ARIA] Configuring Genesis..."

sudo lb config

echo "[ARIA] Building ISO..."

sudo lb build

mkdir -p "$ROOT/dist"

sudo mv live-image-amd64.hybrid.iso \
    "$ROOT/dist/ARIA-OS-Genesis-amd64.iso"

echo "[ARIA] Build completed."
