"""Verify the evidence for the exact EXE reviewed after a public GitHub download."""

import hashlib
import json
import re
from pathlib import Path
from urllib.request import urlopen


def review_url(manifest, archive, repository):
    if any(entry["version"] == manifest["version"] and entry["status"] == "under_review"
           for entry in archive["releases"]):
        raise ValueError("This version is under antivirus review.")

    review = manifest.get("public_download_review") or {}
    commit = review.get("source_commit", "")
    scan = review.get("defender_scan") or {}
    if not re.fullmatch(r"[0-9a-f]{40}", commit):
        raise ValueError("A commit-pinned GitHub download review is required.")
    if (str(scan.get("sha256", "")).lower() != manifest["sha256"].lower()
            or scan.get("verified") is not True
            or scan.get("customScanCompleted") is not True
            or scan.get("realTimeProtectionEnabled") is not True
            or type(scan.get("detections")) is not int or scan["detections"] != 0
            or not scan.get("scannedAt")):
        raise ValueError("The reviewed public download needs a matching Defender scan with zero detections.")
    return f"https://raw.githubusercontent.com/{repository}/{commit}/release/Queue%20Launcher.exe"


def main():
    manifest = json.loads(Path("release/manifest.json").read_text(encoding="utf-8-sig"))
    archive = json.loads(Path("archive/releases.json").read_text(encoding="utf-8-sig"))
    url = review_url(manifest, archive, "rthom1814/QueueLauncher")
    public_digest = hashlib.sha256()
    with urlopen(url, timeout=30) as download:
        for chunk in iter(lambda: download.read(1024 * 1024), b""):
            public_digest.update(chunk)
    if public_digest.hexdigest() != manifest["sha256"].lower():
        raise SystemExit("The public review download differs from the release EXE.")
    print("The public review download matches the exact release EXE.")


if __name__ == "__main__":
    main()
