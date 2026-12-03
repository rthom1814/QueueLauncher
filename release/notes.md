Queue Launcher 1.14.2 adds the approved NorCal TCG startup screen.

Queue Launcher supports monitoring **Costco queues** in Brave. It is an independent app, not affiliated with or endorsed by Costco.

The startup screen displays the full NorCal TCG logo, Queue Launcher title, Sign in with Discord button, and a short explanation of what sign-in does. Developer setup fields, application/server IDs, redirect URI and developer portal links are removed.

Sign-in opens Discord in your browser. Queue Launcher uses your Discord profile to verify your identity and confirm NorCal TCG server membership. Your Discord password is never shared with the app.

Production release with no development bypass.

- Requires membership in the configured Discord server and signed owner approval.
- Checks owner approval at startup and daily while running.
- During temporary GitHub outages, an existing signed Allow remains usable until its original seven-day expiry. Signed Deny and expiry stop launcher operations.
- Includes Close tabs for launcher-managed tabs and windows; other tabs remain open.
- Existing settings, saved tab sessions, Discord setup and unexpired owner approvals carry over. A PayPal donation link is not included.

Download **Queue.Launcher.exe** below. The logo, required assets and notices are embedded in this single Windows EXE; settings and the protected approval cache are stored separately in your Windows user profile. Discord sign-in requires a connection to Discord. Publishing verifies the new download's SHA-256 before automatically removing older stable launcher releases and their version tags.

Built locally using free tools. Obfuscar metadata renaming and string hiding were applied and verified; reverse engineering remains possible. Required notices are embedded. Application development sources and signing keys are not distributed.

SHA-256:
`F2F85A2759A3B6A8FDFF9E481149535899ACDB85C49D4273C17E93477D66A244`
