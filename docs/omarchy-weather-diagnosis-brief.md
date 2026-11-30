# Weather Icons — Diagnosis First Brief

Status: Diagnosis only, DO NOT BUILD yet. James said go, 2026-11-30.
James stopped the previous agent (Argon in OpenCode) mid-stage, rebooted, and is now back on Omarchy with **no weather icon at all** on the bar. We do not know where Argon left off.

Your job in this stage is only to find out what state the system is in, report it short, and say what the next build step should be. Do NOT change any code, do NOT install fonts, do NOT restart the shell unless a read-only check needs it.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what you found in a few lines, what is broken / half-done, what is still intact, what the next step should be, commit hash if you commit the report. No pixel tables, no full checklist, no undo essay. We can always go back and query as necessary.

## Interrogate, in this order

1. **Git state in the repo** (`/home/jimmy/orca/projects/omarchy-launcher-ui`):
   - `git log --oneline -10` — what is the last commit? Is there a figma-weather commit?
   - `git status` — are there uncommitted changes? What files?
   - Is there a `docs/reports/figma-weather-first-three-report.md`? If yes, read it and quote its hash / conclusion in one line. If no, say so.
2. **Weather icons on disk:**
   - List `~/Downloads/weather-icons/` and any `weather-icons` folder in the repo / project folder, with exact filenames.
   - Are the three SVGs (expected sunny / cloudy / rain) there? Are they in the plugin yet, or only in Downloads?
   - Is there a new SVG / image file under `jimmy.bar/` or `jimmy.shared/` that Argon added?
3. **Bar code state:**
   - Read `jimmy.bar/Bar.qml` weather section and `jimmy.shared/WeatherIcons.js` (or wherever the weather icon is rendered).
   - Is the weather icon code pointing at the old custom filled set, at a new SVG, at a missing file, or commented out / broken? Say which, in one line.
   - Check for QML errors: `omarchy-shell` log / recent errors, `hyprctl configerrors`. Do NOT restart the shell to check this.
4. **Live bar state, once only:**
   - Bar 75px, reserves `[0, 75, 0, 0]`? Time / battery still showing? Weather slot — empty, broken glyph, or missing entirely?
   - Check once, by code / log, not by taking a dozen screenshots. **No screenshots of the Workspace tray, no screenshot loops.** One look at the weather slot only, if you must, then stop.
5. **Backup state:**
   - What is the last local backup in `~/.local/state/omarchy-launcher-backups/`? Is there a backup from the Argon run? Name it, with timestamp. Do NOT make a new backup in this diagnosis stage unless you find uncommitted changes that need saving first — if so, say so in the report and do a mode-700 local backup only.

## Deliverable

- Write a short report to `docs/reports/weather-diagnosis-report.md`, commit, push, hash only.
- Report must answer, in plain lines:
  - What did Argon actually change, and what did it leave half-done?
  - Why is there no weather icon at all now? (missing file, broken path, code pointing nowhere, shell error, or something else — say what the evidence shows, do not guess)
  - Is the old custom filled set still intact and restorable in one step, or is it broken too?
  - What should the next build brief say? (resume Argon's work, roll back to the last good commit, or start clean with the three SVGs?)
- Do NOT propose a full rebuild in this report. Diagnosis only.

## Standing rules

- **Minimum testing only.** Read, check once, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended.
- **Minimum reporting only** — see top.
- No screenshots of the Workspace tray. No screenshot loops at all — one look at the weather slot only, if needed.
- Do NOT change code, do NOT restart the shell, do NOT `omarchy refresh shell`, do NOT combine commands.
- Theme-aware, no hardcoded palette except centre black. Efficient, clean, light code.
- Build start / end idle + backlight rules apply only if you actually build — this is diagnosis only, so do not touch idle / backlight.
