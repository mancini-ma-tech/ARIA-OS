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
