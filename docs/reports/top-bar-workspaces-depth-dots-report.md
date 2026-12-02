# Top Bar — Workspace Tiles: Depth + Window Dots Report (2026-12-02)

**Built on:** `6d55ef8` (workspaces as 42×27 modular tiles, 18px numbers restored). Live theme left untouched (`Afterburn`).

**Changed (`jimmy.bar/Bar.qml`):**
- **3. Keycap depth (bevel):** Each 42×27 tile now has a 1px top light edge and a 1px bottom dark edge following its exact outer-end (6px) and inner-joint (1.5px) corner radii.
  - Inactive tile (flat): top light edge `Util.alpha(ink, 0.14)`, bottom dark edge `rgba(0,0,0,0.42)`.
  - Active tile (raised a touch more): top light edge `Qt.tint(Util.alpha(ink, 0.34), Util.alpha(accent, 0.22))`, bottom dark edge `rgba(0,0,0,0.65)`.
- **4. Window-count dots:** Under the 18px slot number (nudged `-2px` vertically when dots are present), tiny `2.5×2.5px` dots (`3px` spacing, `3px` from bottom, accent at 0.85 on active, quiet at 0.70 on inactive) indicate how many windows are on that workspace. Capped at **3 dots + a 7px bold `+`** when a workspace has more than 3 windows; **0 dots (number centred) = empty workspace**. Also refreshes toplevel counts on `openwindow` / `closewindow`.

**Verified once each:**
- Occupied workspaces show exact window-count dots (ws 1: 1 dot, ws 2: 2 dots, ws 3: 2 dots); switching to an empty workspace (ws 4) shows 0 dots with the 18px number centred, and switching back removes ws 4.
- Tiles stay `42×27` (`128px` total for 3 tiles at `x = 611..739`), numbers stay `18px`, tray stays far left (`x = 30`).
- Bar 34px black, `reserved: [0, 34, 0, 0]`, rule at `y = 33.5`, right ear 22px, no config or QML errors, idle restored (`"enabled": true, "stayAwake": false`).

**For James to check by eye:**
- Does the 1px top/bottom keycap bevel read as subtle physical depth (with the active tile raised a touch more) rather than a heavy border?
- Do the tiny `2.5px` window-count dots under the 18px number read cleanly at a glance?

**Backup:** `~/.local/state/omarchy-launcher-backups/20261202-073000-workspaces-depth-dots`
