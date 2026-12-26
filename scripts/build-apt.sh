#!/usr/bin/env bash
# Build a flat, signed APT archive in a new directory.
set -euo pipefail
pass=${ARIA_APT_PASSPHRASE:?Missing signing passphrase}
unset ARIA_APT_PASSPHRASE
export LC_ALL=C
deb=$1
dest=$2
key=$3
channel=${4-}
if (( $# != 3 )); then
  [[ $# == 4 && $channel =~ ^(stable|beta|nightly)$ ]] || exit 2
  dest="$dest/$channel"
fi
[[ $key =~ ^[0-9A-F]{40}$ ]]
[[ $(dpkg-deb -f "$deb" Package) == aria-core ]]
[[ $(dpkg-deb -f "$deb" Architecture) == all ]]
mkdir "$dest"
install -m644 "$deb" "$dest/aria-core_$(dpkg-deb -f "$deb" Version)_all.deb"
cd "$dest"
dpkg-scanpackages . /dev/null > Packages
grep -qx 'Package: aria-core' Packages
gzip -n -9c Packages > Packages.gz
{
  echo 'Origin: ARIA OS'
  if [[ -n $channel ]]; then
    echo "Label: ARIA OS $channel"
    echo "Codename: aria-$channel"
  fi
  echo "Date: $(date -Ru)"
  echo 'SHA256:'
  for file in Packages Packages.gz; do
    echo " $(sha256sum "$file" | cut -d' ' -f1) $(stat -c%s "$file") $file"
  done
} > Release
gpg --batch --export "$key" > aria-archive-keyring.gpg
sign() {
  printf '%s\n' "$pass" | gpg --batch --pinentry-mode loopback --passphrase-fd 0 -u "$key" "$@"
}
sign --clearsign -o InRelease Release
sign --armor --detach-sign -o Release.gpg Release
gpg --batch --no-default-keyring --keyring "$PWD/aria-archive-keyring.gpg" --verify InRelease
gpg --batch --no-default-keyring --keyring "$PWD/aria-archive-keyring.gpg" --verify Release.gpg Release
