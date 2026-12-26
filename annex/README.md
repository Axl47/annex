# Annex

Annex is a personal Linux x64 server fork of [T3 Code](https://github.com/pingdotgg/t3code). It adds [device reservations and Ward integration](./annex/CHANGELOG.md) for parallel agent threads. Use the official T3 Code apps to connect.

## Install on Linux x64

Finish active turns before switching servers. If the desktop app hosts this machine, turn off **Settings → Environments → Local environment** first. The app and service share `~/.t3`.

```sh
curl -fsSL https://raw.githubusercontent.com/Axl47/annex/main/scripts/install.sh | sh
t3 up
```

Run `t3 status` to check the service version. Sign in to [T3 Connect](./docs/user/remote-access.md) on your other devices, or use `t3 pair` and paste the link in **Settings → Environments → Add environment** on a trusted network.

On other machines, keep the official local server. Device reservations apply only to threads on Annex.

For Ward, set `T3CODE_WARD_COMMAND` to the absolute path of the Ward executable in `~/.t3/service.env`, then run `t3 service restart`.

## Update

Run `t3 update` on the Linux host. The official app may offer a T3 Code version that Annex hasn't published. [Annex releases](https://github.com/Axl47/annex/releases) follow upstream nightly.

If you're switching from an Annex desktop or Android app, install the [official client](https://t3.codes/download) separately and reconnect your servers. Quit Annex before opening T3 Code on the same desktop.

## License

[MIT](./LICENSE), like upstream.
