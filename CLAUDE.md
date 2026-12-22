# freepass-wifi

Hub of the freepass-wifi organization and its Homebrew tap. Each OS has its own repository: `freepass-wifi-macos` (Swift), `freepass-wifi-linux` (Go), `freepass-wifi-windows` (Rust). This repository holds what they share: the user-facing entry point, the terms, the rules every OS version follows, and the formula.

## Layout

- `README.md`: user docs in Korean: what it does, the OS repositories, install, the terms each request agrees to. Its banner, like every image of the project, lives in `freepass-wifi/brand`.
- `CONTRIBUTING.md`: where to report, the two sections below, and "한 줄 설치에 연결하기", the contract the one-line installer relies on, in Korean. Change each together with its counterpart here or in `install.sh`.
- `Formula/freepass-wifi.rb`: builds the macOS version from `freepass-wifi-macos` and defines the launchd service. The repo is the tap; its name has no `homebrew-` prefix, so `brew tap` needs the repo URL. `freepass-wifi-macos`'s release workflow rewrites `url`, `sha256` and the `bottle do` block and pushes them to main through the organization's GitHub App; edit the other lines by hand. Pull main after a macOS release.
- `install.sh`: the one-line installer for macOS (Homebrew) and Linux (the latest `freepass-wifi-linux` release, checksum-verified, then that archive's own `install.sh`). POSIX `sh`, run as `curl ... | sh`. It finishes with `on`, unless `status` said off before an update; then it leaves it off. What it expects of each OS release is CONTRIBUTING's "한 줄 설치에 연결하기". Windows (`install.ps1`) waits for a published `freepass-wifi-windows` release in that format.
- `.github/workflows/check.yml`: CI checks (`ruby -c Formula/freepass-wifi.rb`, `dash -n install.sh`, `shellcheck -s sh install.sh`, and stub-`PATH` smoke tests for `install.sh`).

## Check before each commit

```
ruby -c Formula/freepass-wifi.rb
dash -n install.sh
```

Do not run `install.sh` here for real: it runs `freepass-wifi on`, which restarts the installed service. Probe it with stub `brew`/`freepass-wifi` on PATH, and the Linux path in a container.

## Rules every OS version follows

- Commands are `on`, `off` and `status`.
- Bind every connection to the Wi-Fi interface. On failure, open the portal in the browser.
- Data is only POSTed under `first.wifi.olleh.com/starbucks/`.
- No general-purpose URL or HTTP features.
- Logged URLs mask `ID`, `ip`, `mac` and `ap_mac`.

## Releases every OS version follows

- Tag `vX.Y.Z`, published rather than draft. What is not for users yet goes out as a prerelease.
- Each asset has a `.sha256` file whose first field is the lowercase hex SHA-256 (`sha256sum` output as is).
