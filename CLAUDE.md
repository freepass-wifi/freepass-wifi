# freepass-wifi

Hub of the freepass-wifi organization and its Homebrew tap. Each OS has its own repository: `freepass-wifi-macos` (Swift), `freepass-wifi-linux` (Go), `freepass-wifi-windows` (Rust). This repository holds what they share: the user-facing entry point, the terms, the rules every OS version follows, and the formula.

## Layout

- `README.md`: user docs in Korean: what it does, the OS repositories, install, the terms each request agrees to.
- `CONTRIBUTING.md`: where to contribute, the rules below and the release conventions, in Korean. Change both together.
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

- Commands are `on`, `off` and `status`. The one-line installer (`install.sh` here) runs `on` after a first install and keeps it off on an update when it was off. Each version's own install step (the Homebrew formula, the Linux archive's `install.sh`) only installs.
- `on`, `off` and `status` need no administrator rights; only installing may.
- `on` (re)starts the service, so a freshly installed binary takes effect.
- `status` prints a line starting with `freepass-wifi is on`, `freepass-wifi is on but not running` or `freepass-wifi is off`. `install.sh` relies on it.
- Output is English system messages only: state, result, error. `on`, `off` and `status` print the resulting state; failures print `error: ...` to stderr. Explanations and terms go in the README.
- Act only on `KT_starbucks` and `KT_starbucks_Secure`. Send nothing on other networks.
- Requests match the browser's: header order, cookies, form encoding, HTTP/1.1.
- Bind every connection to the Wi-Fi interface with the OS's mechanism. On failure, open the portal in the browser.
- Data is only POSTed under `first.wifi.olleh.com/starbucks/`.
- Handle only what the documented portal flow needs. No general-purpose URL or HTTP features.
- Logged URLs mask `ID`, `ip`, `mac` and `ap_mac`.
- READMEs hold only what users need, in polite Korean (합니다체).
- Releases: tag `vX.Y.Z`, notes from the `## X.Y.Z` section of `CHANGELOG.md` (`## Unreleased` on top), published rather than draft. Linux and Windows attach `freepass-wifi-<os>-<arch>` assets with no version in the name (`freepass-wifi-linux-amd64.tar.gz`, `freepass-wifi-windows-x64.zip`) plus a `.sha256` file for each in `sha256sum` format. Linux ships `amd64` and `arm64`; each archive holds `freepass-wifi` and an executable `install.sh` at its root, which installs from that directory, never turns it on, and uses `sudo` itself when it needs it.
