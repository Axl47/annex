# Changelog

What Annex adds to or changes from [T3 Code](https://github.com/pingdotgg/t3code). Upstream changes are not listed here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Annex releases reuse upstream's version numbers with a later nightly build number, so a release includes every upstream change up to the version it is based on.

## [Unreleased]

### Added

- The app is called Annex, with an "A" wordmark in the sidebar on desktop, web, and phone.
- A new app icon, an "A" with a blue crossbar, on macOS, Windows, the web client, and Android.
- The desktop app updates itself from Annex's releases.
- macOS keeps granted permissions, such as screen recording, across Annex updates.
- `t3 update` and remote server updates install Annex's server builds.
- The Android app installs alongside the official T3 Code app and updates from Annex's signed APKs.
- On Windows, Annex installs in its own folder, next to T3 Code.
- A Linux x64 desktop app: an AppImage with the Annex name and icon that updates itself from Annex's releases, and an install script that adds it to the app launcher.
- Each Annex release's notes, on GitHub and in the desktop app's update prompt, list the highlights of every T3 Code release it brings in since the previous Annex release.
- With [Ward](https://github.com/Axl47/ward) installed and `T3CODE_WARD_COMMAND` set on the server, each worktree's agent commands (Claude and Codex) and terminals run in that worktree's own network namespace, so parallel threads can use the same ports, databases and Docker setups without colliding. The preview list shows each ward's servers under their thread at the host port Ward maps them to. Linux only.

### Changed

- The Android app no longer downloads over-the-air updates meant for the official app.
- Thread links from app.t3.codes open in the official T3 Code app, not in Annex on Android.
