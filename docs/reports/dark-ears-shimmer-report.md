# Dark ears + shimmering accent border (2026-11-30)

**Changed** (`jimmy.bar/Bar.qml`, `shell.toml`). Another session had started this stage at 10:43 (tokens only, no QML), and I finished it on top of that.
- **Ears:** before, the left ear was `rgba(1,1,1,0.70)` and the right `rgba(0,0,0,0.70)`. Now **both** are dark glass: black lifted 10% toward the theme foreground (`bar.glass-lift`) at alpha 0.50 (`bar.glass-alpha`, set by the earlier session).
- **Glass fix:** a light catch fades down from the top edge (`bar.glass-highlight` 0.18, gone by mid-height), plus the lift. No extra blur. I went big first (lift 0.16, highlight 0.30, which read grey) and pulled back.
- **Shimmer:** our own QML route, because `hypr-shiny-border` only draws window borders. A 1px theme-accent border on both ears (`bar.border-alpha` 0.55) with a brighter band sweeping across and back at **0.45 Hz** (`bar.shimmer-hz`, the window border's rate). It is a separate Canvas repainting at 30fps while the bar shows.
- **Time and battery:** 40px Black, fill at **10%**, plus a **1px glyph outline at 50%** (`primary.outline-alpha`). Battery keeps its plugged-in accent colour for both.

The centre, weather, layout and quick tiles are unchanged.

**Verified once each:**
- Both ears dark glass on Redline and Afterburn (top of ear (47, 46, 45) / (50, 49, 47), fading to (13, 12, 12) / (15, 14, 14)).
- The shimmer band moves (two captures 0.7s apart).
- The border is accent: red on Redline, (141, 86, 44) orange on Afterburn.
- The text outline is a real outline (faint fill inside a light 1px edge; zoom below).
- Centre black unchanged, workspaces legible, leader works, bar 75px, `[0, 75, 0, 0]`, no QML errors.
- Redline restored.

**Does the glass read as glass?** On both themes the ears now read as a dark surface with a soft sheen at the top, over the dark wallpapers. That comes from the highlight, not from blur: there is still nothing behind them to refract.

**For you to check by eye:**
- Does the shimmer clash with the window border work or bother you? It is close, and in sync by rate but not by phase.
- Is the sheen enough, or too much? `bar.glass-highlight` / `bar.glass-lift`.
- Cost: Quickshell runs at about 16% CPU while the shimmer animates (was about 9% with the battery sparks alone). If that matters, the frame rate can drop.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-104928-dark-ears-shimmer-resume` (the earlier session's `dark-ears-shimmer-20261130-104346` predates its token edits).

![Redline](dark-ears-shimmer/redline.png)
![Afterburn](dark-ears-shimmer/afterburn.png)
![Time outline](dark-ears-shimmer/time-outline-zoom.png)
