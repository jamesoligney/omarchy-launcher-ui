# Fullscreen — Keep Notch Reserve, Lose the Border Brief

Status: Build brief. James said go, 2026-12-01.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/notch-top-reserve-report.md if that stage has landed — check git log first, and say in the report which notch-reserve state you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-01

- **Keep the reserve, lose the border.**
- The notch is physical dead pixels, 32px tall, 190px wide (x 769–959, centre 864). It cannot be overtaken — video under it would be hidden. Keep the top reserve.
- A fullscreen YouTube video should have **no theme accent border around it at all**. That border is a bug, not a feature.

## The change — two points only

### 1. Keep the top 32px reserve in fullscreen

- Any open window has to accommodate the notch. Always a reserve on top.
- Fullscreen windows: top reserve 32px, top edge below the notch, no content hidden behind it.
- Fullscreen gets the bottom space back (bottom bar, 46px, hides cleanly), but NOT the top space.
- Reserves in fullscreen are therefore `[0, 32, 0, 0]` — top 32 for the notch, bottom 0 because the bar is hidden.
- Audit every place that sets reserves / fullscreen geometry, and fix any that set top reserve to 0 or a fullscreen window to y 0 / full height. Report, in one line, which files / places you changed, and which were already correct.

### 2. Lose the border in fullscreen

- **Remove the theme accent border from fullscreen windows entirely.**
- The border is the active-window border effect (`hypr-shiny-border` / `border-fx.lua`, effect "shiny", `shimmer=true`, `shimmer_hz 0.45`, `active_only=true`, Redline active border). It is leaking into fullscreen, and it must be suppressed there — not dimmed, not made thinner, removed.
- This applies to any fullscreen window, not just YouTube — a fullscreen YouTube video in Helium is the test case James reported, but the rule is fullscreen = no border.
- Non-fullscreen focused windows keep their border exactly as they are now. Do NOT remove the border from normal windows, do NOT change the border effect, colour, or shimmer for normal windows in this stage.
- If the border cannot be suppressed per-window in fullscreen without touching the normal-window border, say so in the report in one line, and do the smallest change that removes it in fullscreen only.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at a fullscreen YouTube video only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, `border-fx.lua`, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/fullscreen-keep-reserve-lose-border-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn Voltage** — check it there, do NOT switch themes in this stage.
- Verify live, once each: a fullscreen YouTube video in Helium — top edge below the notch, no content under the notch, no theme accent border around the video, bottom bar hidden, no QML / config errors. Also verify once: a normal focused window still has its border.
- Report (short): which files were changed, what was verified once each, and what James should check by eye (fullscreen YouTube: no border? notch clear?).

## Out of scope — explicitly

- Do NOT change the right ear. No nudge up, no size / font / opacity change to time, battery, or weather.
- Do NOT change the left ear, centre workspaces, or their positions / sizes.
- Do NOT change the bar depth (46), bottom reserve (46 in normal mode), or the bottom bar itself.
- Do NOT change the border effect for normal, non-fullscreen windows.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT add a background, border, pill, or centre black back to the bar.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer on the bar.
