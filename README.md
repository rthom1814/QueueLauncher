# Queue Launcher

Queue Launcher is an independent Windows app for monitoring Costco queues in Brave, organizing launcher-managed tabs, and focusing tabs that need attention. It is not affiliated with or endorsed by Costco.

## Download

[Download the latest Queue Launcher EXE](https://github.com/rthom1814/QueueLauncher/releases/latest/download/Queue.Launcher.exe) or view the [release notes](https://github.com/rthom1814/QueueLauncher/releases/latest).

The release is a single EXE. Install Brave separately if needed. Sign in with Discord using an account that belongs to the configured server; signed owner approval is also required. Existing settings and tab sessions carry over from the previous app name. A macOS build is not available yet.

## Access and privacy

Owner approval is checked at startup and daily while running. During temporary GitHub outages, a previously verified Allow can be used until its original seven-day expiry. A signed Deny or expired approval stops launcher operations. Discord sign-in still requires access to Discord.

This public repository holds the protected application distribution, release information, and signed-access publishing helpers. Application development sources, obfuscation mappings, and private signing keys are not included. Obfuscar name renaming and string hiding are verified locally before publishing; reverse engineering remains possible.

Discord sign-in opens in your browser. Queue Launcher uses your Discord profile to verify your identity and confirm NorCal TCG server membership. Your Discord password is never shared with the app.

If you close the Discord authorization page before finishing, click **Sign in with Discord** again in Queue Launcher. The same button starts a fresh sign-in attempt.

Publishing automatically removes superseded stable launcher releases and their version tags after the new EXE download passes SHA-256 verification. The latest download link always points to the current release.

## Version controls (1.15 and later)

The owner edits [owner-access.json](owner-access.json). The existing `allow` switch remains the master switch. `minimum_version` requires an update, `latest_version` identifies the current release, and `blocked_versions` lists individual releases that must stop. Unsupported releases show **Update required** with a **Download update** button. Checks run at startup and daily while running; temporary GitHub outages retain only the original seven-day signed approval. First use of the new version-aware policy requires a successful online check.

Both signed access files are retained: the original `access.json` serves older clients, and `v2/access.json` carries the signed version rules. `legacy_allow` stays false after the verified migration so older applications cannot resume operation. Do not manually edit generated access files; a scheduled workflow signs the owner's controls daily. Production releases do not contain the development CAPTCHA auto-click feature.
