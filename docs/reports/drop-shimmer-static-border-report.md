# Drop shimmer, static 1px accent border (2026-11-30)

**Changed** (`jimmy.bar/Bar.qml`, `shell.toml`):
- **Shimmer removed:** the `shine` Canvas, its 30fps timer, the sweeping band, and the `bar.shimmer-hz` token. Quickshell is back to **about 1% CPU** at rest (was about 16% while shimmering).
- **Static border:** 1px, theme accent at `bar.border-alpha` 0.55, drawn as one open line per ear. It covers the **inside edge** (top to the 16px curve) **and the bottom edge**, stopping where the outer bottom corner begins. **There is no border on the top or the outside edge.**
- **Glass gradient removed:** the top light catch (`bar.glass-highlight`) and the lift (`bar.glass-lift`) are gone. The ears are now plain dark glass, black at 0.50 (`bar.glass-alpha`), on both sides.
- **Time and battery:** the outline was removed. They stay 40px Black at 10%, with no outline, box or background.

**Verified once each:**
- Nothing animates (two captures 0.7s apart are identical).
- The border is accent on the inside and bottom edges: red (128, 7, 17) on Redline, orange (136, 81, 39) on Afterburn. The outside and top are unbordered (wallpaper or black).
- Centre black unchanged, workspaces legible, leader works, bar 75px, `[0, 75, 0, 0]`, no QML errors. Redline restored.

**For you to check by eye:**
- **Time and battery at 10% with no outline are very faint.** On dark wallpaper they are barely there (see the Redline crop). That is as asked; say if you want the opacity raised.
- Does the bottom-and-inside border read right? The bottom line stops about 13px from the screen edge, where the outer corner starts curving.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-110234-drop-shimmer`

![Redline](drop-shimmer-static-border/redline.png)
![Afterburn](drop-shimmer-static-border/afterburn.png)
