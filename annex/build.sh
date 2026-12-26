#!/usr/bin/env bash
# CI builds the Linux x64 server in a fresh checkout because packaging rewrites versions.
set -euo pipefail
cd "$(dirname "$0")/.."

# Versions follow upstream's nightly shape, <next patch>-nightly.<UTC date>.<n>, so Annex stays on
# the Nightly track. n = 1000000 + seconds since UTC midnight: monotonic within a day and above
# upstream's same-day run numbers.
next_version() {
  local base major minor patch
  base=$(node -p 'require("./apps/server/package.json").version')
  IFS=. read -r major minor patch <<<"${base%%-*}"
  echo "$major.$minor.$((patch + 1))-nightly.$(date -u +%Y%m%d).$((1000000 + $(date -u +%s) % 86400))"
}

cmd=${1:?usage: annex/build.sh version|cli [version]}
if [ "$cmd" = version ]; then next_version; exit 0; fi
if [ "$cmd" != cli ] || [ "$(uname -sm)" != "Linux x86_64" ]; then
  echo "usage: annex/build.sh cli <version> on Linux x64" >&2
  exit 64
fi
version=${2:?missing version}

set -a
# shellcheck disable=SC1091
source annex/release.env
set +a

node scripts/update-release-package-versions.ts "$version"

cargo build --locked --release --manifest-path native/resource-monitor/Cargo.toml
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
monitor="$tmp/linux-x64"
mkdir -p "$monitor"
cp native/resource-monitor/target/release/t3-resource-monitor "$monitor/"
vp run --filter t3 build
node scripts/apply-web-brand-assets.ts nightly apps/server/dist/client
node apps/server/scripts/cli.ts build-exe
node scripts/build-cli-archive.ts --platform linux --arch x64 --version "$version" \
  --resource-monitor-dir "$tmp" --output-dir release-cli
