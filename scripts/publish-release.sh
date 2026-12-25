#!/bin/bash
# Publish only the already verified ISO from the successful workflow.
set -euo pipefail

mode=${1:-beta}
cd "${2:-dist}"
sha256sum -c SHA256SUMS
iso=ARIA-OS-Genesis-amd64.iso
test -s "$iso"
# GitHub restricts individual release assets to less than 2 GiB.
bytes=$(stat -c %s "$iso")
if (( bytes >= 2147483648 )); then
    echo "ISO exceeds the release asset limit (2 GiB); split distribution is required." >&2
    exit 1
fi

if [ "$mode" = beta ]; then
    tag="v0.2.0-beta.${GITHUB_RUN_NUMBER:?}"
    target=${GITHUB_SHA:?}
    title="ARIA OS 0.2.0 Beta · Genesis Underground (build ${GITHUB_RUN_NUMBER})"
elif [ "$mode" = alpha ]; then
    tag=v0.1.0-alpha
    target=eabf89930165c1599dc53580e9b6962cdf0a08ca
else
    echo "Unknown release mode" >&2
    exit 1
fi

repo=${GITHUB_REPOSITORY:?}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
find_release_id() {
    gh api "repos/$repo/releases" --paginate --jq ".[] | select(.tag_name == \"$tag\") | .id"
}
if [ "$mode" = alpha ]; then
    actual=$(gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha)
    test "$actual" = "$target"
else
    # A tag must exist before creating a draft: otherwise GitHub can assign an
    # untagged-* placeholder and neither lookup nor upload by tag will work.
    # Never move an existing tag; only tag the exact verified source commit.
    if ! gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha > "$tmp/tag" 2>/dev/null; then
        gh api --method POST "repos/$repo/git/refs" \
            -f ref="refs/tags/$tag" -f sha="$target" >/dev/null
    fi
    actual=$(gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha)
    if [ "$actual" != "$target" ]; then
        echo "Release tag $tag points to $actual, expected $target; refusing publication." >&2
        exit 1
    fi
    existing_id=$(find_release_id)
    if [ -z "$existing_id" ]; then
        cat > "$tmp/notes.md" <<EOF
# Genesis Underground · 0.2.0 Beta

Debian 13, KDE Plasma Wayland, Chromium, ARIA Center, Store and Update.
Includes a hardware report tool, zram and a custom boot appearance.

The exact ISO below passed the workflow's checksum, UEFI Live desktop,
Calamares installation to a disposable virtual disk, installed login and account tests.
Physical hardware compatibility and Secure Boot still require manual testing.

Verify the downloaded ISO beside SHA256SUMS with \`sha256sum -c SHA256SUMS\`.

Source: $target
Validation: https://github.com/$repo/actions/runs/${GITHUB_RUN_ID:?}
EOF
        gh release create "$tag" --repo "$repo" --target "$target" --verify-tag \
            --title "$title" --notes-file "$tmp/notes.md" --prerelease --draft --latest=false
    fi
fi
release_id=$(find_release_id)
if ! [[ "$release_id" =~ ^[0-9]+$ ]]; then
    echo "Expected exactly one release ID for $tag; refusing publication." >&2
    exit 1
fi
asset_api="repos/$repo/releases/$release_id"
gh api "$asset_api" > "$tmp/release.json"
if [ "$mode" = beta ]; then
    # Recheck the tag after resolving the release, before uploading any asset.
    test "$(gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha)" = "$target"
fi

for file in "$iso" SHA256SUMS; do
    digest="sha256:$(sha256sum "$file" | cut -d' ' -f1)"
    size=$(stat -c %s "$file")
    gh api "$asset_api" > "$tmp/release.json"
    count=$(jq --arg name "$file" '[.assets[] | select(.name == $name)] | length' "$tmp/release.json")
    if [ "$count" = 0 ]; then
        gh release upload "$tag" "$file" --repo "$repo"
    fi
    # A pre-existing or newly uploaded asset must match, before publishing.
    gh api "$asset_api" | jq -e --arg name "$file" --arg digest "$digest" --argjson size "$size" \
        '.assets | any(.name == $name and .state == "uploaded" and .size == $size and .digest == $digest)' >/dev/null
done

if [ "$mode" = beta ]; then
    gh release edit "$tag" --repo "$repo" --draft=false --prerelease --latest=false
fi
test "$(gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha)" = "$target"
gh api "$asset_api" | jq -e '.draft == false and .prerelease == true' >/dev/null
echo "Published verified assets: https://github.com/$repo/releases/tag/$tag"
