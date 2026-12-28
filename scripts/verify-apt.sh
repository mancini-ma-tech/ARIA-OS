#!/usr/bin/env bash
# Run with bash scripts/verify-apt.sh. No sudo or changes to host APT.
set -euo pipefail
export LC_ALL=C
url=https://mancini-ma-tech.github.io/ARIA-OS/apt
signer=C1735AAE0B3ECED347B662797941EB0DAC534E88
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
fetch() {
  curl --proto '=https' --fail --silent --show-error --max-time 60 \
    --max-filesize 16777216 -o "$1" "$url/$1"
}
fetch aria-archive-keyring.gpg
fetch InRelease
gpg --no-options --batch --homedir "$work" --no-default-keyring \
  --keyring "$work/aria-archive-keyring.gpg" --status-fd 1 \
  --output Release --verify InRelease > status
grep -Fq "[GNUPG:] VALIDSIG $signer " status
grep -Fxq 'Origin: ARIA OS' Release
fetch Packages.gz
hash=$(awk '/^SHA256:/{ok=1; next} /^[^ ]/{ok=0} ok && $3=="Packages.gz"{print $1}' Release)
[[ $hash =~ ^[a-f0-9]{64}$ ]]
printf '%s  Packages.gz\n' "$hash" | sha256sum -c -
gzip -dc Packages.gz > Packages
[[ $(grep -c '^Package:' Packages) == 1 ]]
grep -Fxq 'Package: aria-core' Packages
version=$(sed -n 's/^Version: //p' Packages)
[[ $version =~ ^[0-9][A-Za-z0-9.+~-]*$ ]]
deb="aria-core_${version}_all.deb"
grep -Fxq "Filename: ./$deb" Packages
hash=$(sed -n 's/^SHA256: //p' Packages)
[[ $hash =~ ^[a-f0-9]{64}$ ]]
fetch "$deb"
printf '%s  %s\n' "$hash" "$deb" | sha256sum -c -
[[ $(dpkg-deb -f "$deb" Package) == aria-core ]]
[[ $(dpkg-deb -f "$deb" Version) == "$version" ]]
[[ $(dpkg-deb -f "$deb" Architecture) == all ]]
echo "Verified aria-core $version (all). No packages installed."
