Queue Launcher 1.22.5 aligns the launch controls with the approved layout, fixes queue visibility during resizing, and adds saved browser dimensions and Radar recovery.

- **Queues** is now one view for every open managed tab, including CAPTCHA, purchase pages, long waits, and unknown or unreported states.
- **Opening settings** is beside the Product URL heading. The shorter URL field, Open tabs, Stop opening, **Browser zoom**, **Test**, and **Save Browser Size** share a row when space allows; the saved-size indication appears below.
- Removed the unused gap above Queues. Narrow/short windows retain a usable table and scroll to reach lower controls. Enlarging the window clears stale scroll extents.
- Choose zoom, select **Test**, resize the separate offline browser window, then select **Save Browser Size**. Future managed windows use its saved dimensions and display scaling. Existing windows keep their manually adjusted size. Window position is not saved in this version.
- Radar distinguishes live, reconnecting, offline, sign-in-required, and access-denied states. Connection failures retry the saved profile and can restart the dedicated Radar browser without closing retailer tabs. Verification/heartbeat history and an optional warning sound are available in Settings.
- Recovery does not extend website session expiration. Authenticated production ping delivery and an overnight soak remain unverified; local failure fixtures do not establish production uptime.
- Drop Radar alerts for **Costco and Pokémon Center are provided by NorCal TCG Discord**. Sign-in stays inside the app; the authenticated headless Brave session supplies the feed. No feed API key is used.
- Settings navigation is faster. Clipboard has an expanding preview and editable personal Instructions with locked, dynamic product URL and Queue ID markers. Dashboard Copy writes directly and confirms success for ten seconds.
- Costco opening supports **Open [x] tabs when [x] CAPTCHA tabs remain**; recommended values are **2 when 1 remains**. The RAM guard and Pokémon Center's fixed one-tab limit remain enforced.
- Alarm settings include playback duration, dismissal by a keypress or mouse click anywhere on the computer, and editable Do Not Disturb hours, defaulting to **8:00 PM–7:30 AM**.
- Setup identifies existing installation folders and versions. Program Files remains the default; its updates require Windows approval. The optional per-user install supports updates without administrator prompts.
- Dev hides again on every app restart while retaining registered modules and their preferences. Attached module payloads are excluded from the public EXE.

**Optional update:** the minimum supported version remains **1.18.3**. Supported clients can choose Download update or Not now. Unsupported or blocked versions still require an update.

Download **Queue.Launcher.exe** below. Close the previous launcher and run the download to update. Settings and existing retailer tabs are preserved. Windows, Brave, verified website/Discord access, and signed owner approval remain required.

The single EXE embeds its assets and notices. Free local ConfuserEx control flow and Obfuscar name renaming/string hiding were applied and verified. Native and protected builds each passed 84 saved-size/layout assertions and 496 queue viewport assertions, alongside Radar recovery, isolated real-Brave regressions and a Microsoft Defender scan of the exact EXE.

SHA-256: `2A75275C2C0CFF8AF7BBDCBBE09EA32CCF60F637A6BB1630F4E1768901779EE5`
