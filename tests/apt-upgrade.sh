#!/usr/bin/env bash
# Exercise signed APT upgrades without changing the host's sources or packages.
set -euo pipefail
export LC_ALL=C
verifier="$PWD/scripts/verify-apt.sh"
builder="$PWD/scripts/build-apt.sh"
work=$(mktemp -d)
export GNUPGHOME="$work/gnupg"
trap 'gpgconf --kill gpg-agent || true; rm -rf "$work"' EXIT
mkdir -m 700 "$GNUPGHOME"
cp -R packages/aria-core "$work/pkg"
cd "$work"
mkdir lists cache
chmod 755 pkg/usr/bin/aria-core
cp /var/lib/dpkg/status status
# Synthetic packaging revision for the upgrade test only.
version=$(dpkg-query -W -f='${Version}' aria-core)
test "$version" = "$(awk '/^Version: / {print $2}' pkg/DEBIAN/control)"
candidate="${version}+ci1"
dpkg --compare-versions "$candidate" gt "$version"
sed -i "s/^Version: .*/Version: $candidate/" pkg/DEBIAN/control
dpkg-deb --root-owner-group -b pkg candidate.deb
export ARIA_APT_PASSPHRASE="temporary-test-$RANDOM-$RANDOM"
gpg_ci() {
  gpg --batch --pinentry-mode loopback --passphrase-fd 3 "$@" 3<<<"$ARIA_APT_PASSPHRASE"
}
gpg_ci --quick-generate-key 'ARIA CI <ci@example.invalid>' ed25519 cert 1d
key=$(gpg --with-colons --list-keys | awk -F: '$1=="fpr" {print $10; exit}')
gpg_ci --quick-add-key "$key" ed25519 sign 1d
gpg_ci --armor --export-secret-subkeys "$key" > test-subkey.asc
gpgconf --kill gpg-agent
export GNUPGHOME="$work/isolated"
mkdir -m 700 "$GNUPGHOME"
gpg_ci --import < test-subkey.asc
gpgconf --kill gpg-agent
if ARIA_APT_PASSPHRASE=wrong bash "$builder" candidate.deb rejected "$key"; then
  echo "Unexpected signing success with wrong password" >&2
  exit 1
fi
gpgconf --kill gpg-agent
bash "$builder" candidate.deb repo "$key"
# Exercise the published archive verifier with the ephemeral CI signing subkey.
subkey=$(gpg --with-colons --list-keys "$key" | awk -F: '$1=="fpr" && ++n==2 {print $10}')
[[ $subkey =~ ^[0-9A-F]{40}$ ]]
export ARIA_TEST_REPO="$work/repo"
sed -e "s/^signer=.*/signer=$subkey/" \
    -e '/^fetch() {/,/^}/c fetch() { cp "$ARIA_TEST_REPO/$1" .; }' \
    "$verifier" > verify-local.sh
bash verify-local.sh
sed 's/^signer=.*/signer=0000000000000000000000000000000000000000/' verify-local.sh > wrong-key.sh
if bash wrong-key.sh; then
  echo 'Unexpected signer accepted' >&2
  exit 1
fi
cp repo/aria-archive-keyring.gpg key.gpg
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
/usr/bin/apt-get -s install aria-core | grep -F "Inst aria-core [$version] ($candidate "
/usr/bin/apt-get download aria-core
shopt -s nullglob
downloads=(aria-core_*.deb)
test "${#downloads[@]}" -eq 1
deb=${downloads[0]}
test "$(dpkg-deb -f "$deb" Version)" = "$candidate"
cmp "$deb" candidate.deb
dpkg-deb -x "$deb" extracted
extracted/usr/bin/aria-core | grep -Fx "Core: ${version%-*}"
sed -i 's/Origin: ARIA OS/Origin: Invalid/' repo/InRelease
rm -rf lists
mkdir lists
if /usr/bin/apt-get --error-on=any update > rejection.log 2>&1; then
  echo 'Tampered metadata accepted' >&2
  exit 1
fi
grep -Ei 'signature|BADSIG|verification failed' rejection.log
