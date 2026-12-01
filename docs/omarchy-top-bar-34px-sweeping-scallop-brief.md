# Top Bar — 34px Bar, Sweeping Rounded Scallop Brief

Status: Build brief. James said go, 2026-12-01.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-gray-rule-scalloped-report.md (commit `cd23f44`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-01

- **Bar goes to 34px, not 33px, because the notch is cutting out the centre section of the gray rule.**
- **Scallop becomes sweeping and rounded, 15–20px outside the drop-down tray, curving down to a smooth line below the tray, then curving back up.**

## The change — two points only

### 1. Bar 32px → 34px

- The gray rule in `cd23f44` is at y=31.5, in a 32px bar, with the notch 32px deep. That puts the rule right on the edge of the notch — half of it is in the notch's dead zone, so the centre section disappears behind the notch.
- **Go to 34px total, +2px, not +1px.**
- 33px would put the rule at y=32.5, spanning 32–33, just below the notch with zero clearance — borderline, antialiasing could still clip it.
- **34px puts the rule at y=33.5, spanning 33–34, 1px clear of the notch, fully visible.**
- Bar depth **34px**, reserves **`[0, 34, 0, 0]`**, top bar black, permanent 34px black reserve across the top.
- Elements are still 27px ink, centred in the 34px bar, now **3.5px padding above and below** instead of 2.5px. Still tight, still precise.
- Gray rule: 1px, `#3D3D3D`, `bar.rule-gray = 0.24`, at y=33.5, across the full 1728px width when the tray is closed.
- Windows start below the bar (y 34, with the usual small gutter). Float centre must be recomputed for the new usable area — centre the 1100×619 floating default in the space below the 34px bar, not in the old 32px geometry. Report the new centre.
- Right ear, left ear, tray anchor, and all other geometry stay as they were in `cd23f44` / `c735739`, except for the 2px deeper bar and the scallop below.

### 2. Sweeping scallop, rounded, 15–20px outside the tray

- The current scallop in `cd23f44` is not quite a right angle down — there is a bit of a curve — but James wants it **sweeping, not stepped**.
- **Sweep from 15 to 20 pixels outside the drop-down tray on either side, then curve down to a smooth line below the tray, then curve back up on the other side.**
- That means: the rule starts curving down **15–20px before the left edge of the tray**, sweeps down in a smooth curve to a smooth line below the tray, runs along the bottom of the tray, then sweeps back up in a smooth curve, **15–20px past the right edge of the tray**, back to the bottom of the bar.
- **No square corner on the bottom of the tray.** The bottom edges are rounded — the curve is continuous, no right angles, no sharp corners, no step.
- The scallop follows the tray's outline, tracking its slide animation frame-by-frame, as before — only the shape changes, from a stepped outline to a sweeping curved outline.
- When the tray is closed, the rule is straight at y=33.5, no scallop.
- Gray rule weight and colour unchanged: 1px, `#3D3D3D`.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-34px-sweeping-scallop-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Verify live, once each: (1) bar 34px black, reserves `[0, 34, 0, 0]`, gray rule at y=33.5 fully visible across the centre, not cut by the notch; (2) tray closed — rule straight; (3) tray open — rule sweeps down 15–20px outside the tray, curves to a smooth line below it, curves back up, no square corners; (4) tray closes cleanly, rule returns to straight; (5) no QML errors.
- Report (short): new bar depth, rule y, new float centre, scallop sweep distance used, what was verified once each, and what James should check by eye (is the rule clear of the notch now? does the scallop sweep smoothly with no square corners?).

## Out of scope — explicitly

- Do NOT change the right-ear element sizes, fonts, opacity, or order.
- Do NOT change the tray anchor, tray contents, or tray open / close behaviour.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float size (1100×619), only its centre.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, or shadow to the bar or the tray, other than the 1px gray rule itself.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
