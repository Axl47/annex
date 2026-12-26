# Changelog

What Annex adds to or changes from [T3 Code](https://github.com/pingdotgg/t3code). Upstream changes are not listed here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Annex releases reuse upstream's version numbers with a later nightly build number, so a release includes every upstream change up to the version it is based on.

## [Unreleased]

### Fixed

- Official T3 Code clients can show why another thread or ward has a device reserved and which alternatives are free.
- Remote updates check the Annex release even when the requested version is already cached. If the app suggests an upstream-only version, run `t3 update` on the host.

### Changed

- Releases now contain just the Linux x64 server and checksums. Use the official T3 Code desktop and mobile apps. Existing Annex apps won't switch automatically.
- The installer now defaults to the nightly channel, where Annex publishes its builds.

### Added

- `t3 update` installs Annex server releases.
- With Ward installed and `T3CODE_WARD_COMMAND` set on the server, each worktree's agent commands (Claude, and Codex in full access) and terminals run in that worktree's own network namespace, so parallel threads can use the same ports, databases and Docker setups without colliding. The preview list shows each ward's servers under their thread at the host port Ward maps them to. Linux only.
- A simulator, emulator or phone is open in one thread at a time. Opening one that another thread has open is refused, from an agent's `device_open` and from the Device panel, with that thread's title and the devices that are free. A thread keeps its devices while it works and for 30 minutes after, and gives them up at once when it is settled, archived or deleted. A thread and its subagents share their devices.
- `device_list` shows agents which devices other threads hold, and `device_open` with no device named picks a free emulator or simulator, not a held one or a phone.
- With a Ward version that gives each ward its own Android emulator, a thread in a ward uses that emulator: an agent's `device_open` with no device named boots and opens it, and it appears in the Device panel and `device_list` named after its ward. Threads outside the ward's worktree can't open it, and Ward doesn't stop it as idle while a thread is still using it. Without Ward, or with an older one, nothing changes.
- With Ward on, a thread's commands get `ANDROID_SERIAL` set to the Android device it has open, so `adb` and Gradle on the host act on that device instead of every connected one. A value you set yourself is kept.
