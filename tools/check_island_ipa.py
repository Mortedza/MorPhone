"""Check Tether's Live Activity packaging without unpacking or signing the IPA."""

import argparse
import plistlib
import re
import zipfile
from xml.parsers.expat import ExpatError


def read_bundle(archive, root):
    def member(name):
        path = root + name
        if archive.namelist().count(path) != 1 or not archive.getinfo(path).file_size:
            raise ValueError(f"Missing, empty or duplicate file: {path}")
        return archive.getinfo(path)

    info = member("Info.plist")
    if info.file_size > 1024 * 1024:
        raise ValueError(f"Oversized {info.filename}")
    data = plistlib.loads(archive.read(info))
    if not isinstance(data, dict):
        raise ValueError(f"Invalid {info.filename}")
    executable = data.get("CFBundleExecutable")
    if not isinstance(executable, str) or not executable or "/" in executable:
        raise ValueError(f"Invalid CFBundleExecutable in {info.filename}")
    member(executable)
    return data


def check_ipa(path):
    with zipfile.ZipFile(path) as archive:
        apps = [name for name in archive.namelist()
                if re.fullmatch(r"Payload/[^/]+\.app/Info\.plist", name)]
        if len(apps) != 1:
            raise ValueError("Expected one app under Payload/")
        root = apps[0].rsplit("/", 1)[0] + "/"
        app = read_bundle(archive, root)
        if app.get("NSSupportsLiveActivities") is not True:
            raise ValueError("NSSupportsLiveActivities must be true in the app")
        widget = read_bundle(archive, root + "PlugIns/TetherIsland.appex/")
        extension = widget.get("NSExtension")
        if (not isinstance(extension, dict) or
                extension.get("NSExtensionPointIdentifier") != "com.apple.widgetkit-extension"):
            raise ValueError("TetherIsland is missing the WidgetKit extension point")
        parent = app.get("CFBundleIdentifier")
        child = widget.get("CFBundleIdentifier")
        if not (isinstance(parent, str) and parent and isinstance(child, str)
                and child.startswith(parent + ".") and len(child) > len(parent) + 1):
            raise ValueError("TetherIsland bundle ID must start with the app bundle ID and a dot")
        return parent, child


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ipa")
    args = parser.parse_args()
    try:
        app_id, widget_id = check_ipa(args.ipa)
    except (OSError, ValueError, zipfile.BadZipFile, plistlib.InvalidFileException,
            ExpatError, RuntimeError) as error:
        parser.exit(1, f"IPA check failed: {error}\n")
    print(f"Live Activity packaging OK: {app_id} -> {widget_id}")
