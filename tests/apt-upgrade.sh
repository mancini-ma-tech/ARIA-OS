#!/usr/bin/env bash
# Exercise signed APT upgrades without changing the host's sources or packages.
set -euo pipefail
export LC_ALL=C
work=$(mktemp -d)
export GNUPGHOME="$work/gnupg"
trap 'gpgconf --kill gpg-agent || true; rm -rf "$work"' EXIT
mkdir -m 700 "$GNUPGHOME"
cp -R packages/aria-core "$work/pkg"
cd "$work"
mkdir repo lists cache
chmod 755 pkg/usr/bin/aria-core
dpkg-deb --root-owner-group -b pkg old.deb
dpkg-deb -f old.deb > status
echo 'Status: install ok installed' >> status
echo >> status
# Synthetic packaging revision for the upgrade test only.
sed -i 's/^Version: 0.2.1-1$/Version: 0.2.1-2/' pkg/DEBIAN/control
dpkg-deb --root-owner-group -b pkg repo/aria-core.deb
gpg --batch --passphrase '' --quick-generate-key 'ARIA CI <ci@example.invalid>' ed25519 sign 1d
gpg --export > key.gpg
(
  cd repo
  dpkg-scanpackages . /dev/null > Packages
  {
    echo 'Origin: ARIA CI'
    echo "Date: $(date -Ru)"
    echo 'SHA256:'
    echo " $(sha256sum Packages | cut -d' ' -f1) $(stat -c%s Packages) Packages"
  } > Release
  gpg --batch --clearsign -o InRelease Release
)
echo "deb [signed-by=$work/key.gpg] file:$work/repo ./" > test.list
cat > apt.conf <<EOF
Dir::Etc::parts "-";
Dir::Etc::main "-";
Dir::Etc::sourcelist "$work/test.list";
Dir::Etc::sourceparts "-";
Dir::State::lists "$work/lists";
Dir::State::status "$work/status";
Dir::Cache "$work/cache";
Debug::NoLocking "true";
EOF
export APT_CONFIG="$work/apt.conf"
/usr/bin/apt-get --error-on=any update
/usr/bin/apt-get download aria-core
deb=aria-core_0.2.1-2_all.deb
cmp "$deb" repo/aria-core.deb
dpkg-deb -x "$deb" extracted
extracted/usr/bin/aria-core | grep -Fx 'Core: 0.2.1'
sed -i 's/Origin: ARIA CI/Origin: Invalid/' repo/InRelease
rm -rf lists
mkdir lists
if /usr/bin/apt-get --error-on=any update > rejection.log 2>&1; then
  echo 'Tampered metadata accepted' >&2
  exit 1
fi
grep -Ei 'signature|BADSIG|verification failed' rejection.log
