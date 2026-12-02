# Workspaces as modular tiles, numbers back (2026-12-02)

**Built on:** `098702c` (the swap and 22px stage), compared against `a6a942e` (the swooping-scallop stage before it). Live theme **Afterburn** (not switched).

**1. Numbers back, and the cause (my bug):** in the swap stage I measured the right ear by sed-replacing `text-size` in `shell.toml`. That key exists twice, so it also changed `[island] text-size` **18 → 32**, which enlarged every left-ear label, including the workspace numbers. It is restored to **18**, the pre-swap size. Compared with `a6a942e`, the only `shell.toml` values still different are the intended right-ear ones (`primary.text-size` 32 and `primary.art-height` 22). The numbers now measure **12px ink tall** (digit "3") at 18px.

**2. Modular tiles (`jimmy.bar/Bar.qml`):** each workspace is now a **miniature of the screen**: 27px tall and as wide as the display's own aspect ratio (**42 × 27**). They sit **side by side with a 1px gap** as one segmented row, **rounded only at the row's two ends (6px)**, with nearly square joints (1.5px). The inactive tile is a faint grey fill (10% of the foreground), and the active one keeps the 22% accent tint and accent number. Same size and style, one row, one system.

**Unchanged:** the workspaces still hug the right side of the left ear with the right edge anchored (the row spans x 611–739 for three, right edge 739, growing leftward) and the tray is still far left. Chip and tile height stay 27. Right ear 22px, bar 34, reserves `[0, 34, 0, 0]`, rule, tray and scallop untouched. No QML or config errors.

**Verified once each:** numbers at 18px (12px ink), tiles adjacent and unified, position and anchor unchanged, tray far left.

**For you to check by eye:** do the numbers read at the previous size? Do the tiles feel modular and unified? Knobs in `Bar.qml`: the tile gap (1), end radius (`workspaceEnd` 6), and the inactive fill (10%).

**Backup:** `~/.local/state/omarchy-launcher-backups/20261202-071656-workspaces-modular-tiles`

![Before (swap stage, 32px numbers), after (tiles, 18px)](top-bar-workspaces-modular-tiles/before-after.png)
