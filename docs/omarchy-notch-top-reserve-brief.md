# Notch Top Reserve — Always, Including Fullscreen Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## The problem — this brief is ONLY about the notch on top

- The notch is physical dead pixels at the top of the screen, 32px tall, 190px wide (x 769–959, centre 864, measured 2026-11-27 by James with jimmy.notch-ruler).
- **Any open window has to accommodate the notch. Always a reserve on top.**
- That includes fullscreen windows. When a window goes fullscreen, there still has to be a reserve on the top for the notch. Fullscreen does NOT go under the notch.
- This brief is ONLY about that top reserve. Do NOT change the right ear, do NOT nudge anything up, do NOT change time / battery / weather, do NOT change the left ear or centre workspaces.

## The change — top reserve 32px, always

1. **Top reserve is 32px, always, in every mode.**
   - Normal tiled / floating / scrolling windows: top reserve 32.
   - Fullscreen windows: top reserve 32 — the window's top edge sits below the notch, content is never hidden behind it.
   - Any other mode, special workspace, or fullscreen toggle: top reserve 32.
2. **Audit every place that sets reserves / fullscreen geometry, and fix it to 32 on top.**
   - Check `monitors.lua`, `shell.toml`, `shell.json`, `jimmy.bar`, and any fullscreen / float-default / workspace-mode code that sets a top reserve or a fullscreen rectangle.
   - If any of those sets top reserve to 0, or sets a fullscreen window to y 0 / full height, change it to top 32.
   - Report, in one line, which files / places you changed, and which were already correct.
3. **Bottom bar is untouched in this stage.**
   - Bottom bar depth stays 46, bottom reserve stays 46, reserves are `[0, 32, 0, 46]`.
   - Bottom bar hides cleanly in fullscreen, no flicker, no peeking through — that part is unchanged, except the top reserve above.
   - Fullscreen windows get the bottom space back (bar hidden), but NOT the top space (notch reserve stays).
4. **Verify live, once each.**
   - Open a normal window: top edge below the notch, no content under it.
   - Open a fullscreen window (e.g. YouTube in Helium, or Super+F / fullscreen toggle): top edge still below the notch, no content under it, bottom bar hidden.
   - Do NOT test with a dozen windows or screenshot loops. Once each, then stop.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at a fullscreen window's top edge only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/notch-top-reserve-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn Voltage** — check it there, do NOT switch themes in this stage.
- Verify live, once each: normal window top below notch, fullscreen window top below notch, bottom bar hidden in fullscreen, reserves `[0, 32, 0, 46]`, no QML errors.
- Report (short): which files were changed to enforce top 32, what was verified once each, and what James should check by eye (does any window, fullscreen or not, go under the notch?).

## Out of scope — explicitly

- Do NOT change the right ear. No nudge up, no nudge down, no size / font / opacity change to time, battery, or weather.
- Do NOT change the left ear, centre workspaces, or their positions / sizes.
- Do NOT change the bar depth (46), bottom reserve (46), or the bottom bar itself.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT add a background, border, pill, or centre black back.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
