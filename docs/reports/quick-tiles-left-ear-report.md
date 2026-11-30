# Quick Tiles to Left Ear + Right Ear 40px Report (2026-11-30)

Built from `docs/omarchy-bar-refined-brief.md` plus `docs/omarchy-quick-tiles-left-ear-brief.md`.

## What changed

- **Quick tiles moved to left ear:** Quick tiles no longer pop out from the clock in the right ear; the hover trigger and right pop-out strip were removed. They now live permanently at the end of the left ear bottom row at standard secondary icon size (16px glyph, 27px height).
- **Locus icon swap:** The stock arc icon was removed from the menubar inventory (hosted invisibly under `statusHostIds` so its panel stays adopted and drops from the left ear). Locus is now represented with the recognizable quick-tile icon (`󱖔` / `\udb81\udd94`) among the quick tiles.
- **Q group expanded (Super+D, Q):** Navigated with Left/Right arrows, Enter opens/toggles, Esc closes.
  - Contains: audio (`omarchy.audio`), Superwhisper (`superwhisper.panel`), Omapop (`io.github.jondkinney.omapop`), FX (`omarchy-fx`), scratchpad (`acooper.scratchpad`), Matrix Screens (`io.github.whiskeytangofussell.matrixscreens`), Monitor (`omarchy.monitor`), Tricky Tiles (`io.github.denonmaryland.tricky-tiles`), Menu (`jimmy.menu`), Stay Awake (`stay`), Silence Notifications (`silence`), SetReminder (`reminder`), Locus (`locus`).
  - Excluded (retaining their individual leader keys): Wi-Fi (N), Bluetooth (T), Mic (M), Agents (A), Time (C), Battery (B), Workspaces (1–9).
- **Right ear at 40px Black, 30% opacity:**
  - `SF Compact Display Black.ttf` installed in `~/.local/share/fonts/` (weight 900 / fc weight 210).
  - `shell.toml` `[primary]`: `text-size = 40` (was 32), `alpha = 0.30` (was 0.60), `weight = 900`.
  - Weather glyph untouched (28px); everything else stays Medium.

## Geometry and fit

- **Left ear bottom row:** Width is **449 px** in **709 px** room (260 px spare). No items trimmed or reordered.
- **Right ear:** Total width is ~**335 px**, centered at x 1343 (spans ~1175 to 1510). Sits >220 px clear of the notch (951) and >218 px clear of the screen edge (1728). Time, battery, and weather remain cleanly centered with no clipping.

## Verification (once each)

| Check | Result |
|---|---|
| `Super+D, Q` | Opens group focus at Stay Awake; Left/Right arrows cycle items with accent highlight outline; Enter executes/toggles; Esc closes |
| Leader keys | `N`, `T`, `M`, `A`, `C`, `B`, `W` all work |
| Locus | Displays quick-tile icon (`󱖔`), opens Locus settings panel on Enter/click |
| Geometry / reserves | Bar 75px, `reserved: 0 75 0 0`, scale 2 |
| Health | `hyprctl configerrors` clean; no QML errors |
| Themes | Tested on Afterburn Redline and Afterburn default; **Afterburn Redline restored** |

## What to judge by eye

- Does the Q group feel right with all occasional-use icons together in one keyboard sequence?
- Are the clock and battery percentage at 40px / 30% opacity chunky and visible enough on your wallpaper?

## Backup and build protocol

- **Backup:** `~/.local/state/omarchy-launcher-backups/quick-tiles-left-ear-20261130-091948` (mode 700, local only).
- **Protocol:** Backlight held at build start, stay-awake active; idle allowed and backlight released at build end (`"enabled": true, "stayAwake": false` verified). Reloaded via single `omarchy restart shell`.
