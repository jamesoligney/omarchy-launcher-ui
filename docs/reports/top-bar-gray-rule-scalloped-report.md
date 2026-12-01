# Top Bar — Thin Gray Rule, Scalloped for Drop-Down Tray Report (2026-12-01)

**Built on:** `c735739` (32px black top bar, tray anchored to right side of left ear, right ear spanning full ear width). Live theme left untouched (`Afterburn`).

**Changed (`jimmy.bar/Bar.qml`, `shell.toml`):**
- **Thin gray rule (`bar.rule-gray = 0.24`, `#3D3D3D`):** Added a 1px neutral gray hairline (`barRule` Canvas) along the bottom edge of the 32px black bar (`y = 31.5`), across the full 1728px width.
- **Scallop shape:**
  - **Tray closed:** Straight 1px gray rule across the full width at `y = 31.5` (`ruleScallop: null`).
  - **Tray open:** The single continuous 1px gray path steps down around the drop-down tray (`x = 371` to `739`, down to `y = 63.5`, and back up at `x = 739` to `y = 31.5`), outlining the tray and tracking its slide animation frame-by-frame without cutting across it.

**Verified once each:**
- Tray closed: straight 1px gray rule at `y = 31.5`, `ruleScallop: null`.
- Tray open (`Super+D` then `Q` / hover): rule scallops cleanly around the drop-down tray (`ruleScallop: [371, 64, 739]`).
- Tray closed again: rule returns to straight (`ruleScallop: null`).
- Bar 32px black, `reserved: [0, 32, 0, 0]`, no config or QML errors, idle restored (`"enabled": true, "stayAwake": false`).

**For James to check by eye:**
- Does the 1px neutral gray hairline (`bar.rule-gray = 0.24` / `#3D3D3D`) read at the right weight against the black bar?
- Does the scallop step down and outline the drop-down tray cleanly when it opens and closes?

**Backup:** `~/.local/state/omarchy-launcher-backups/20261201-070900-gray-rule-scalloped`
