#!/usr/bin/env bash
# Build a flat, signed APT archive in a new directory.
set -euo pipefail
export LC_ALL=C
deb=$1
dest=$2
key=$3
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
  echo "Date: $(date -Ru)"
  echo 'SHA256:'
  for file in Packages Packages.gz; do
    echo " $(sha256sum "$file" | cut -d' ' -f1) $(stat -c%s "$file") $file"
  done
} > Release
gpg --batch --export "$key" > aria-archive-keyring.gpg
gpg --batch -u "$key" --clearsign -o InRelease Release
gpg --batch -u "$key" --armor --detach-sign -o Release.gpg Release
gpg --batch --no-default-keyring --keyring "$PWD/aria-archive-keyring.gpg" --verify InRelease
gpg --batch --no-default-keyring --keyring "$PWD/aria-archive-keyring.gpg" --verify Release.gpg Release
