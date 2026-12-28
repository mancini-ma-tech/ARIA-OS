#!/bin/bash
set -euo pipefail
test -f blank.qcow2
# Read the powered-off disposable image without mounting it on the runner.
export LIBGUESTFS_BACKEND=direct
sudo env LIBGUESTFS_BACKEND=direct guestfish --ro --format=qcow2 -a blank.qcow2 -i cat /etc/passwd > "$RUNNER_TEMP/installed-passwd"
grep -q '^genesis:' "$RUNNER_TEMP/installed-passwd"
if grep -q '^aria:' "$RUNNER_TEMP/installed-passwd"; then
    echo "Temporary Live user still present"
    exit 1
fi
echo 'Genesis account present, Live account absent.' > evidence/installed-accounts.txt

# All files are checked in one read-only guestfish session.
result=$(sudo env LIBGUESTFS_BACKEND=direct guestfish --ro --format=qcow2 -a blank.qcow2 -i <<'GUEST'
is-file /usr/local/bin/aria-center
is-file /usr/share/applications/aria-store.desktop
is-file /usr/share/applications/aria-update.desktop
is-file /etc/systemd/zram-generator.conf.d/60-aria.conf
GUEST
)
test "$result" = "$(printf 'true\ntrue\ntrue\ntrue')"
echo 'ARIA desktop tools and zram configuration present.' >> evidence/installed-accounts.txt

sudo env LIBGUESTFS_BACKEND=direct guestfish --ro --format=qcow2 -a blank.qcow2 -i cat /usr/lib/os-release > "$RUNNER_TEMP/installed-version"
grep -Fx 'PRETTY_NAME="ARIA OS 1.0.1 Stable Genesis"' "$RUNNER_TEMP/installed-version"
grep -Fx 'VERSION_ID="1.0.1"' "$RUNNER_TEMP/installed-version"
