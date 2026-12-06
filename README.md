# Queue Launcher

Queue Launcher is an independent Windows app for monitoring Costco queues in Brave, organizing launcher-managed tabs, and focusing tabs that need attention. It is not affiliated with or endorsed by Costco.

## What's new in 1.18.3

- **Settings → About** includes copyright/ownership wording for [SU]Hanniballs, the independent-app notice, disclaimer, Discord sign-in explanation, [Discord contact](https://discord.com/users/347219600494166017), and embedded third-party notices.
- **Sign out** is visible below the window's X on Dashboard and Settings. It clears the saved Discord sign-in and closes Queue Launcher while leaving browser tabs and settings intact. The tray Sign out action remains available.
- **First Launch** remains the far-right Settings tab.
- **Required update:** the minimum becomes **1.18.3** after the public download is verified.

## What's new in 1.18.2

- **Settings → About** shows the app version, description, requirements, and permanent links for instructions, release notes, and downloads.
- Settings are ordered **Queue → Table → Clipboard → About → First Launch**, with First Launch always last.
- The required minimum remains 1.18.1.

## What's new in 1.18.1

- Settings are ordered **Queue → Table → Clipboard → First Launch**, with First Launch always at the far right.
- Native and protected builds verify the order before release.
- The exact protected EXE must pass Microsoft Defender scanning with refreshed security intelligence before publication.

This is a required update. The minimum version advances after the new download passes checksum verification.

## What's new in 1.18.0

This is a **required update**. After the new EXE download is verified, earlier versions show **Update required** with a download button.

- The column and button are both named **Copy**.
- Choose **Queue ID** (default), **With Prefix**, or **Full URL** under **Settings → Clipboard**.
- With Prefix copies `&q=` followed by the current queue ID. Full URL copies the complete current browser URL followed by `&q=` and that ID.
- **Clipboard Example** previews the selection. The format saves automatically and Copy keeps the existing Shared and tab protection behavior.

## What's new in 1.17.1

- Compact queue countdown and purchase status with View Tab.
- Separate Open tabs and Stop controls, plus protected tab closing using hearts and Shared.
- Reorderable table columns, grouped sharing fields, and readable white table text.
- First-launch guidance and safe practice data. Selecting a sample row previews its status; Open tabs clears samples before opening real tabs. Reload samples under **Settings → First Launch**.
- Recommended defaults: 2 initial tabs, 1 additional tab per completed CAPTCHA, and a 2.5 GB minimum available RAM guard. Inline help explains each option.
- Explicit CAPTCHA timeout records and preserved layout/settings across restarts.

Use the recommended settings during a live drop before adjusting them.

## Download

[Download the latest Queue Launcher EXE](https://github.com/rthom1814/QueueLauncher/releases/latest/download/Queue.Launcher.exe) or view the [release notes](https://github.com/rthom1814/QueueLauncher/releases/latest).

The release is a single EXE. Install Brave separately if needed. Sign in with Discord using an account that belongs to the configured server; signed owner approval is also required. Existing settings and tab sessions carry over from the previous app name. A macOS build is not available yet.

## Access and privacy

Owner approval is checked at startup and daily while running. During temporary GitHub outages, a previously verified Allow can be used until its original seven-day expiry. A signed Deny or expired approval stops launcher operations. Discord sign-in still requires access to Discord.

This public repository holds the protected application distribution, release information, and signed-access publishing helpers. Application development sources, obfuscation mappings, and private signing keys are not included. Obfuscar name renaming and string hiding are verified locally before publishing.

Discord sign-in opens in your browser. Queue Launcher uses your Discord profile to verify your identity and confirm NorCal TCG server membership. Your Discord password is never shared with the app.

If you close the Discord authorization page before finishing, click **Sign in with Discord** again in Queue Launcher. The same button starts a fresh sign-in attempt.

Publishing automatically removes superseded stable launcher releases and their version tags after the new EXE download passes SHA-256 verification. The latest download link always points to the current release.

## Version controls (1.15 and later)

The owner edits [owner-access.json](owner-access.json). The existing `allow` switch remains the master switch. `minimum_version` requires an update, `latest_version` identifies the current release, and `blocked_versions` lists individual releases that must stop. Unsupported releases show **Update required** with a **Download update** button. Checks run at startup and daily while running; temporary GitHub outages retain only the original seven-day signed approval. First use of the new version-aware policy requires a successful online check.

Both signed access files are retained: the original `access.json` serves older clients, and `v2/access.json` carries the signed version rules. `legacy_allow` stays false after the verified migration so older applications cannot resume operation. Do not manually edit generated access files; a scheduled workflow signs the owner's controls daily. Production releases do not contain the development CAPTCHA auto-click feature.

## Daily Discord sign-in

In version 1.15.2 and later, a successful Discord sign-in is remembered until local midnight (or earlier token expiry) on the same Windows account. Reopening that day skips the Discord authorization page. Owner approval/version rules and Discord identity/server membership are still checked silently, so a connection to Discord is required.

The saved session is encrypted with Windows account protection. Your password, refresh token and client secret are not saved; tokens are not written to diagnostic logs. Use **Sign out** below the window's X or in the tray menu to clear the saved sign-in and close the app. Browser tabs and launcher settings remain intact. Normal X/**Exit** preserves today's sign-in. Sign in once after installing this update to establish the daily session.
