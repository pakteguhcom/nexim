#!/usr/bin/env python3
"""Write Nexim's and eXim's update feeds for a published release.

    python3 scripts/nexim_feeds.py 1.1.0+2            # writes updates/*.json
    python3 scripts/nexim_feeds.py 1.1.0+2 --notes    # prints release notes

The app reads these files (lib/services/update_service.dart):

* updates/nexim.json  -> Nexim (com.pakteguh.nexim, Nexim release key) and
                         the Windows/Linux builds.
* updates/exim.json   -> eXim (com.pakteguh.nexim.compat, public Community
                         key). Separate so neither app is offered the other's
                         APK; every Android entry is also pinned to its
                         signing certificate.

The changelog text shown in the in-app update dialog is the
"### Catatan rilis" section of the version in CHANGELOG.md.
"""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path
from urllib.parse import quote

REPO = "pakteguhcom/nexim"
APP_ID = "com.pakteguh.nexim"
# SHA-1 of the signing certificates (lowercase hex, no colons).
NEXIM_CERT = "798306e94848bab081c3c7164b10468069c6a2e3"
EXIM_CERT = "c47350c7ba682b34a3e584a0d58463ea42b1ad73"

ROOT = Path(__file__).resolve().parent.parent


def changelog_section(version: str) -> str:
    """Return the CHANGELOG.md body for ``version`` (without its heading)."""
    text = (ROOT / "CHANGELOG.md").read_text(encoding="utf-8")
    match = re.search(
        rf"^## \[{re.escape(version)}\][^\n]*\n(.*?)(?=^## |^---)",
        text,
        re.S | re.M,
    )
    if not match:
        raise SystemExit(f"CHANGELOG.md has no section for {version}")
    return match.group(1).strip()


def indonesian_notes(version: str) -> str:
    section = changelog_section(version)
    match = re.search(r"^### Catatan rilis[^\n]*\n(.*?)(?=^### |\Z)", section, re.S | re.M)
    return (match.group(1) if match else section).strip()


def feeds(version: str) -> tuple[dict, dict]:
    name, _, build = version.partition("+")
    build_number = int(build or 0)
    tag = f"v{version}"
    page = f"https://github.com/{REPO}/releases/tag/{quote(tag)}"
    base = f"https://github.com/{REPO}/releases/download/{quote(tag)}"
    file_version = version.replace("+", "-")
    notes = indonesian_notes(version)

    def entry(asset: str, cert: str) -> dict:
        return {
            "version": name,
            "build": build_number,
            "url": page,
            "download_url": f"{base}/{asset}",
            "signatures": [cert],
            "changelog": notes,
        }

    nexim = {
        "android": {
            "community": [entry(f"{APP_ID}-{file_version}-arm64-v8a.apk", NEXIM_CERT)],
        },
        "android-armeabi-v7a": {
            "community": [entry(f"{APP_ID}-{file_version}-armeabi-v7a.apk", NEXIM_CERT)],
        },
        "windows": {"std": {"version": name, "build": build_number, "url": page, "changelog": notes}},
        "linux": {"std": {"version": name, "build": build_number, "url": page, "changelog": notes}},
    }
    exim = {
        "android": {
            "community": [entry(f"eXim-{file_version}-arm64-v8a.apk", EXIM_CERT)],
        },
        "android-armeabi-v7a": {
            "community": [entry(f"eXim-{file_version}-armeabi-v7a.apk", EXIM_CERT)],
        },
    }
    return nexim, exim


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("version", help="pubspec version, e.g. 1.1.0+2")
    parser.add_argument("--notes", action="store_true", help="print the Indonesian release notes and exit")
    args = parser.parse_args()

    if args.notes:
        print(indonesian_notes(args.version))
        return

    nexim, exim = feeds(args.version)
    out = ROOT / "updates"
    for name, data in (("nexim.json", nexim), ("exim.json", exim)):
        (out / name).write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"wrote updates/{name}")


if __name__ == "__main__":
    main()
