"""Nautilus extension: adds "Send via WhatsApp" to the right-click menu."""
import os
import shutil

from gi import require_version

require_version("Nautilus", "4.1")

from gi.repository import GObject, Gio, Nautilus


def _script():
    found = shutil.which("wa-send-file")
    if found:
        return found
    local = os.path.expanduser("~/.local/bin/wa-send-file")
    return local if os.access(local, os.X_OK) else None


class SendViaWhatsAppAction(GObject.GObject, Nautilus.MenuProvider):
    def _on_activate(self, _menu, script, paths):
        Gio.Subprocess.new([script, *paths], Gio.SubprocessFlags.NONE)

    def get_file_items(self, *args):
        files = args[0] if len(args) == 1 else args[1]
        paths = []
        for f in files:
            loc = f.get_location()
            path = loc.get_path() if loc else None
            if path and path not in paths:
                paths.append(path)
        script = _script()
        if not paths or not script:
            return []
        item = Nautilus.MenuItem(
            name="WaCliSend::send_via_whatsapp",
            label="Send via WhatsApp" if len(paths) == 1 else f"Send {len(paths)} items via WhatsApp",
            icon="whatsapp",
        )
        item.connect("activate", self._on_activate, script, paths)
        return [item]
