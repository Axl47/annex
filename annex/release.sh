#!/usr/bin/env bash
# Publishes an Annex release for origin/main. Run by the nightly task after a successful sync.
set -euo pipefail
cd "$(dirname "$0")/.."

REPO=Axl47/annex
git fetch -q origin main
sha=$(git rev-parse origin/main)

if [ "$(git rev-parse HEAD)" != "$sha" ] || ! git diff --quiet HEAD -- apps/server/package.json; then
  echo "Run from the synced origin/main to calculate the release version." >&2
  exit 1
fi

version=$(./annex/build.sh version)
git fetch -q upstream main
upstream=$(git log -1 --format='%h %s' "$(git merge-base "$sha" upstream/main)")
notes=$(mktemp)
trap 'rm -f "$notes"' EXIT
echo "Linux x64 server based on T3 Code \`$upstream\`." > "$notes"
previous=$(gh release list --repo "$REPO" --exclude-drafts -L 1 --json tagName -q '.[0].tagName')
if [ -n "$previous" ] && git fetch -q origin tag "$previous" &&
  highlights=$(./annex/upstream-highlights.sh "$previous" HEAD); then
  [ -z "$highlights" ] || printf '\n%s\n' "$highlights" >> "$notes"
else
  echo "warning: no upstream highlights since ${previous:-the first release}" >&2
fi
gh release create "v$version" --repo "$REPO" --draft --prerelease --target "$sha" \
  --title "Annex $version" \
  --notes-file "$notes"
gh workflow run annex-release.yml --repo "$REPO" --ref main -f version="$version" -f ref="$sha"
echo "drafted v$version; annex-release builds, tests and publishes the Linux x64 server"
