#!/bin/sh
# Installs or updates freepass-wifi for this computer. It never turns it on.
#   curl -fsSL https://raw.githubusercontent.com/freepass-wifi/freepass-wifi/main/install.sh | sh
set -eu

fail() {
  echo "error: $*" >&2
  exit 1
}

install_macos() {
  command -v brew >/dev/null 2>&1 || fail "Homebrew is required: https://brew.sh"
  brew tap freepass-wifi/freepass-wifi https://github.com/freepass-wifi/freepass-wifi
  if brew list --formula freepass-wifi >/dev/null 2>&1; then
    brew upgrade freepass-wifi/freepass-wifi/freepass-wifi
  else
    brew install freepass-wifi/freepass-wifi/freepass-wifi
  fi
}

install_linux() {
  case "$(uname -m)" in
    x86_64 | amd64) arch=amd64 ;;
    aarch64 | arm64) arch=arm64 ;;
    *) fail "unsupported architecture: $(uname -m)" ;;
  esac
  asset="freepass-wifi-linux-$arch.tar.gz"
  url="https://github.com/freepass-wifi/freepass-wifi-linux/releases/latest/download/$asset"
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL -o "$tmp/$asset" "$url" || fail "cannot download $asset"
  curl -fsSL -o "$tmp/$asset.sha256" "$url.sha256" || fail "cannot download $asset.sha256"
  [ "$(cut -d ' ' -f 1 "$tmp/$asset.sha256")" = "$(sha256sum "$tmp/$asset" | cut -d ' ' -f 1)" ] ||
    fail "checksum mismatch for $asset"
  mkdir "$tmp/package"
  tar -xzf "$tmp/$asset" -C "$tmp/package"
  (cd "$tmp/package" && ./install.sh)
}

was_on=false
if command -v freepass-wifi >/dev/null 2>&1; then
  case "$(freepass-wifi status 2>/dev/null || true)" in
    "freepass-wifi is on"*) was_on=true ;;
  esac
fi

case "$(uname -s)" in
  Darwin) install_macos ;;
  Linux) install_linux ;;
  *) fail "unsupported system: $(uname -s)" ;;
esac

if $was_on; then
  freepass-wifi on
else
  freepass-wifi status
  echo "Read the terms at https://github.com/freepass-wifi/freepass-wifi, then run: freepass-wifi on"
fi
