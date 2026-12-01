# Top bar 34px, sweeping scallop (2026-12-01)

**Built on:** `cd23f44` (gray rule and stepped scallop). Live theme **Afterburn** (not switched).

**Changed (`jimmy.bar/Bar.qml`, `shell.toml`, `float-default.lua` comment):**
- **Bar 32 → 34px** (`bar.height`). Reserves are **`[0, 34, 0, 0]`**: 32 from `monitors.lua` (the notch) plus the bar's own 2px. The black bar is 34 tall. Elements are unchanged (27px ink, now 3.5px above and below).
- **Gray rule** (1px `#3D3D3D`) now at **y 33.5**, spanning 33–34, one pixel clear of the notch. It reads 61 (`#3D`) at the centre under the notch (x 864) as well as the ears: the centre is no longer cut out.
- **Windows** start at y 41 (34 plus the usual gutter). **Float centre** is about **(314, 266)**; the rule is unchanged (`center = true`).
- **Sweeping scallop:** with the tray open, the rule and the bar's black curve down starting **18px outside** each side of the tray (`bar.scallop-sweep = 18`, inside your 15–20), as one smooth curve onto the line under the tray, and the same curving back up on the other side. **No square corners and no vertical step.** It tracks the tray's slide frame by frame. The tray's black now comes from that same curved shape (a new `trayFlare` canvas), not from a rectangle. Closed, the rule is a straight line at y 33.5.

**Verified once each:**
- The rule is clear of the notch, with the same value (61) across ears and centre.
- Tray open: the sweep reads smooth (crop below); tray closed: the rule is straight again.
- Reserves as above, no config or QML errors.

**For you to check by eye:** is the rule clear of the notch now? Does the sweep read smooth, and is 18px the right sweep? It's one token, `bar.scallop-sweep` (15 to 20).

**Backup:** `~/.local/state/omarchy-launcher-backups/20261201-143045-top-bar-34px-scallop`

![Tray open](top-bar-34px-sweeping-scallop/tray-open.png)
