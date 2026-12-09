# Queue Launcher

Queue Launcher is an independent Windows app for monitoring Costco queues in Brave, organizing launcher-managed tabs, and focusing tabs that need attention. It is not affiliated with or endorsed by Costco, Brave, or Discord.

## What's new in 1.20.2

- Added a small **Test** button immediately to the right of **Browser zoom**.
- Choose a zoom level, then select Test to open an included saved Costco page at that zoom. The sample includes its images, works offline, and is embedded in the single EXE.
- Tests use a separate Brave session. They do not add tabs to the live queue table or change the live queue session's zoom, settings or browser tabs. Each click opens one sample tab.
- The sample is clearly labeled **Offline zoom test**. Live scripts, links and captured identifiers are removed; it cannot join a live queue or submit the challenge.
- Browser zoom still offers **50%–500%**, including **300%**, and saves your selection. Default: **100%**.
- This is an **optional update**; the minimum supported version remains **1.18.3**.

## What's new in 1.20.1

- **Browser zoom** sits below **Open tabs / Stop opening** on the dashboard.
- Choose 50%, 67%, 75%, 80%, 90%, 100%, 110%, 125%, 150%, 175%, 200%, 250%, 300%, 400%, or 500%. The default is 100%; the selection saves automatically between launches.
- Applies native Brave page zoom when opening tabs, including automatic additions. Zoom continues across refreshes and navigation.
- Brave shares zoom across its container tabs, so existing launcher-managed tabs may resize when the new choice is applied. The personal Brave profile is separate. This setting changes page content; the browser toolbar keeps its normal size.
- This is an **optional update**. The minimum supported version remains **1.18.3**.

## What's new in 1.20.0

- **Settings → Queue → Save icon challenge screenshots** is enabled by default. Turning it off is saved.
- Saves a local PNG of each managed tab's browser viewport when a visible icon/image-selection puzzle appears. Checkbox-only, audio, hidden and offscreen screens are skipped.
- Duplicate captures are suppressed while the same puzzle remains displayed. A new appearance or page navigation can be captured again.
- Embedded puzzles and background tabs are supported. Capture runs separately from monitoring and preserves the selected tab.
- **Open screenshot folder** opens the date-organized local captures. PNG names include the tab number and UTC timestamp. Practice mode creates no screenshots.
- This is an **optional update**; the minimum supported version remains **1.18.3**.

## What's new in 1.19.1

- A redesigned dashboard with monitoring status in the navigation, an attention card, queue estimates, and two filters: In Queue and Protected.
- Reported wait and Progress sort numerically. Click a header again to reverse the order; sorting survives refreshes and restarts. Progress percentages and Queue ID are visible by default.
- Adjustable row height: use up/down arrows or type 22–100 pixels. The new default is 28 pixels. Dashboard and Table settings stay synchronized. Copy and Keep tab use matching muted borders.
- Settings are Queue, Table, Clipboard, and About. Practice mode, sample tabs, recommended settings, and welcome guidance are under About → Getting started.
- Stop opening stops adding tabs and keeps existing tabs open. CAPTCHA cleanup and closing unprotected tabs are separate actions. Shared tabs and favorites are protected. Clearing marks also clears recipient names and offers Undo until cleanup or a session/practice change.
- When every active tab freshly and repeatedly reports The Event Has Ended, new tab opening stops, the status badge and attention card turn red, and existing browser tabs remain open. Partial, missing, disconnected, or uncertain observations do not end other queues.
- Startup checks for Brave. If missing, choose Install Brave, Check again, or Exit.
- Queue defaults: both focus options enabled, 2 initial tabs, 1 additional tab per completed CAPTCHA, RAM guard enabled at 2.5 GB, Queue ID clipboard format, Standard text, and status announcements enabled.

## Optional update

Version 1.20.2 is optional for currently supported installations. The minimum supported version remains 1.18.3; explicitly blocked or older unsupported versions still require an update.

Existing versions show Update available in the window title when they check the new signed release information at startup. Download from the link below or Settings → About. Version 1.19.1 adds an Update available popup for future newer releases: Download update opens the official download, and Not now keeps using the current supported version. Closing the popup or pressing Escape also continues. Downloading never replaces a running app automatically.

## Download and setup

