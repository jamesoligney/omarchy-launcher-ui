# Neutral Glass Ears Report (2026-11-30)

Built from `docs/omarchy-bar-refined-brief.md` plus `docs/omarchy-neutral-glass-ears-brief.md`.

## What changed

- **Accent tint removed from ear fill:** Dropped `Qt.tint(background, accent @ 0.22)` completely from the ears. No 1px border, no edge, and no accent line on the curved valley edges.
- **Side-by-side neutral comparison:**
  - **Left ear:** Glassy white (`rgba(1, 1, 1, 0.70)`).
  - **Right ear:** Glassy black (`rgba(0, 0, 0, 0.70)`).
  - Both retain Hyprland window/wallpaper blur behind the layer (`ignore_alpha = 0.2`, `blur = true`), maintaining a genuine see-through glass feel rather than flat opacity.
- **Centre island:** Untouched solid black down to notch bottom (y 32) smoothly fading to clear by the bottom of the bar, with workspaces legible inside the valley.
- **Internal accents preserved:** Accent colors remain active only where they convey state (active workspace chip, battery charging sparks, 40px Black labels, lit status toggles).

## Verification (once each)

| Check | Result |
|---|---|
| Left ear | Transparent white glass (alpha 0.70) with backdrop blur, no border |
| Right ear | Transparent black glass (alpha 0.70) with backdrop blur, no border |
| Centre notch | Solid black fade to clear unchanged; workspaces legible |
| Bar geometry | 75px depth, `reserved: 0 75 0 0`, scale 2 |
| Health | `hyprctl configerrors` clean; no QML errors |
| Themes | Tested on Afterburn default and Afterburn Redline; **Afterburn Redline restored** |

## What to judge by eye

- Which ear reads better on your screen and wallpaper: **glassy white** (left) or **glassy black** (right)?
- Does the 0.70 glass alpha with blur still convey depth without the accent tint?

## Backup and build protocol

- **Backup:** `~/.local/state/omarchy-launcher-backups/neutral-glass-ears-20261130-103102` (mode 700, local only).
- **Protocol:** Backlight held at start, stay-awake active; idle allowed and backlight released at build end (`"enabled": true, "stayAwake": false` confirmed). Reloaded via single `omarchy restart shell`.
