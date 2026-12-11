#!/bin/bash
# Installs the latest ClickLess release into /Applications.
set -euo pipefail

BASE="https://github.com/samlakhmani/ClickLess/releases/latest/download"
# HTTP/1.1 and retries: some networks and VPNs break HTTP/2 downloads ("curl: (16) Error in the HTTP2 framing layer").
CURL="curl --http1.1 --retry 3 --retry-delay 2"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "ClickLess: by installing you agree to the EULA: https://github.com/samlakhmani/ClickLess/blob/main/EULA.txt"

echo "Downloading ClickLess (about 43 MB)..."
$CURL -fL --progress-bar "$BASE/ClickLess.zip" -o "$TMP/ClickLess.zip"
$CURL -fsSL "$BASE/SHA256SUMS" -o "$TMP/SHA256SUMS"

expected="$(awk '$2 == "ClickLess.zip" {print $1}' "$TMP/SHA256SUMS")"
actual="$(shasum -a 256 "$TMP/ClickLess.zip" | awk '{print $1}')"
if [ -z "$expected" ] || [ "$expected" != "$actual" ]; then
  echo "Checksum does not match. Nothing was installed." >&2
  exit 1
fi

echo "Installing..."
# ditto, not unzip: unzip leaves "._" files that break the app's signature.
ditto -x -k "$TMP/ClickLess.zip" "$TMP/out"
[ -d "$TMP/out/ClickLess.app" ] || { echo "ClickLess.app not found in the download." >&2; exit 1; }

# Quit a running copy. Done by process name, because asking AppleScript for an
# app that is not installed can pop up a "Where is ClickLess?" dialog and hang.
if pgrep -x ClickLess >/dev/null 2>&1; then
  pkill -x ClickLess || true
  sleep 1
fi
rm -rf /Applications/ClickLess.app
ditto "$TMP/out/ClickLess.app" /Applications/ClickLess.app

echo "Installed. Open it with: open /Applications/ClickLess.app"
