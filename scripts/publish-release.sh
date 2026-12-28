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

pre=true
latest=false
label="0.2.0 Beta"
if [ "$mode" = stable ]; then
    test "${GITHUB_REF:?}" = refs/heads/genesis/stable-1.0.1
    tag=v1.0.1
    target=${GITHUB_SHA:?}
    label="1.0.1 Stable"
    title="ARIA OS $label · Genesis Underground"
    pre=false
    latest=true
elif [ "$mode" = beta ]; then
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
    # Retries can find drafts even if GitHub assigned an untagged-* placeholder.
    gh api "repos/$repo/releases" --paginate | jq -r --arg tag "$tag" \
        --arg title "${title:-}" --arg source "Source: $target" \
        --arg validation "Validation: https://github.com/$repo/actions/runs/${GITHUB_RUN_ID:-}" '
        .[] | select(.tag_name == $tag or
            (.draft == true and ($title != "") and .name == $title and
             ((.tag_name // "") | startswith("untagged-")) and
             ((.body // "") | split("\n") | index($source) != null) and
             ((.body // "") | split("\n") | index($validation) != null))) | .id'
}

if [ "$mode" != alpha ]; then
    # Ensure the tag points to the exact tested commit; never move it.
    if ! gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha > "$tmp/tag" 2>/dev/null; then
        gh api --method POST "repos/$repo/git/refs" \
            -f ref="refs/tags/$tag" -f sha="$target" >/dev/null
    fi
fi
actual=$(gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha)
if [ "$actual" != "$target" ]; then
    echo "Release tag $tag points to $actual, expected $target; refusing publication." >&2
    exit 1
fi

release_id=$(find_release_id)
if [ "$mode" != alpha ] && [ -z "$release_id" ]; then
        cat > "$tmp/notes.md" <<EOF
# Genesis Underground · $label

Debian 13, KDE Plasma Wayland, Chromium, ARIA Center, Store and Update.
Includes a hardware report tool, zram and the ARIA Underground Plymouth boot logo on Live and installed systems.

The exact ISO below passed the workflow's checksum, UEFI Live desktop,
Calamares installation to a disposable virtual disk, installed login and account tests.
Tested platform: amd64 UEFI virtual machine. ARIA Channels is experimental.
The Stable ISO does not activate a remote ARIA Stable APT repository.
Prova la modalità Live prima di installare e salva i tuoi dati su un supporto esterno.
Physical hardware compatibility and Secure Boot still require manual testing.

Verify the downloaded ISO beside SHA256SUMS with \`sha256sum -c SHA256SUMS\`.

Source: $target
Validation: https://github.com/$repo/actions/runs/${GITHUB_RUN_ID:?}
EOF
    # Use the ID from the creation response, never rediscover a fresh draft by tag.
    gh api --method POST "repos/$repo/releases" \
        -f tag_name="$tag" -f target_commitish="$target" -f name="$title" \
        -f body="$(cat "$tmp/notes.md")" -F draft=true -F prerelease="$pre" \
        -f make_latest="$latest" > "$tmp/created.json"
    release_id=$(jq -er '.id | select(type == "number")' "$tmp/created.json")
fi
if ! [[ "$release_id" =~ ^[0-9]+$ ]]; then
    echo "Expected exactly one release ID for $tag; refusing publication." >&2
    exit 1
fi
echo "Using release ID $release_id"
asset_api="repos/$repo/releases/$release_id"
gh api "$asset_api" > "$tmp/release.json"
if [ "$mode" != alpha ]; then
    # Verify both the real tag and the selected draft identity before uploading.
    test "$(gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha)" = "$target"
    jq -e --arg tag "$tag" --arg title "$title" --arg source "Source: $target" \
        --arg validation "Validation: https://github.com/$repo/actions/runs/${GITHUB_RUN_ID:?}" \
        --argjson pre "$pre" '.prerelease == $pre and (.tag_name == $tag or (.draft == true and .name == $title and
          ((.tag_name // "") | startswith("untagged-")) and
          ((.body // "") | split("\n") | index($source) != null) and
          ((.body // "") | split("\n") | index($validation) != null)))' "$tmp/release.json" >/dev/null
else
    jq -e --arg tag "$tag" '.tag_name == $tag and .draft == false and .prerelease == true' "$tmp/release.json" >/dev/null
fi

for file in "$iso" SHA256SUMS; do
    digest="sha256:$(sha256sum "$file" | cut -d' ' -f1)"
    size=$(stat -c %s "$file")
    gh api "$asset_api" > "$tmp/release.json"
    count=$(jq --arg name "$file" '[.assets[] | select(.name == $name)] | length' "$tmp/release.json")
    if [ "$count" = 0 ]; then
        # The upload URL explicitly identifies the release by its numeric ID.
        upload_url=$(jq -er '.upload_url | split("{")[0]' "$tmp/release.json")
        expected_url="https://uploads.github.com/repos/$repo/releases/$release_id/assets"
        test "$upload_url" = "$expected_url"
        curl --fail-with-body --silent --show-error --request POST \
            -H "Authorization: Bearer ${GH_TOKEN:?}" -H "Content-Type: application/octet-stream" \
            -H "Accept: application/vnd.github+json" --data-binary @"$file" \
            "$upload_url?name=$file" > "$tmp/upload.json"
    fi
    # A pre-existing or newly uploaded asset must match, before publishing.
    gh api "$asset_api" | jq -e --arg name "$file" --arg digest "$digest" --argjson size "$size" \
        '.assets | any(.name == $name and .state == "uploaded" and .size == $size and .digest == $digest)' >/dev/null
done

if [ "$mode" != alpha ]; then
    # Assign the final tag and publish the exact numeric release; skip on retry.
    test "$(gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha)" = "$target"
    gh api "$asset_api" > "$tmp/release.json"
    if jq -e '.draft == true' "$tmp/release.json" >/dev/null; then
        gh api --method PATCH "$asset_api" -f tag_name="$tag" -f target_commitish="$target" \
            -F draft=false -F prerelease="$pre" -f make_latest="$latest" >/dev/null
    fi
fi
test "$(gh api "repos/$repo/git/ref/tags/$tag" --jq .object.sha)" = "$target"
gh api "$asset_api" | jq -e --arg tag "$tag" --argjson pre "$pre" '.draft == false and .prerelease == $pre and .tag_name == $tag' >/dev/null
echo "Published verified assets: https://github.com/$repo/releases/tag/$tag"
