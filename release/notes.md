Queue Launcher 1.15.2 remembers your Discord sign-in for the rest of the day.

- Sign in once, close the app, and reopen it the same day without another Discord authorization page.
- The saved sign-in expires at local midnight, or earlier if the Discord token expires. Your first sign-in in this version is required because older builds did not save a reusable grant.
- Owner approval and version controls still run on every launch. Discord identity and NorCal TCG membership are checked silently with the existing grant, so an internet connection is still needed.
- Windows account encryption protects the saved session. Passwords, refresh tokens and client secrets are not saved. OAuth tokens and identity details do not appear in diagnostic logs.
- Use tray **Sign out** to clear the saved sign-in or switch accounts. Normal **Exit** keeps today's sign-in. Both leave browser tabs open.
- The NorCal EXE/taskbar/title-bar/tray icon, live Available RAM display and production exclusion of CAPTCHA auto-click remain included.

A revoked token, non-member account, owner Deny or unsupported app version still blocks operation. If the app stays open across midnight, it continues its normal owner-policy checks; a new Discord authorization is needed on the next launch.

Download **Queue.Launcher.exe** below. It is a single Windows EXE. This independent app supports monitoring Costco queues in Brave and is not affiliated with or endorsed by Costco. Application source, obfuscation mappings and signing keys are not distributed. Free local Obfuscar name renaming and string hiding are applied and verified. New downloads pass checksum verification before older stable releases and tags are removed; local backups and Git history remain.

SHA-256: `412DE971628F5FAD712BBD061EC88A627FDF8DD57F1FFC207573BFC1C4A6DD80`
