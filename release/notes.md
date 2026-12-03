Queue Launcher 1.15.0 adds owner-controlled version rules and a clearer launch panel.

- The existing signed owner kill switch, daily checks and seven-day outage grace remain in place.
- Signed controls now include the minimum supported version, latest version and individually blocked versions.
- Unsupported versions show **Update required** with the installed/minimum/latest versions and a **Download update** button. Launcher operations stop; browser tabs stay open.
- A newly received version restriction is saved so restarting during a GitHub outage cannot restore an earlier Allow.
- The CAPTCHA auto-click option and implementation are excluded from Production; they remain in private Development builds. CAPTCHA focus remains available.
- Removed the **Tab Limit** text between Open tabs and the selector. Its accessible name and information tooltip remain.
- Added a live **Available RAM** display to the Dashboard launch panel. RAM settings remain in Queue settings.

The NorCal TCG startup logo, Discord membership checks, sign-in retry and saved browser sessions remain supported. Your Discord password is never shared with Queue Launcher. Existing settings carry over. The version-aware approval cache is separate, so the first sign-in in this release requires a successful online owner check.

Download **Queue.Launcher.exe** below. The logo, assets and notices are embedded in one Windows EXE. Queue Launcher supports monitoring Costco queues in Brave and is not affiliated with or endorsed by Costco. No PayPal link is included.

Application development sources, obfuscation mappings and private signing keys are not distributed. The EXE is built locally with free tools and verified Obfuscar metadata renaming and reversible string hiding. Reverse engineering remains possible.

After the new download passes checksum verification, publishing preserves both access files, signs the legacy access decision as Deny, and removes older stable releases and their version tags. It preserves local checkpoints and Git commit history. Existing pre-1.15 copies receive a compatible owner Deny on their next successful check; they cannot display this release's new update screen. During a temporary GitHub outage, previously cached approval can last only until its original signed expiry.

SHA-256: `59DAE56A2066BBF4B8800D94AF6CFEEBBDA9F8087FAAD8329845BF578FA63AA6`
