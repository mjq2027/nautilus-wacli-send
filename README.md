# nautilus-wacli-send

Right-click any file or folder in GNOME Files (Nautilus) and choose **Send via WhatsApp**.
It asks which WhatsApp account to send from, then which chat, and sends it with
[wacli](https://github.com/openclaw/wacli). No browser and no phone needed.

- **Several accounts:** every account in your wacli config is offered. With one account the question is skipped.
- **Searchable chat list:** every chat and group the account has synced. Start typing to filter it.
- **Anyone else:** pick "Type a number or name…" to send to a phone number that isn't in the list.
- **Folders:** each folder is zipped and sent as one `.zip`.
- **Several files at once:** select them all and right-click.
- A notification tells you whether the send worked, and why if it didn't.

## Requirements

- Linux with Nautilus 43 or newer (GTK 4)
- [wacli](https://github.com/openclaw/wacli), already signed in (`wacli auth`)
- nautilus-python: `python-nautilus` on Arch, `python3-nautilus` on Debian/Ubuntu, `nautilus-python` on Fedora
- `zenity` and `notify-send`

## Install

```sh
git clone https://github.com/mjq2027/nautilus-wacli-send
cd nautilus-wacli-send
./install.sh
nautilus -q   # reload Nautilus
```

This puts `wa-send-file` in `~/.local/bin` and the extension in
`~/.local/share/nautilus-python/extensions`. Run `./install.sh --uninstall` to remove both.

## Several accounts

Accounts come from `wacli accounts list`. Add one with `wacli accounts add <name>`.
Its label (usually the phone number) is shown next to its name in the picker.

## From the terminal

```sh
wa-send-file report.pdf photos/
WA_SEND_DRY=1 wa-send-file report.pdf   # shows the wacli command without sending
```

## Notes

- Sending goes through wacli, so the same rules apply: if `wacli sync --follow` is running, the send goes through it.
- Files outside your home folder (`/tmp`, USB drives) are copied to `~/.cache/wa-send` first, and the copy is deleted after sending.
  A sandboxed sync service often can't see those places.
- Chat lists come from wacli's local database. Run a sync if a recent chat is missing.

## Licence

MIT
