# Workspace cylinder fix (2026-12-02)

**Changed** (`jimmy.bar/Bar.qml` only; everything else as in ce3f5c5):
- **Cylinder:** 15 x 2.5 (was 6), a capsule lying in the 4px slot.
- **Tab:** 5px wide (was 1.5), flat, the tile's own colour, from the cylinder's centre up to the tile with 0px gap. Tile, tab and cylinder read as one piece, in motion too.
- **Wiggle:** the landed number now swings -16, +13, -8, +4, 0 degrees over about 390ms (after a 110ms pause as the tile lands), with a 1.22x size pop on the first swing.

**Verified once:** one workspace switch (3 to 2) and a 14-frame burst. Frames show the tile sliding with the tab and cylinder attached the whole way, the "2" visibly tilted and enlarged on landing, then settling. Rest state shows the connected piece.

**For you to check by eye:** is the wiggle big enough, or too much? `rotation` and `scale` values in the `wiggle` / `wigglePop` animations in `Bar.qml`.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261202-110655-cylinder-fix`

![Rest](top-bar-workspaces-cylinder-fix/rest.png)
![Wiggle frames](top-bar-workspaces-cylinder-fix/wiggle-frames.png)
