#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
export GNUPGHOME="$tmp/keys"
mkdir -m700 "$GNUPGHOME"
trap 'gpgconf --kill gpg-agent || true; rm -rf "$tmp"' EXIT
export ARIA_APT_PASSPHRASE=test-only
gpg --batch --pinentry-mode loopback --passphrase-fd 0 --quick-gen-key \
  'ARIA Channels Test' rsa2048 sign 1d <<< "$ARIA_APT_PASSPHRASE"
key=$(gpg --with-colons --list-keys | awk -F: '$1=="fpr" && !seen++ {print $10}')
dpkg-deb --root-owner-group -b packages/aria-core "$tmp/core.deb"
build() {
  bash scripts/build-apt.sh "$tmp/core.deb" "$tmp/archive" "$key" "$@"
}
build
! grep -q '^Codename:' "$tmp/archive/Release" || exit 1
for channel in stable beta nightly; do
  build "$channel"
  dir="$tmp/archive/$channel"
  gpg --batch --decrypt "$dir/InRelease" > "$tmp/verified"
  cmp "$tmp/verified" "$dir/Release"
  grep -Fxq "Codename: aria-$channel" "$tmp/verified"
  grep -Fxq "Label: ARIA OS $channel" "$tmp/verified"
  grep -Fxq 'Package: aria-core' "$dir/Packages"
done
for bad in '' '../escape' preview stable; do
  if build "$bad"; then echo "Unexpected success: $bad" >&2; exit 1; fi
done
test ! -e "$tmp/escape"
