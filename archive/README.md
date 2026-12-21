# Queue Launcher EXE archive

The [release catalog](releases.json) records the version, SHA-256, and review status of published Windows EXEs. Retired GitHub releases and version tags do not affect download links pinned to a commit. GitHub documents [permanent file links](https://docs.github.com/en/repositories/working-with-files/using-files/getting-permanent-links-to-files).

Use a `download_url` in the catalog for a reviewed archived copy. Check the file against the listed SHA-256 and make sure its version meets the current signed minimum. A clean scan records the result at that time. Versions under investigation have no catalog download link.

During the 1.25.1 rollback, the retained local 1.23.0 copy passed Microsoft Defender. Windows blocked the GitHub copy after it was marked as an Internet download, before that copy could be hashed. The catalog records the detection reports for 1.25.0 and 1.25.1 as well.

## Review each public EXE

1. Build and verify the single production EXE. Push the exact file to a temporary GitHub review branch at `release/Queue Launcher.exe` without changing the live update policy.
2. Download it from the review commit on Windows. Keep the browser's Internet zone marking and antivirus protections active. Confirm the EXE's embedded version and SHA-256, and run the documented Defender check on that downloaded file. Stop if Windows blocks the download, an antivirus reports a detection, or the checksum differs.
3. Add `public_download_review` to `release/manifest.json` with `source_commit` set to the reviewed GitHub commit SHA and `defender_scan` set to the exact downloaded-file verification report. The stable workflow fetches the same public bytes, verifies the final release asset, and records its immutable download link in the catalog before advancing the signed update policy and retiring old stable releases and tags.
4. If a detection is reported later, change the relevant catalog entry to `under_review` and remove its `download_url`. Keep the version and checksum for follow-up.
