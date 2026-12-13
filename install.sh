#!/usr/bin/env bash
# Installs "Send via WhatsApp" for the current user. Re-run to update.
# ./install.sh --uninstall removes it.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
bin="$HOME/.local/bin/wa-send-file"
ext="$HOME/.local/share/nautilus-python/extensions/wacli_send.py"

if [[ "${1:-}" == "--uninstall" ]]; then
  rm -f "$bin" "$ext"
  echo "Removed. Run 'nautilus -q' to reload Nautilus."
  exit 0
fi

missing=()
command -v wacli  >/dev/null || missing+=("wacli (https://github.com/openclaw/wacli)")
command -v zenity >/dev/null || missing+=("zenity")
command -v notify-send >/dev/null || missing+=("notify-send (libnotify)")
python3 -c 'import gi; gi.require_version("Nautilus", "4.1")' 2>/dev/null \
  || missing+=("nautilus-python (Arch: python-nautilus, Debian/Ubuntu: python3-nautilus, Fedora: nautilus-python)")
if ((${#missing[@]})); then
  echo "Missing:"; printf '  - %s\n' "${missing[@]}"
  echo "Install them, then run this script again."
  exit 1
fi

install -Dm755 "$here/wa-send-file" "$bin"
install -Dm644 "$here/wacli_send.py" "$ext"
echo "Installed. Run 'nautilus -q', reopen Nautilus and right-click a file."
