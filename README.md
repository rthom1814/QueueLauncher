# Queue Launcher

[Download Queue Launcher 1.27.0](https://github.com/rthom1814/QueueLauncher/releases/download/v1.27.0/Queue.Launcher.exe) · [Prior EXE archive](archive/README.md)

**Version 1.27.0 is an optional update.** Existing installations of version 1.23.0 or newer meet the current minimum version. Earlier files with antivirus reports remain listed in the archive for review. Queue Launcher requires [Brave Browser](https://brave.com/download/) and access to the NorCal TCG Discord queue-share channel.

## First launch after installation or upgrade

1. Review the [license agreement](EULA.txt) and [privacy notice](PRIVACY.txt). Both are available in **Settings → About**.
2. Select **Login**. This starts the access checks. StockTrackers can reuse your saved sign-in. ID Share verifies your channel access before Drop Radar connects.
3. The dashboard starts in **Practice mode** for your first session with this update. Closing the walkthrough keeps you in Practice mode. Select **Start Practice** to open test tabs in Brave. No real donations are sent in practice.
4. Select **Exit practice mode** when you want to monitor live queues. Later launches start normally. You can revisit the walkthrough or enter Practice mode under **Settings → About → Getting started**.

**Access Denied** means the signed-in account lacks the required permission. Check with a NorCal TCG administrator, then reopen the launcher after access is restored. If you see a connection error, check your internet connection and select **Retry**.

## Supporting Queue Launcher

**Donate** is at the far right of Settings. Select **Leave a tip** to open the SlackersUnited Venmo profile in your default browser.

## Installation and sign-in

The default installation directory is `Program Files\NorCal TCG\Queue Launcher`. Select the per-user installation option to install under your Windows profile without administrator approval. Settings and installation history stay in AppData.

Normal exit keeps your website session until it expires. **Sign out** clears the dedicated website session and closes Queue Launcher. Both leave managed Brave tabs open. Run only one launcher version at a time.

## Monitoring and sharing queues

- **Queues** shows managed tabs, including long waits, CAPTCHA, purchase, unknown and unreported states. Personal Brave tabs remain separate.
- **Stop opening** stops new tabs and leaves existing tabs open. CAPTCHA and unprotected-tab cleanup are separate actions.
- **Copy ID** opens a sharing dialog. Confirm the copy to move the tab to **Shared Queues**. You can add a recipient. Use **Show closed shares** to review closed entries.
- **Donate** requires an eligible waiting queue with a Queue ID. An ID you shared manually cannot be donated. **Keep donated tabs open** so recipients retain their place.
- **Close ALL Tabs** includes protected, shared, favorite and donated tabs. Closing a donated tab invalidates its queue. **Cancel** leaves all tabs open.
- **Clear sharing & favorites** under **Settings → Table Appearance** removes protection without closing tabs. Undo is available until cleanup or a session or practice transition.

## Browser and clipboard preferences

Select **Test**, move and resize the separate Brave window, then select **Save Browser Size & Position**. This preference applies to future managed windows. Existing tabs and personal Brave windows stay in place.

Choose **Queue ID** to copy just the ID or **Instructions** to include your wording, the product URL and the current queue ID. After you confirm the copy, a checkmark appears for ten seconds. You can restore the default instructions in Clipboard settings.

## Drop Radar and access

In **Settings → Drop Radar**, choose which retailers to monitor and which may open Brave automatically. Walmart monitoring starts enabled, and Walmart auto-launch is opt-in. The existing alarm and quiet hours apply to fresh queue alerts.

- **Costco** uses your opening settings and launch cooldown.
- **Pokémon Center** can use a launcher-managed tab or a selected Brave profile. Radar opens one Pokémon Center window at a time. Closing it allows a later alert to open another.
- **Walmart** opens one window per product in your selected Brave profile. Repeat alerts for an open product use the same window. After you close it, a fresh queue alert can open another.

Personal-profile launches use that profile’s existing retailer sign-in. Radar activity shows the product and the profile. Close these windows in Brave. Launcher-managed tabs appear in **Queues**.

Queue Launcher uses a dedicated Brave session for StockTrackers. Discord handles account sign-in. The launcher checks signed owner approval at sign-in and daily while running. During a temporary GitHub outage it may reuse prior approval until its original seven-day expiry. ID Share still requires a live connection.

Queue Launcher is independent of Costco, Brave and Discord. See **Settings → About** for ownership, contact details, notices and license terms.

## Distribution

This repository contains the single Windows EXE, release metadata and access policy files. External Dev modules remain separate. The Windows build verifies ConfuserEx control flow and Obfuscar name renaming and string hiding, runs Brave integration checks and scans the protected EXE with Microsoft Defender.

The owner manages [owner-access.json](owner-access.json). The publication workflow downloads the release and checks its SHA-256 before updating the signed version policy and retiring older stable releases. Do not edit the signatures in the generated access files.
