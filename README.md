# Queue Launcher

Queue Launcher monitors launcher-managed Costco queues in Brave and can auto-launch Costco and PokÃ©mon Center from Drop Radar alerts. **Drop Radar alerts for Costco and PokÃ©mon Center are provided by NorCal TCG Discord.**

## Download

[Download Queue Launcher](https://github.com/rthom1814/QueueLauncher/releases/latest/download/Queue.Launcher.exe) Â· [Release notes](https://github.com/rthom1814/QueueLauncher/releases/latest)

The distribution is one Windows EXE with embedded assets, helpers, and third-party notices. Brave Browser is required. A macOS version is not available.

## New in 1.23.0

- Queue Launcher asks you to review and accept the end-user license agreement before installation or first use. Choose **I agree to the license terms**, then **Accept and continue**.
- Acceptance is saved for the current Windows profile and agreement. If the terms change, Queue Launcher asks you to review them again.
- Read the agreement and separate privacy notice in **Settings → About** or in the links below.

### Included from 1.22.8

- **Close ALL Tabs** closes every launcher-managed tab, including favorites, shared tabs and donated queues. The confirmation warns when protected tabs are included, lists shared recipients when available, and explains that closing donated tabs invalidates their queues. **Cancel** leaves all tabs open.
- Personal Brave tabs stay open. Donated entries remain in history with their browser status marked closed.
- **Clear sharing & favorites...** remains under **Settings → Table Appearance**, with confirmation and Undo. The CAPTCHA and unprotected cleanup actions are still available separately.

### Included from 1.22.7

- After an accepted Radar auto-launch, the existing dashboard attention panel displays the detected product, retailer and detection time. It stays beside the queue totals.
- When the first managed tab for that product becomes available to purchase, the same panel changes to **Purchase available** with **View Tab**. Stop opening clears the launch details and leaves browser tabs open.
- Delayed browser updates use a compact **Updates delayed · Reconnecting** notice above the table. Existing donation checkboxes, sharing, Copy, protection, sorting, zoom and saved preferences remain available.

### Included from 1.22.6

- **Donate Queues** submits selected eligible Costco queues through StockTrackers ID Share. Accepted queues move to **Donated Queues** and stay protected from launcher cleanup. Saved donation status is simply **Donated**; **Assigned** remains a separate outcome.
- Closing the launcher with **X** or **Alt+F4** warns while donated queue tabs remain open. **Keep launcher open** cancels; **Exit launcher** leaves browser tabs open. Closed donated tabs/windows and old donation history do not trigger the warning.
- Practice donations are simulated locally. **Simulate tab close** in Donated Queues lets you test the closed-queue exit behavior without closing real tabs or sending donations.
- **Save Browser Size & Position** captures the dedicated offline Test window's dimensions, coordinates, monitor and display scaling. Future managed windows restore that geometry; existing windows retain their layout. Missing displays fall back to an available screen and the restored window is kept visible.
- The compact controls and responsive queue table are retained. Radar recovery still reports live, reconnecting, offline, sign-in-required and access-denied states; it does not extend the website session's expiration.
- Authenticated production ping delivery and an overnight Radar soak remain unverified; isolated fixtures do not establish production uptime.

## Retained dashboard features

- **Queues** lists managed tabs across these states: short and long waits, CAPTCHA, purchase pages, unknown states, and unreported waits. The count updates as tabs open or close.
- A compact Product URL panel gives more room to the queue table. Opening details, Opening settings, Browser zoom, and Test remain accessible and wrap on smaller windows.
- Faster Settings navigation, with Table appearance retaining its controls, scroll position, and keyboard focus.
- A readable Clipboard preview and editable personal Instructions. Product URL and Queue ID markers are locked and filled from the selected live tab.
- **Open [x] tabs when [x] CAPTCHA tabs remain**, with two editable whole-number fields. Recommended values: **open 2 when 1 remains**. Fresh confirmed observations and observed rearming prevent repeated batches on every refresh.
- PokÃ©mon Center auto-launch is limited to one managed window/tab. Its CAPTCHA completion does not open additional tabs.
- Alarm settings have their own page, with sound, tone, volume, playback duration, and dismissal by keyboard or mouse click anywhere on the computer. Do Not Disturb defaults to **8:00 PMâ€“7:30 AM**, with editable local times.
- Setup identifies an existing installation directory and installed version. Program Files remains the default. An optional per-user installation supports updates without administrator prompts.
- The hidden Dev manager resets to hidden after each app restart. Registered external modules and their preferences remain saved; attached module payloads are not bundled in the public EXE.

## Install and sign in

Close the old launcher and run the downloaded EXE. The default directory is `Program Files\NorCal TCG\Queue Launcher`. Setup can create a desktop shortcut and provides optional taskbar-pinning guidance.

Program Files installations and updates require Windows approval. **Install for me â€” no admin updates** uses your AppData Programs directory instead. Settings and installed-version history stay in AppData.

Sign in inside the app through StockTrackers.net and Discord. The website verifies access; its authenticated headless Brave session remains active in Queue Launcher and supplies both retailer feeds. No feed API key is used. Signed owner approval is checked separately at startup and daily while running.

Normal Exit preserves settings, retailer tabs, and the website session, subject to its expiration. Sign out clears the dedicated website session and closes the launcher while preserving retailer tabs and settings. Do not run multiple launcher versions together.

## Queue controls

Recommended opening settings are **2 initial tabs**, then **2 new tabs when 1 or fewer confirmed CAPTCHA tabs remain**, with the RAM guard set to **2.5 GB**. New tabs must be observed before the threshold can rearm. Low memory pauses new additions while existing tabs remain open.

**Stop opening** stops new additions and keeps browser tabs open. Closing CAPTCHA tabs and closing unprotected tabs are separate actions. Favorites, explicitly Shared tabs and accepted donated queues stay protected during cleanup. Clearing marks also clears recipient names and supports Undo until cleanup or a session/practice transition. Sharing marks and recipient names are temporary and do not restore after restart.

Reported wait and Progress sort numerically, with unreported values last. Sorting, column preferences, and the editable **22â€“100 px** row height save between launches. **CAPTCHA zoom** supports **50%â€“500%**, including 300%, with 100% as the default. Managed tabs use the selected level while a CAPTCHA is visible and return to 100% otherwise. **Test** opens an embedded offline sample at the selected zoom in a separate Brave session.

If every active target freshly and repeatedly reports **The Event Has Ended**, new tab opening stops, the status turns red, and existing tabs remain open. Missing, unknown, or disconnected observations do not end another active queue.

First-launch guidance, practice mode, sample data, and recommended settings are under **Settings â†’ About â†’ Getting started**.

## Donations and keeping queues valid

Select eligible waiting Costco queues in **Queues**, then choose **Donate Queues**. StockTrackers access is required. Confirmation is enabled by default under **Settings â†’ StockTrackers**. Queue IDs are submitted to StockTrackers only when you choose to donate; practice donations are simulated locally.

Accepted donations appear in **Donated Queues**, where browser status, wait and progress can continue updating. **Keep donated queue tabs open in Brave; closing them invalidates those queues.** Exiting Queue Launcher leaves those browser tabs open but stops launcher monitoring and its donated-window warning. Explicit Sign out also preserves browser tabs and settings.

In practice mode, donate an eligible sample queue, then try closing the launcher to see the warning. To test the no-warning case, select its donated sample row and choose **Simulate tab close** before exiting. Open real donated tabs still count if you enter practice mode.

## Save browser size and position

Choose **Test**, move and resize that separate browser window, then choose **Save Browser Size & Position**. The saved indication shows dimensions and coordinates. The preference survives restarts and applies when creating future managed windows. It does not rearrange already-open managed windows, your personal browser windows or the Radar browser.

## Clipboard

**Queue ID** copies only the current Queue ID. **Instructions** copies your personal wording with the selected product URL and current `&q=` suffix. The URL and Queue ID markers cannot be edited. The Clipboard page shows the resulting message and provides Restore default instructions.

Dashboard **Copy** reads the live tab and writes directly to the clipboard. A checkmark confirms success for ten seconds. Copy does not change sharing protection.

## Updates

Version **1.23.0** is the minimum supported version. If you use an earlier version, download and install **1.23.0** to continue. Close the previous launcher before running the installer. Your settings and open retailer tabs are preserved.

## Access and privacy

Read the [End-User License Agreement](EULA.txt) and [Privacy Notice](PRIVACY.txt). The installer asks you to accept the agreement before installing. You can read both documents in **Settings → About**.

The dedicated browser-control connection uses loopback (`127.0.0.1`) and applies to launcher-managed Brave sessions. Your regular Brave profile is separate. Discord handles account sign-in; the app does not export the website session's cookies or account tokens.

During temporary GitHub outages, previously verified owner approval may be used until its original seven-day expiry. Signed Deny or expired approval stops operations while preserving browser tabs. Site sign-in still requires connectivity.

Queue Launcher is an independent app and is not affiliated with or endorsed by Costco, Brave, or Discord. Settings â†’ About includes [SU]Hanniballs ownership/copyright terms, the independent-app notice, disclaimer, [Discord contact](https://discord.com/users/347219600494166017), and embedded third-party notices.

## Distribution and owner controls

This public repository contains the protected EXE, release metadata, and access-publishing helpers. Application development sources, obfuscation mappings, private signing keys, and attached module payloads are excluded. Free local control-flow protection and Obfuscar name renaming/string hiding are explicitly verified before publication. Native/protected checks, isolated real-Brave fixtures, and a Microsoft Defender scan of the exact EXE must pass.

The owner controls [owner-access.json](owner-access.json). `allow` is the master switch, `minimum_version` requires an update, `latest_version` identifies the available release, and `blocked_versions` lists unsupported individual versions. Optional releases preserve the minimum version. Generated `access.json` and `v2/access.json` are signed; do not edit their signatures manually.

Publishing downloads the new release and verifies its SHA-256 before advancing signed update information and retiring older stable releases and tags. Current/newer releases, Git commit history, and local development checkpoints remain preserved.
