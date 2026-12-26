#!/usr/bin/env bash
# Nightly sync drops the previous generated commit and runs this on clean upstream files.
set -euo pipefail
cd "$(dirname "$0")/.."

sub() { perl -0pi -e "$1" "${@:2}"; }

# Only the server is distributed. Keep the shared release URL's test fixture in sync.
sub 's/const CLI_RELEASE_REPOSITORY = "pingdotgg\/t3code";/const CLI_RELEASE_REPOSITORY = "Axl47\/annex";/' packages/shared/src/cliRelease.ts
sub 's/"\/repos\/pingdotgg\/t3code\/releases"/"\/repos\/Axl47\/annex\/releases"/' apps/server/src/cli/update.test.ts
sub 's/pingdotgg\/t3code\/releases/Axl47\/annex\/releases/g' apps/mobile/src/features/settings/environment-maintenance.test.ts
sub 's/^repo="pingdotgg\/t3code"/repo="Axl47\/annex"/m' scripts/install.sh
sub 's/pingdotgg\/t3code/Axl47\/annex/g' apps/server/src/cli/update.ts scripts/install.test.ts
sub 's/T3CODE_CHANNEL:-stable/T3CODE_CHANNEL:-nightly/g;
     s/default: stable; preview/default: nightly; preview/g;
     s/T3CODE_CHANNEL=stable \(the default\)/T3CODE_CHANNEL=nightly/g;
     s|https://t3.codes/install.sh|https://raw.githubusercontent.com/Axl47/annex/main/scripts/install.sh|g' scripts/install.sh

# Upstream's workflows target pingdotgg's runners and secrets; the fork runs only its own annex-* ones.
find .github/workflows -type f ! -name 'annex-*' -delete
# Scripts only those workflows ran look unused to knip, which then blocks every commit.
# shellcheck disable=SC2016 # Perl capture group.
sub 's|(\n  "ignoreBinaries": .*\n)(?!  // Annex)|$1  // Annex: run only by upstream workflows the fork deletes.\n  "ignoreFiles": [\n    ".github/scripts/mirror-play-apk.cjs",\n    "apps/web/scripts/verify-built-boot.ts",\n    "scripts/resolve-nightly-release.ts",\n  ],\n|' knip.jsonc

# Docs: the fork's own README, and its Fork section appended to upstream's agent instructions.
cp annex/README.md README.md
sub 's/\n## Fork\n.*//s' AGENTS.md
printf '\n' >> AGENTS.md && cat annex/AGENTS.md >> AGENTS.md

expect() { grep -qF -- "$2" "$1" || { echo "rebrand: '$2' missing from $1; update annex/rebrand.sh" >&2; exit 1; }; }
expect packages/shared/src/cliRelease.ts 'const CLI_RELEASE_REPOSITORY = "Axl47/annex";'
expect apps/mobile/src/features/settings/environment-maintenance.test.ts '"https://github.com/Axl47/annex/releases.atom"'
expect scripts/install.test.ts '"/repos/Axl47/annex/releases"'
expect scripts/install.test.ts '"/Axl47/annex/releases/latest"'
expect scripts/install.sh 'repo="Axl47/annex"'
expect knip.jsonc '"scripts/resolve-nightly-release.ts",'
expect apps/server/src/cli/update.test.ts '"/repos/Axl47/annex/releases"'
expect apps/server/src/cli/update.ts 'access to Axl47/annex.'
# shellcheck disable=SC2016 # Match the literal shell expression.
expect scripts/install.sh 'channel="${T3CODE_CHANNEL:-nightly}"'
expect scripts/install.sh 'default: nightly; preview'
expect scripts/install.sh 'Set T3CODE_CHANNEL=nightly'
expect scripts/install.sh 'https://raw.githubusercontent.com/Axl47/annex/main/scripts/install.sh'
