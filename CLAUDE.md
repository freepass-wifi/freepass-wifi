# freepass-wifi

Hub of the freepass-wifi organization and its Homebrew tap. Each OS has its own repository: `freepass-wifi-macos` (Swift), `freepass-wifi-linux` (Go), `freepass-wifi-windows` (Rust). This repository holds what they share: the user-facing entry point, the terms, the rules every OS version follows, and the formula.

## Layout

- `README.md`: user docs in Korean: what it does, the OS repositories, install, the terms each request agrees to.
- `CONTRIBUTING.md`: where to contribute and the two sections below, in Korean. Change both together.
- `Formula/freepass-wifi.rb`: builds the macOS version from `freepass-wifi-macos` and defines the launchd service. The repo is the tap; its name has no `homebrew-` prefix, so `brew tap` needs the repo URL. `freepass-wifi-macos`'s release workflow rewrites `url`, `sha256` and the `bottle do` block and pushes them to main through the organization's GitHub App; edit the other lines by hand. Pull main after a macOS release.
- `install.sh`: the one-line installer for macOS (Homebrew) and Linux (the latest `freepass-wifi-linux` release, checksum-verified, then that archive's own `install.sh`). POSIX `sh`, run as `curl ... | sh`. It finishes with `on`, unless `status` said off before an update; then it leaves it off. Output follows the rules below.
- `docs/banner.png`: also shown by the org profile (`freepass-wifi/.github`) and the `freepass-wifi-macos` README.

## Check before each commit

```
ruby -c Formula/freepass-wifi.rb
dash -n install.sh
```

Do not run `install.sh` here for real: it runs `freepass-wifi on`, which restarts the installed service. Probe it with stub `brew`/`freepass-wifi` on PATH, and the Linux path in a container.

## Rules every OS version follows

- Commands are `on`, `off` and `status`, and need no administrator rights.
- Each version's install step only installs; `install.sh` here turns it on.
- `on` restarts the service.
- `on`, `off` and `status` print the state as `freepass-wifi is on`, `freepass-wifi is on but not running` or `freepass-wifi is off`. Failures print `error: ...` to stderr. Output is English system messages only.
- Act only on `KT_starbucks` and `KT_starbucks_Secure`.
- Requests match the browser's: header order, cookies, form encoding, HTTP/1.1.
- Bind every connection to the Wi-Fi interface. On failure, open the portal in the browser.
- Data is only POSTed under `first.wifi.olleh.com/starbucks/`.
- No general-purpose URL or HTTP features.
- Logged URLs mask `ID`, `ip`, `mac` and `ap_mac`.
- READMEs hold only what users need, in polite Korean (합니다체).

## Releases every OS version follows

- Tag `vX.Y.Z`, published rather than draft.
- Linux: `freepass-wifi-linux-amd64.tar.gz`, `freepass-wifi-linux-arm64.tar.gz`, with `freepass-wifi` and an executable `install.sh` at the root. That `install.sh` only installs and uses `sudo` itself when it needs it.
- Windows: `freepass-wifi-windows-x64.zip`.
- Each asset has a `.sha256` file in `sha256sum` format.
