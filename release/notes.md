Queue Launcher 1.14.3 fixes Discord sign-in becoming unavailable after the authorization browser page is closed.

- The button always reads **Sign in with Discord**.
- Click it again to cancel an unfinished sign-in and open a fresh Discord authorization page.
- The old callback listener is released before restarting. Abandoned browser responses cannot complete the new sign-in.
- Closing Queue Launcher cancels the pending sign-in and any requested restart.

The NorCal TCG startup logo, privacy disclosure, Discord membership checks and signed owner-approval checks remain in place. Your Discord password is never shared with Queue Launcher. Existing settings and saved tab sessions carry over.

Download **Queue.Launcher.exe** below. The logo, assets and required notices are embedded in this single Windows EXE. Settings and the protected approval cache remain separate in your Windows profile. Discord sign-in requires an internet connection. Queue Launcher is an independent app for monitoring Costco queues in Brave, not affiliated with or endorsed by Costco.

Built locally using free tools. Obfuscar metadata renaming and reversible string hiding were applied and verified. Reverse engineering remains possible. The retry flow is regression-tested before and after obfuscation using a real loopback callback and mocked Discord API responses. Application development sources and signing keys are not distributed.

After verifying the new download's SHA-256, publishing automatically removes older stable launcher releases and their version tags. Local checkpoints and Git commit history are preserved.

SHA-256:
`D91D406F2CDC401D17B2DA0B0297189F3BA3593242C40A7B639D31C7F4A432A9`
