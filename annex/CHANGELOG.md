# Changelog

What Annex adds to or changes from [T3 Code](https://github.com/pingdotgg/t3code). Upstream changes are not listed here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Annex releases reuse upstream's version numbers with a later nightly build number, so a release includes every upstream change up to the version it is based on.

## [Unreleased]

### Fixed

- Official T3 Code clients can show why another thread or ward has a device reserved and which alternatives are free.
- Remote updates check the Annex release even when the requested version is already cached. If the app suggests an upstream-only version, run `t3 update` on the host.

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
- With Ward installed and `T3CODE_WARD_COMMAND` set on the server, each worktree's agent commands (Claude, and Codex in full access) and terminals run in that worktree's own network namespace, so parallel threads can use the same ports, databases and Docker setups without colliding. The preview list shows each ward's servers under their thread at the host port Ward maps them to. Linux only.
- A simulator, emulator or phone is open in one thread at a time. Opening one that another thread has open is refused, from an agent's `device_open` and from the Device panel, with that thread's title and the devices that are free. A thread keeps its devices while it works and for 30 minutes after, and gives them up at once when it is settled, archived or deleted. A thread and its subagents share their devices.
- `device_list` shows agents which devices other threads hold, and `device_open` with no device named picks a free emulator or simulator, not a held one or a phone.
- With a Ward version that gives each ward its own Android emulator, a thread in a ward uses that emulator: an agent's `device_open` with no device named boots and opens it, and it appears in the Device panel and `device_list` named after its ward. Threads outside the ward's worktree can't open it, and Ward doesn't stop it as idle while a thread is still using it. Without Ward, or with an older one, nothing changes.
- With Ward on, a thread's commands get `ANDROID_SERIAL` set to the Android device it has open, so `adb` and Gradle on the host act on that device instead of every connected one. A value you set yourself is kept.

### Changed

- The Android app no longer downloads over-the-air updates meant for the official app.
- Thread links from app.t3.codes open in the official T3 Code app, not in Annex on Android.
