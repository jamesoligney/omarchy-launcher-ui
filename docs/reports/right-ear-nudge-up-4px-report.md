# Right ear nudge up 4px (2026-11-30)

**Changed:** the whole right ear (time, battery, weather) moves up **4px as one group**, using a new token `primary.nudge-y = -4` applied to the right island's `y` in `jimmy.bar`. Relative alignment is unchanged. Built on `b47e720`; live theme **Afterburn Voltage** (not switched). One shell restart, on its own.

**Verified once each:**
- The ear moved exactly 4px: the cloud went from top 8 / bottom 10.5 to top 4 / bottom 14.5, and the text moved with it (crop below).
- Time and battery are now about 5.5 above / 13.5 below, as expected for this test.
- Depth 46, reserves `[0, 32, 0, 46]`, no background or border, no QML errors.
- Left island and workspaces not moved.

**For you to check by eye:** does the right ear read better up 4px, or too high? It's one token: `primary.nudge-y` (-3 or -2 to pull back, 0 to undo).

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-160253-right-ear-nudge`

![Before (top), after (bottom)](right-ear-nudge-up-4px/before-after.png)
