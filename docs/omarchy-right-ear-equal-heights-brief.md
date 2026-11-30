# Right Ear — Equal Heights, Equal Padding Top and Bottom Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/bottom-bar-trim-report.md — check git log first, and say in the report which bottom-bar commit you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has found

- Bottom bar works, and the 5px top / 5px bottom trim was applied, but **the amount of space above and below is not equal**.
- Cause, as James sees it: the weather icon is not the same height as the time and battery percentage, so the three elements cannot centre together, and the padding ends up unequal top vs bottom.
- **Fix: make the weather icon's height equivalent to the time and battery percentage heights, exactly, so everything can be centred and the padding is the exact same amount on the top and the bottom.**

## The change — equal heights, centred, equal padding

1. **Measure the real rendered heights first, live, once each.**
   - Time (40px SF Compact Display Black at 30%) — actual rendered text height, not the font size.
   - Battery % (40px Black at 30%) — actual rendered text height.
   - Weather icon — actual rendered height, both the 72px box and the visible artwork (~48px). Report both numbers, in one line.
   - If time and battery are not the same rendered height as each other, say so — they should be, same font / size / opacity, but verify.
2. **Set the weather icon's height to exactly match the time / battery height.**
   - Scale the weather icon — Figma SVGs at 72px box, and the custom fallback at 28px — so its **rendered / visible height is exactly equal** to the time and battery rendered height. Not approximately, not "about the same" — exactly.
   - Do this by setting the weather icon's rendered height to the measured time / battery height, in the one place that sizes the weather icon, not by patching each icon file separately.
   - The Figma SVGs have ~25–30% filter margin in their viewBoxes, so a 72px box renders ~48px of visible artwork — account for that margin when you set the size, so the **visible** artwork height matches, not just the box height.
   - Keep the gradients, glass look, and aspect ratio intact. Do not stretch, squash, or crop the icon to force the height.
3. **Centre everything on the same horizontal centre, with equal padding top and bottom.**
   - Time, battery %, and weather — all three in the right ear — share one vertical centre, in the middle of the bottom bar.
   - With equal heights, the padding above the elements and the padding below the elements must be **exactly the same amount**. Measure it live, once, and report the top padding and the bottom padding as two numbers — they must match.
   - If the bar depth needs to change to make the padding equal (e.g. the bar is 1–2px too tall / too short after equalising the heights), change the bar depth by the minimum needed to make top = bottom, and report old depth → new depth. Bottom reserve changes by the same amount. Top reserve stays **32px** (notch height) — do NOT change it.
4. **Apply the same centring to the other islands, if they are off.**
   - Left-ear icon row and centre workspace chips should also be centred in the bar, with equal padding top / bottom. If they are already centred after the weather fix, say so in one line and change nothing. If they are off by the same cause, fix them the same way — equal heights / centred — and say what you changed.
   - Do NOT resize the left icons or workspace chips in this stage, except to centre them.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the right ear only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/right-ear-equal-heights-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Verify live on Afterburn Redline, once each: time / battery / weather rendered heights are exactly equal, all three share one vertical centre, top padding = bottom padding (report both numbers), bar depth (old → new, if changed), bottom reserve = new depth, top reserve still 32, no background, no border, no QML errors.
- Report (short): measured heights, what size the weather icon was set to, top padding and bottom padding as two numbers, what was verified once each, and what James should check by eye (is the space above and below exactly equal now, especially on the right ear?).

## Out of scope

- Do NOT change the time / battery font, size, or opacity in this stage. Do NOT change the weather icon design, mapping, or data fix.
- Do NOT move the bar, do NOT change the left / centre / right horizontal positions.
- Do NOT add a background, border, pill, or centre black back.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
