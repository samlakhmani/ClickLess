# ClickLess requirements

## To run ClickLess

| What | Needed |
|---|---|
| Mac | Apple silicon (M1 or newer). The app is built for Apple silicon only; Intel Macs are not supported. |
| macOS | 14 (Sonoma) or newer. |
| Permission | **Accessibility** access. ClickLess asks on first launch (System Settings › Privacy & Security › Accessibility). Without it, nothing works. You can revoke it at any time. |
| Internet | Not needed to use the app. Once a day ClickLess sends its small usage file and checks for a newer search prompt; if you are offline it tries again later. |
| Disk | About 50 MB. |

## For the smarter search (optional)

ClickLess can also write other ways to say each menu command ("play in random order" for Shuffle), so the search in the panel finds more. This part runs on Apple's on-device language model and has two extra requirements:

| What | Needed |
|---|---|
| macOS | **26 (Tahoe) or newer.** On macOS 14 and 15, including 15.7.x, this part stays off. |
| Apple Intelligence | Must be **turned on** in System Settings › Apple Intelligence & Siri, on a Mac, language and region that Apple Intelligence supports. |

**You install the model through Apple, not through ClickLess.** ClickLess does not download or bundle any language model for this. When you turn on Apple Intelligence, macOS downloads Apple's on-device model itself. ClickLess only uses it once macOS reports it as ready, and everything it writes stays on your Mac.

### How to install Apple's on-device model

1. Update to macOS 26 (System Settings › General › Software Update).
2. Open System Settings › **Apple Intelligence & Siri** and turn on **Apple Intelligence**. If you are asked, set your Mac's language and region to ones Apple Intelligence supports.
3. Wait while macOS downloads the model. It can take a while and needs free disk space and an internet connection. The same screen shows when it is finished. Leave the Mac plugged in and awake if it seems stuck.
4. Quit and reopen ClickLess. Once macOS reports the model as ready, ClickLess writes the extra phrases in the background (the first run over all your apps' menus can take a while).

If Apple Intelligence does not appear in System Settings, your Mac, language or region is not supported yet. ClickLess then keeps working without the extra phrases.

If the model is missing, not ready yet, or Apple Intelligence is off, ClickLess still works: shortcut hints and search by menu names are unchanged. Only the extra phrases are skipped.

## Privacy

What ClickLess keeps and sends is described in section 4 of the [EULA](EULA.txt).
