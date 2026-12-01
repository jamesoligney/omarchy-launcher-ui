# Top Bar — Tray Anchored Right, Right Ear Spans Full Width Report (2026-12-01)

**Built on:** `f5cf0de` (32px black top bar). Live theme left untouched (`Afterburn`).

**Changed (`jimmy.bar/Bar.qml`):**
- **Fix 1 — Tray anchored to right side of left ear:** Primary tray island (`statusIsland`: Wi-Fi `N`, Bluetooth `T`, sound, mic `M`) is now right-anchored at `x = 2 * window.ears.leftCenter - leftPadding - width` (`x = 608..739`, 30px left of the notch at 769). The sliding drop-down tray is right-aligned under it (`x = 371..739`). Workspaces stay far left (`x = 30`), and the gap between workspaces and tray is flexible space (`520px` with 2 workspaces, `490px` with 3 workspaces).
- **Fix 2 — Right ear equidistant across full ear width:** `rightIsland` now spans the full right ear (`x = 989..1698`, width `709px`, 30px from the notch at 959 to 30px from the screen edge at 1728). Clock sits at the left edge (`x = 989`), weather at the right edge (`x = 1671`, ends at `1698`), and battery in the middle (`x = 1365`) with equal `222px` gaps on both sides. Sizes, font, opacity (40px SF Compact Display Black at 30%, 27px ink / weather art, 2.5px padding), and order are unchanged.

**Verified once each:**
- Added and removed a workspace (`workspacesWidth: 58 → 88 → 58`): `trayX = 608`, `trayRight = 739`, and `slidingX = 371` did not move by a single pixel.
- Sliding tray opens and closes cleanly on hover and `Super+D` then `Q`.
- Right ear spans `989..1698` (`709px`) with equal `222px` gaps between clock–battery and battery–weather.
- Bar 32px black, `reserved: [0, 32, 0, 0]`, no config or QML errors, idle restored (`"enabled": true, "stayAwake": false`).

**For James to check by eye:**
- Does the tray island at the right edge of the left ear (and its drop-down tray below it) feel rock-solid as workspaces change?
- Does the full-width equidistant span across the right ear (clock at left edge, battery middle, weather at right edge) read right?

**Backup:** `~/.local/state/omarchy-launcher-backups/20261201-070200-tray-anchor-right-ear-span`
