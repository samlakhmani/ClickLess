#!/bin/bash
# Installs the latest ClickLess release into /Applications.
set -euo pipefail

BASE="https://github.com/samlakhmani/ClickLess-releases/releases/latest/download"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "ClickLess: by installing you agree to the EULA: https://github.com/samlakhmani/ClickLess-releases/blob/main/EULA.txt"

curl -fsSL "$BASE/ClickLess.zip" -o "$TMP/ClickLess.zip"
curl -fsSL "$BASE/SHA256SUMS" -o "$TMP/SHA256SUMS"

expected="$(awk '$2 == "ClickLess.zip" {print $1}' "$TMP/SHA256SUMS")"
actual="$(shasum -a 256 "$TMP/ClickLess.zip" | awk '{print $1}')"
if [ -z "$expected" ] || [ "$expected" != "$actual" ]; then
  echo "Checksum does not match. Nothing was installed." >&2
  exit 1
fi

unzip -q "$TMP/ClickLess.zip" -d "$TMP/out"
[ -d "$TMP/out/ClickLess.app" ] || { echo "ClickLess.app not found in the download." >&2; exit 1; }

osascript -e 'tell application "ClickLess" to quit' >/dev/null 2>&1 || true
rm -rf /Applications/ClickLess.app
ditto "$TMP/out/ClickLess.app" /Applications/ClickLess.app

echo "Installed. Open it with: open /Applications/ClickLess.app"
