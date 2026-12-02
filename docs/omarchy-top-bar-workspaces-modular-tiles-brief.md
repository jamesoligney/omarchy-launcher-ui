# Top Bar — Workspaces Modular Tiles, Numbers Back to Previous Size Brief

Status: Build brief. James said go, 2026-12-02.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-swap-22px-right-ear-report.md (commit `098702c`) and docs/reports/top-bar-swooping-scallop-report.md (commit `a6a942e`, the stage before the swap) — check git log first, and say in the report which state you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-02

- **Everything on the left ear was not to change size in the swap stage. James was clear about that, and the swap stage changed the workspaces size anyway. Fix that first.**
- **Workspaces should look more modular, for lack of a better word.**
- **Numbers don't need to be nearly as big as they are, they can go back to the previous size — the size before the previous swap stage (`098702c`).**

## The change — two points only

### 1. Numbers back to the previous size

- **Revert the workspace numbers to the size they were before the swap stage (`098702c`).**
- Before the swap, chips were 28×27, numbers were the previous size — read that size live from the pre-swap state (`a6a942e`, swooping-scallop stage), do NOT guess it, do NOT keep the enlarged size from `098702c`.
- Left ear elements stay at 27px, as they were before the swap. This change is numbers only, back to previous.
- Right ear stays at 22px, as built in `098702c` — do NOT revert the right ear.

### 2. Workspaces as modular tiles

- **Each workspace is an individual tile.**
- **Tiles either connect to each other, or are simply adjacent to each other** — no big gap, no big spacing between them. They sit together as a row of tiles.
- **Perhaps they can actually be the shape / dimension of the workspace itself** — a tile is a little miniature of a workspace, not just a number in a pill. Use the workspace's own shape / dimension as the tile shape, as far as that reads at 27px.
- **They should feel like a unified system** — the tiles together read as one system, not a row of separate buttons. Connected or adjacent, same size, same style, one row.
- Workspaces stay hugging the right side of the left ear, right edge anchored, growing leftward as workspaces are added, as built in `098702c`. Tray stays far left, as built in `098702c`.
- Click → focus workspace, leader Super+D then 1–9 unchanged.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-workspaces-modular-tiles-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Bar stays: 34px black, reserves `[0, 34, 0, 0]`, gray rule at y=33.5, swooping scallop, right ear 22px centred (6px above / below).
- Verify live, once each: (1) workspace numbers are back to the pre-swap size — measure them and report the size; (2) workspaces read as modular tiles, connected or adjacent, unified; (3) tray far left, workspaces hugging the right side of the left ear, unchanged in position; (4) no QML errors.
- Report (short): number size before / after, tile shape used, what was verified once each, and what James should check by eye (do the numbers read at the previous size? do the tiles feel modular and unified?).

## Out of scope — explicitly

- Do NOT change the right ear (22px, centred, equidistant spanning).
- Do NOT change the bar depth (34), colour (black), reserves, or rule y (33.5).
- Do NOT change the tray contents, anchor, or open / close behaviour.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float centre or float size.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, or shadow to the bar or the tray, other than the 1px gray rule itself.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
