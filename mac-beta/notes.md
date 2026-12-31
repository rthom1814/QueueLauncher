Apple Silicon beta for macOS 14 or later. Requires Brave, NorCal TCG Discord membership, owner approval and StockTrackers ID Share access.

**No Developer ID signature or Apple notarization.** macOS may block launch. This build is for testing. Keep macOS security protections enabled.

1. Download the DMG and its matching .sha256 file into Downloads. In Terminal, run `cd ~/Downloads && shasum -a 256 -c Queue.Launcher.Mac.1.27.0.arm64.Beta.dmg.sha256`. Continue only if it reports OK.
2. Open the disk image, drag Queue Launcher (Beta) into Applications and eject the disk image.
3. If you trust this download, you can run the included validation helper on the installed copy. It checks the executable hash, applies a local ad hoc signature if needed and runs self-tests. It does not notarize the app.

```sh
bash "/Applications/Queue Launcher (Beta).app/Contents/Resources/Validate on this Mac.command"
```

If verification fails, stop. For a developer verification warning, use Apple’s [instructions for opening a trusted app](https://support.apple.com/en-us/102445). Do not override a malware or damage warning.

Use the DMG below. GitHub’s automatic source archives contain the public downloads repository only.
