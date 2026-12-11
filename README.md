# ClickLess

A small Mac menu-bar app that shows the keyboard shortcut for the menu item you just clicked.

This repository holds the downloads only. It does not contain the source code.

## Requirements

A Mac with Apple silicon (M1 or newer) and macOS 14 or newer, plus Accessibility permission. The smarter search (extra phrases for each menu command) also needs macOS 26 and Apple Intelligence turned on: you install Apple's on-device model through macOS, not through ClickLess. Without it everything else still works. Full list: [REQUIREMENTS.md](REQUIREMENTS.md).

## Install

```bash
curl -fsSL --http1.1 --retry 3 https://raw.githubusercontent.com/samlakhmani/ClickLess/main/install.sh | bash
```

The script downloads the latest release, checks its SHA-256 checksum, and puts `ClickLess.app` in `/Applications`.
Read the script first if you like: [install.sh](install.sh).

By installing or using ClickLess you agree to the [EULA](EULA.txt). The app shows it on first launch and will not run until you accept.

## What ClickLess sends

Once a day ClickLess sends anonymous usage numbers (counts and error codes, including how the shortcut search panel is used, never what you clicked, saw or typed) and checks for a newer prompt.
Details are in section 4 of the EULA.

## Manual install

Download `ClickLess.zip` from [Releases](../../releases), check it against `SHA256SUMS` (`shasum -a 256 ClickLess.zip`), unzip, and drag `ClickLess.app` to Applications.
