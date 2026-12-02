# Workspaces: tile in a slotted rail, cylinder + wiggle (2026-12-02)

**Built on:** `e295b98` (the sliding-pill stage had landed). Live theme **Afterburn** (not switched).

**Changed (`jimmy.bar/Bar.qml`, `shell.toml`):**
- **The rail is a slot.** The 1px gray rule is now a **4px groove** along the bottom of the bar (`#131313`, `bar.slot-gray` 0.075) with a **muted 1px light line down its middle** (`bar.rule-gray`, 70%). It scallops around the open tray along the same swoop. The row of tiles sits on it, and the workspaces island is lifted 1px so the tiles' bottoms rest at the slot's top.
- **Tile + tab + cylinder is one piece**, sliding **behind** the numbers and dots, which stay put:
  - **Tile:** accent at 30%, the same one tile as before, with the grey inactive tiles unchanged.
  - **Tab:** 1.5px wide, flat, the tile's own colour, touching the tile (0px gap).
  - **Cylinder:** 6px wide by 2.5px tall, rounded-end, lying in the groove; accent at 65%, a lighter top edge and a darker underside so it reads round, no glow. **Only the active tile has them.**
- **Bevel gone** (already, in the pill stage). One active indicator only.
- **Motion** keeps the launcher's `CardMotion` springs, **anchored to the bottom edge**: the tile's bottom stays on the rail the whole time, only its top squashes and stretches (Y spring 0.70 → 1), with the X spring for the travel and overshoot.
- **Wiggle:** the number being landed on rotates about -7° / +6° / -3° → 0 in about 200ms, once, starting as the tile arrives (110ms in). It doesn't fire on the first layout after start.
- **Dots moved to the top of the tile** (same 2.5px dots, up to 3 plus `+`, none when empty), with the number nudged down 2px to make room.

**Verified once each:** the slot reads as a groove with a centre line (rows 30–34 read 19 / 19 / 49 / 19 / 6); the cylinder with its tab touching the tile; one switch to workspace 2 (mid-motion captures show the tile stretching with its bottom fixed on the rail, the tab and cylinder travelling in the slot, the number tilted once, then settled behind 2) and back to 3; dots at the top matching the counts; the slot swoops around the open tray; no config or QML errors; reserves `[0, 34, 0, 0]`.

**Not exercised:** the wiggle's exact amplitude beyond the single mid-frame capture.

**For you to check by eye:** does the cylinder read as a cylinder in a slot, understated? Does the wiggle read? Tuning knobs: the groove (`bar.slot-gray`), the cylinder's opacity (0.65) and size, the wiggle angles in `Bar.qml`.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261202-110024-pill-in-rail-cylinder`

![Before (top) and after (bottom), at rest](top-bar-workspaces-pill-in-rail-cylinder/before-after-rest.png)
![Slide: mid, wiggle, rest](top-bar-workspaces-pill-in-rail-cylinder/slide-mid-wiggle-rest.png)
![Tray open](top-bar-workspaces-pill-in-rail-cylinder/tray-open.png)
