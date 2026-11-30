# Move the Bar to the Bottom — Three Islands, One Level, Minimal Depth Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/no-background-bar-report.md (commit `10b3f00`) and docs/reports/left-ear-one-tier-report.md if that stage has landed — check git log first, and say in the report which left-ear state you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-11-30

- **No-background bar sticks.** No background, no border, no centre black, on any island. James uses light backgrounds less than 1% of the time, and has tried a handful of backgrounds and themes — it reads fine as just elements overlaid on the screen.
- **Move the whole bar to the bottom, on one level.** Left tray icons, centre workspaces, right time / battery / weather — all on the same horizontal level at the bottom. The centre workspaces no longer sit a little lower, because there is no notch at the bottom.
- **Keep three separate islands, not one long island.** Left, centre, right — each sized, moved, and centred on its own. One long island would force them into the same height / alignment / spacing, and a change to one would ripple into the others. With no background there is no visual reason to join them.
- **Depth is driven by the tallest element, plus minimal padding only.** James wants the time / battery / weather kept at their current height, and the bottom bar's depth should just encompass that. Very little padding, so the reserved / unusable space is kept to a minimum.

## The change — measure first, then move

### 1. Measure the real rendered heights first — do not guess from font sizes

- Time / battery are 40px SF Compact Display Black at 30% opacity. Weather is a 72px box, but only ~48px of visible artwork (the Figma SVG viewBoxes include ~25–30% filter margin).
- Measure, live, once each: the actual rendered height of (a) time, (b) battery %, (c) weather visible artwork, and (d) the left-ear icon row, and (e) a workspace chip.
- The bar depth is set by whichever of those is actually tallest on screen, plus minimal padding. Report the measured heights in one line, and the depth you set from them.
- Do NOT set the depth to 75px just because the old top bar was 75px. Do NOT add generous padding. Go with the measured tallest element + a small amount of breathing room — if that is, say, 56px or 60px, ship that, and let James judge by eye.

### 2. Move all three islands to the bottom, same level

- **Left island:** tray icons, one tier, centred in the left space, slightly larger icons (per the left-ear one-tier stage, if that has landed — otherwise build that flattening as part of this stage, and say so in the report). No window title.
- **Centre island:** workspaces, centred on screen centre (864), chips 28 wide, 2px gap, row width `30n−2`. At the bottom they sit on the **same horizontal level** as the left and right islands — not lower, not higher.
- **Right island:** time / battery / weather, kept at their current height / size — time and battery 40px Black at 30%, weather 72px Figma / 28px fallback. Do NOT resize them in this stage. James will do more design work on the right ear separately, later.
- **All three on one level:** the vertical centre of the left row, the workspace chips, and the right-ear time / battery / weather should be the same y-centre, within the bottom bar. Report that centre y.
- **No notch, no centre black, no fade.** The notch, its cut-out, its fade, and its curve are top-screen only. Do not carry any of that to the bottom. The bottom bar has no notch to hide.

### 3. Reserves and window geometry

- Top reserve goes back to **0**. Bottom reserve becomes the new bar depth only — the measured depth from §1, nothing more.
- Windows start at the top of the screen (y 0, with the usual small gutter) and end above the bottom bar. Windows must not sit under the bar, and must not leave a large dead gap above it.
- Floating default (1100×619, centred on the floating workspace) must be recomputed for the new usable area — centre it in the space above the bottom bar, not in the old top-bar geometry. Report the new centre.
- Fullscreen must be absolutely fullscreen — the bar hides cleanly, no flicker, no bar peeking through.
- Leader keys, toasts, panels, and pop-outs: toasts / panels that previously dropped from / centred under the top bar must now drop from / centre under the bottom bar, growing upward from their island, not downward off the screen. Leader Super+D letters stay as they are (N, T, M, A, Q, C, B, W, 1–9), but their positions move with their islands — verify once each that the letters still sit under the right elements.

### 4. What stays

- No background, no border, no centre black, on any island. Elements overlaid on the wallpaper only.
- Left-ear contents / order / leader keys unchanged. Right-ear contents / sizes unchanged. Centre workspace contents unchanged.
- Weather mapping, data fix (Open-Meteo UA, backoff 1 / 2 / 4 min), and Figma-preferred / custom-fallback rule unchanged.
- Float inheritance, Super+L / Super+T, oma-cast, Vicinae, pickers unchanged — except for the recomputed float centre in §3.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the bottom bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/bottom-bar-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Verify live on Afterburn Redline, once each: measured heights, bar depth set from them, top reserve 0, bottom reserve = bar depth, windows start / end correctly, float centre recomputed, fullscreen hides the bar, toasts / panels grow upward from the bottom bar, leader letters under the right elements, no background, no border, no QML errors.
- Report (short): measured heights, depth set, new float centre, what was verified once each, and what James should check by eye (does everything read on one level at the bottom? is the depth tight enough — too much padding, or too tight?).

## Out of scope

- Do NOT change the right-ear design (time / battery / weather sizes, fonts, opacity) in this stage, except as needed to keep them at their current height on the bottom bar. James will do more design work on the right ear separately, later.
- Do NOT change the left-ear icon size / contents, except as already briefed in the left-ear one-tier stage.
- Do NOT change the weather icons, their mapping, or the weather data fix in this stage.
- Do NOT add a background, border, pill, or centre black back.
- Do NOT change the float default size (1100×619), only its centre.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
