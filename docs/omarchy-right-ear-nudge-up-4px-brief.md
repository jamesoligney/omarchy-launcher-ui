# Right Ear — Nudge Up 4px Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/right-ear-equal-heights-report.md (commit `b47e720`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided

- Right ear equal-heights stage (`b47e720`) measured time / battery at exactly 9.5px above / 9.5px below, weather visible art at 27px, centred, bar depth 46, reserves `[0, 32, 0, 46]`.
- James's eye says it does not look equal, even though the measurement says it is. He is taking the agent's word on the measurement, and now wants a look test.
- **Nudge the whole right ear up 4px together — time, battery, and weather, all three.**
- James, 2026-11-30: "let's go with four." 4px, not 3px — 3px would be borderline invisible at 46px deep, 4px will actually be seen, and if it is too much we can pull it back to 3 or 2 later. Go big, then pull back, do not creep 1px at a time.

## The change — right ear up 4px, together

1. **Move the entire right ear up 4px, as a group.**
   - Time, battery %, and weather all move up 4px together, keeping their relative alignment to each other exactly as they are now.
   - Do NOT move only the weather, do NOT move only the time / battery. Whole ear, together.
2. **This is a look test, not a measurement test.**
   - Time / battery will no longer be 9.5 / 9.5 after this move — they will be about 5.5 above / 13.5 below. That is expected and accepted for this test. Do NOT re-centre them, do NOT change the bar depth to re-equalise the padding, do NOT try to "fix" the unequal padding in this stage.
   - The cloud already measures 8 above / 10.5 below on its own — it sits about a pixel high. Moving the whole ear up 4px will move it further up. That is the test James wants to see by eye.
3. **Nothing else changes.**
   - Bar depth stays 46. Reserves stay `[0, 32, 0, 46]`. Top reserve stays 32 (notch).
   - Left island and centre workspaces do NOT move in this stage.
   - Time / battery font, size, opacity (40px Black, 30%) unchanged. Weather icon size, mapping, data fix unchanged. No background, no border.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the right ear only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/right-ear-nudge-up-4px-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn Voltage** — check it there, do NOT switch themes in this stage.
- Verify live, once each: right ear moved up 4px as a group, time / battery / weather relative alignment unchanged, bar depth still 46, reserves still `[0, 32, 0, 46]`, no background, no border, no QML errors.
- Report (short): what was moved, by how much, what was verified once each, and what James should check by eye (does the right ear read better up 4px, or too high now?).

## Out of scope

- Do NOT re-centre the right ear, do NOT change the bar depth, do NOT change the top / bottom reserves.
- Do NOT move the left island or centre workspaces.
- Do NOT change time / battery / weather sizes, fonts, opacity, mapping, or data fix.
- Do NOT add a background, border, pill, or centre black back.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
