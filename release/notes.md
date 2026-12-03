Queue Launcher 1.14.1: the app is now named **Queue Launcher**, with **Queue Launcher.exe** as the Windows executable. Window titles, sign-in screens, the Discord return page and Windows product details use the new name.

Queue Launcher supports monitoring **Costco queues** in Brave. It is an independent app, not affiliated with or endorsed by Costco.

Discord sign-in production release with no development bypass.

- Requires membership in the configured Discord server and signed owner approval.
- Checks owner approval at startup and daily while running.
- During temporary GitHub outages, an existing signed Allow remains usable until its original seven-day expiry. Signed Deny and expiry stop launcher operations.
- Includes Close tabs for launcher-managed tabs and windows; other tabs remain open.
- Existing settings, saved tab sessions, Discord setup and unexpired owner approvals carry over. A PayPal donation link is not included.

Download **Queue.Launcher.exe** below (GitHub replaces spaces in uploaded asset names with dots). It is a single-file Windows app; settings and the protected approval cache are stored separately in your Windows user profile. Discord sign-in still requires a connection to Discord. The old 1.14.0 EXE download is retired after the new download passes checksum verification.

Built locally using free tools. Obfuscar metadata renaming and string hiding were applied and verified; reverse engineering remains possible. Required notices are embedded. Application development sources and signing keys are not distributed.

SHA-256:
`C411F51540358EEE08DA86A16540E504F5437D00DAC2BE039A58535E097230DA`
