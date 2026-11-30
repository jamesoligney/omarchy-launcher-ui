# Quick Tiles to Left Ear + Right Ear 40px Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## Part 1 — Quick tiles move to the left ear, Q group expands

### The problem (James, 2026-11-30)

The quick tile icons that pop out from the clock need to be smaller — right now they're bumping up against the left edge of the ear.

### The change

1. **Move the quick tiles to the end of the menubar icons on the left ear.** They no longer pop out from the clock / right ear. They live at the end of the left ear bottom row, with the other secondary icons, at the same size as those icons (not the larger pop-out size).
2. **Locus icon swap.** Drop the current Locus icon in the menubar in favour of the quick-tile Locus icon, which is more recognizable. That quick-tile Locus icon comes over with the other quick tiles. Locus runs automatically (settings panel, set to run automatically) and James rarely touches it — it does **not** get its own Super+D letter.
3. **Expand Super+D, Q.** Q is the group shortcut, as now, navigated by arrow keys, Enter to open / toggle, Esc to close. Expand Q to include **all** of the icons that might be touched on a regular basis but not frequently — for now, put them all in there and see how it feels. That is:
   - The quick tiles that were popping out of the clock: Stay Awake, Silence Notifications, SetReminder, Locus (quick-tile icon)
   - Plus the other icons already at the end of the left ear bottom row: audio, Superwhisper, Omapop, FX, scratchpad, Matrix Screens, Monitor, Tricky Tiles, jimmy.menu launcher icon
   - **Except** the ones that already have their own Super+D letter: Wi-Fi (N), Bluetooth (T), mic (M), agents (A), time (C), battery (B), workspaces (1–9). Those keep their own letters and are not duplicated in Q.
   - Some of these James never touches — they stay in Q for now. In time he may decide to move them to their own section. Do not move them to a separate section in this stage.
4. **No individual letters for the Q tiles.** Do not assign a separate Super+D letter to each quick tile. Q + arrow keys is the way to reach them. Locus does not get L.

## Part 2 — Right ear: clock and battery at 40px, 30% opacity

James, 2026-11-30: once the quick tiles are moved, bump the clock and battery percentage fonts even more.

- **Install SF Compact Display Black** from `~/Downloads/` to `~/.local/share/fonts/`, `fc-cache`, verify it is visible. Do not put the font file in the repo (Apple licensed).
- **Clock and battery percentage: 40px SF Compact Display Black, at 30% opacity.** This supersedes the earlier 32px / 60% numbers. James: go to 40, drop the opacity to 50%, actually go even farther, down to 30% and see what it looks like — if they're so large and chunky, they'll still be quite visible.
- **Weather dealt with separately, later.** Do not change the weather in this stage. James wants to build that out more somehow, we have so much more room for it now.
- **Everything else stays Medium, no bold.** The "no bold anywhere" lock still stands everywhere except this right-ear change.

## Build checklist (standing rules)

- **Minimum testing only.** Open once, type once / click once, Esc once, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the centre black. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/quick-tiles-left-ear-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Audit first: read live `jimmy.bar/Bar.qml`, `shell.json` layout, `bindings.lua` leader keys, and the current quick-tiles / pop-out code. State in the report where the quick tiles lived, where they live now, and what the Q group contains (list it).
- Check the left ear bottom row still fits at the new size, with the quick tiles added at the end. Report the actual row width vs the 717px room. Do not trim, reorder, or remove anything else in this stage.
- Check the right ear still fits at 40px Black: report the actual right-ear width and whether time / battery / weather still centre in the right ear.
- Verify live on Afterburn Redline and on Afterburn default, then restore Redline.
- Verify live, once each: Super+D, Q opens the group, arrows move through it, Enter opens / toggles, Esc closes; Super+D, N / T / M / A / C / B still work; Locus icon is the quick-tile one; bar 75px, reserves `[0, 75, 0, 0]`, no QML errors.
- Report (short): what moved, what Q contains, font installed, sizes / opacity, what was verified once each, and what James should check by eye (does Q feel right with everything in it, are clock / battery at 40px / 30% chunky enough / visible enough?).

## Out of scope

- Do not move the never-touched icons to their own section yet — that is a later decision.
- Do not give Locus or any other Q tile its own Super+D letter.
- Do not change the weather.
- Do not make anything else bold / Black.
- Do not change the float default, inheritance, Super+L / Super+T, Super+Space (oma-cast), Alt+Space (Vicinae), or the emoji / clipboard pickers.
- No frame, no hull, no bevel, no molding, no hard line.
