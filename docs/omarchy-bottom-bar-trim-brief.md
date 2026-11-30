# Bottom Bar — Trim 5px Top and Bottom Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/bottom-bar-report.md — check git log first, and say in the report which bottom-bar commit you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided

- Bottom bar works. James, 2026-11-30: "Wow, it just works. That's exciting."
- There is still a little extra padding, especially on the right ear. The large elements need some breathing room, but James wants a little less padding yet.
- **Trim 5px from the top of the bar, and 5px from the bottom of the bar — 10px total off the bar depth.**
- This is a trim, not a redesign. Do not change anything else in this stage.

## The change — trim the depth by 10px

1. **Reduce the bottom bar depth by 10px total: 5px off the top, 5px off the bottom.**
   - The elements themselves do NOT change size — time / battery stay 40px Black at 30%, weather stays 72px Figma / 28px fallback, left icons and workspace chips stay as they are.
   - The islands stay on the same horizontal level, centred in the new, shallower bar.
   - Bottom reserve reduces by the same 10px. Top reserve stays **32px** (notch height) — do NOT change the top reserve in this stage.
2. **Check the right ear first.** James flagged the right ear especially. After the trim, the time / battery / weather should still have breathing room, just less of it. If 5px top + 5px bottom is too tight for the weather's 72px box (visible artwork ~48px), say so in the report in one line, and ship the trim as briefed anyway — James will judge by eye, do not silently keep extra padding.
3. **Recompute what depends on depth, once.** Float centre (1100×619, centred on the usable area above the bottom bar) must be recomputed for the new depth. Windows must end above the new, shallower bottom bar, with no dead gap and no overlap. Fullscreen must still hide the bar cleanly.
4. **No background, no border.** This stage keeps the no-background bar. Do not add any background, border, pill, or centre black back.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the bottom bar / right ear only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/bottom-bar-trim-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Verify live on Afterburn Redline, once each: bar depth is 10px less than before, top reserve still 32, bottom reserve = new depth, windows end above the bar, float centre recomputed, right ear still reads with breathing room, no background, no border, no QML errors.
- Report (short): old depth → new depth, what was verified once each, and what James should check by eye (is the padding right now, especially on the right ear, or still too much / too tight?).

## Out of scope

- Do NOT resize time / battery / weather, left icons, or workspace chips in this stage.
- Do NOT move the bar, do NOT change the top reserve (32px), do NOT change the left / centre / right positions.
- Do NOT change the weather icons, their mapping, or the weather data fix in this stage.
- Do NOT add a background, border, pill, or centre black back.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