[Download the latest Queue Launcher EXE](https://github.com/rthom1814/QueueLauncher/releases/latest/download/Queue.Launcher.exe), or view the [release notes](https://github.com/rthom1814/QueueLauncher/releases/latest).

The distribution is one Windows EXE with embedded assets, notices, and helpers. Install Brave separately if needed. Sign in with a Discord account that belongs to NorCal TCG; signed owner approval is also required. A macOS build is not available.

Close the previous launcher before running the replacement. Normal X/Exit preserves settings, today's saved sign-in, and existing browser tabs. Do not run two launcher versions together. Transient sharing marks and recipient names are not restored after restart; closed tabs are never reopened automatically.

Recommended live-drop settings are 2 initial tabs, 1 per completed CAPTCHA, and a 2.5 GB minimum available RAM guard. Low RAM pauses new tabs and resumes when memory recovers; existing tabs remain open.

## Icon challenge screenshots

The **Save icon challenge screenshots** option is under **Settings → Queue** and starts enabled for new and existing settings. It captures the browser page viewport when an icon/image-selection puzzle is visibly displayed; it skips the initial “I'm not a robot” checkbox screen. Each tab is tracked separately to avoid saving another PNG on every monitoring refresh.

Choose **Open screenshot folder** to view the captures. They are saved separately from the EXE, next to the app's settings in `Challenge screenshots`, with a folder for each date. File names contain the tab number, a UTC timestamp, and a unique suffix. Captures stay on your PC and include the visible browser page; the app does not upload them automatically.

Turning the option off persists across restarts. Capture also skips practice mode. A failed or cancelled capture, unavailable puzzle, or storage error does not stop queue monitoring.

## Local browser-control connection

Queue Launcher starts its managed Brave window with `--remote-debugging-address=127.0.0.1` and a `--remote-debugging-port` value.

- **127.0.0.1** is the loopback address, meaning this computer. It keeps the browser-control connection local to your PC.
- **remote-debugging-port** specifies the local port Queue Launcher uses to connect to that Brave window.
- Through the [Chrome DevTools Protocol](https://chromedevtools.github.io/devtools-protocol/), the launcher reads queue status, reported wait times, and Queue IDs, and opens, focuses, or closes launcher-managed tabs.

Despite the word "remote," the launcher connects locally. These flags leave your public browsing IP and normal website connections unchanged.

## Clipboard and protection

Settings → Clipboard offers Queue ID (default), With Prefix, and Full URL. With Prefix copies `&q=` followed by the current queue ID. Full URL copies the current browser URL followed by that queue ID. Clipboard Example previews the format. Copy reads the live tab, marks it Shared, and lets you enter a recipient. Favorites and Shared tabs stay open during cleanup.

## Access and privacy

Owner approval is checked at startup and daily while running. During temporary GitHub outages, a previously verified Allow can be used until its original seven-day expiry. Signed Deny or expired approval stops operations while preserving browser tabs. Discord sign-in still requires connectivity to Discord.

Discord sign-in opens in your browser. Queue Launcher uses your Discord profile to verify identity and NorCal TCG server membership. Your Discord password is never shared with the app. If you close authorization early, select Sign in with Discord again for a fresh attempt.

A successful sign-in is remembered until local midnight or earlier token expiry on the same Windows account. Reopening that day checks owner approval, identity, and membership silently. The saved grant uses Windows account encryption. Passwords, refresh tokens, and client secrets are not saved. Tokens are not written to diagnostic logs. Sign out clears the saved grant and closes the launcher while preserving browser tabs and settings; normal X/Exit preserves today's sign-in.

Settings → About includes [SU]Hanniballs ownership/copyright terms, the independent-app notice, disclaimer, [Discord contact](https://discord.com/users/347219600494166017), and embedded third-party notices.

## Version controls and publishing

The owner edits [owner-access.json](owner-access.json). Allow remains the master switch. minimum_version requires an update, latest_version identifies the available release, and blocked_versions lists individual unsupported releases. These controls are signed and checked by the app. Optional updates do not raise the minimum supported version.

Both signed files are retained: access.json for legacy clients and v2/access.json for version-aware clients. legacy_allow remains false after the verified migration. Do not edit generated signatures manually; the workflow signs the owner's controls daily.

Publishing verifies the locally protected production EXE, downloads the new public release, and checks SHA-256 before updating the signed version information and retiring older stable releases/tags. Current and newer releases are retained. Local development sources, checkpoints, prior verified EXEs, and Git commit history remain preserved.

This public repository contains the protected distribution, release information, and access-publishing helpers. Application development sources, obfuscation mappings, and private signing keys are excluded. Free local Obfuscar name renaming and string hiding and a separate control-flow transformation are verified before publication. Native/protected behavior, isolated real-Brave fixtures, and Microsoft Defender scanning of the exact EXE are required. Production excludes development CAPTCHA auto-click functionality.
