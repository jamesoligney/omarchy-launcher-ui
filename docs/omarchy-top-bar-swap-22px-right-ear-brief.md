# Top Bar — Swap Left Ear, Right Ear to 22px Brief

Status: Build brief. James said go, 2026-12-02.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-swooping-scallop-report.md if that stage has landed, otherwise docs/reports/top-bar-34px-sweeping-scallop-report.md (commit `c281551`) — check git log first, and say in the report which state you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-02

- **Two changes only, in this stage.**

### 1. Swap the left ear

- **Workspaces and the tray swap places.**
- **Tray goes far left** — the tray island is now the leftmost thing on the bar.
- **Workspaces move to the right side of the left ear** — workspaces hug the right side of that left ear, instead of being far left.
- Tray contents unchanged: primary out Wi-Fi (N), Bluetooth (T), sound, mic (M), in that order. Hidden icons in the sliding tray unchanged: Superwhisper, Omapop, FX, scratchpad, Matrix Screens, Monitor, Tricky Tiles, Lock Explorer, jimmy.menu, agents / AI mark A, Stay Awake, Silence, SetReminder, Locus.
- Sliding tray opens on hover or Super+D then Q, as before. Its drop-down now drops from the far-left tray island — it must still track the tray island's position, and its swooping scallop must follow it. The tray island is now far left, so it does not move with the workspaces island — the workspaces island is now to its right.
- Workspaces: chips 28 wide, 2px gap, row width `30n−2`, click → focus, leader Super+D then 1–9 unchanged. Workspaces now hug the right side of the left ear — their right edge is anchored, not their left edge, so the island grows leftward as workspaces are added, not rightward.
- The left ear is still two distinct islands, separated, to accommodate movement in either — only their order has swapped.

### 2. Right ear elements go to 22px height, directly centred vertically

- **Right ear elements — time, battery, weather — go to 22px height.**
- **Directly centred vertically in the bar space.**
- Bar is 34px deep, so 22px elements centred = **(34 − 22) / 2 = 6px padding above, 6px below.**
- Time / battery: was 40px SF Compact Display Black at 30%, ink 27px. Now ink 22px. Reduce the font size / glyph size to give 22px ink, keep the same font (SF Compact Display Black), same 30% opacity, same order, same equidistant spanning of the full right ear width (clock at left edge, weather at right edge, battery in the middle, equal gaps).
- Weather: was visible art 27px. Now visible art 22px, centred vertically, same Figma preferred / custom fallback, same art cut-off 30% in `WeatherIcons.js` `svgArt`.
- Left ear elements and workspace chips stay at 27px, as they were — this change is right ear only. Do NOT shrink the left ear to 22px.
- Gray rule stays at y=33.5, 1px, `#3D3D3D`, across the full width when the tray is closed, swooping scallop when the tray is open, as before.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-swap-22px-right-ear-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Bar stays: 34px black, reserves `[0, 34, 0, 0]`, gray rule at y=33.5.
- Verify live, once each: (1) tray far left, workspaces hugging the right side of the left ear; (2) add / remove a workspace, workspaces island grows leftward, tray island does not move; (3) right ear elements 22px, directly centred vertically, 6px above / 6px below; (4) sliding tray still opens on hover and Super+D Q, swooping scallop follows the far-left tray; (5) no QML errors.
- Report (short): measured right-ear heights, left-ear positions, what was verified once each, and what James should check by eye (does the swap read right? do the 22px right-ear elements read right?).

## Out of scope — explicitly

- Do NOT change the bar depth (34), colour (black), reserves, or rule y (33.5).
- Do NOT change the left-ear element sizes (27px).
- Do NOT change the tray contents, or the tray open / close behaviour.
- Do NOT change the weather icons, their mapping, or the weather data fix, except for the 22px art height.
- Do NOT change the float centre or float size.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, or shadow to the bar or the tray, other than the 1px gray rule itself.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
