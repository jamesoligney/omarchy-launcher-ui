# Top Bar Back — 32px Black, Workspaces Far Left, Sliding Tray Brief

Status: Build brief. James said go, 2026-12-01.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/right-ear-equal-heights-report.md (commit `b47e720`) and docs/reports/bottom-bar-report.md — check git log first, and say in the report which bottom-bar state you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-01

- **Move the menu bar back up to the top.** Since a 32px reserve has to be kept up top anyway for the notch, the bottom bar loses its main advantage — that top space is dead either way, so the bar goes back into it.
- **Top bar is 32px deep, black, permanent 32px black reserve across the top.**
- **Elements fit precisely in that space.** Clock / battery ink is 27px tall (measured `b47e720`, 40px SF Compact Display Black at 30%, ink 27, 9.5 above / 9.5 below in the old 46px bar). In a 32px bar that is 2.5px padding above and 2.5px below, centred. That is the minimum practical padding — enough to avoid clipping / crowding, no more.
- **Right ear stays just as it is.** Time, battery, weather, same size, same place, on the right.
- **Left side becomes two distinct islands, separated, to accommodate movement in either.**
  - Far left island: **workspaces**
  - Next island, to its right: **tray**
- **Tray icons mostly hidden in a sliding tray.** Keep only the primary out: **Wi-Fi, Bluetooth, sound, mic.**
- **Sliding tray opens on hover, or leader key Super+D then Q.**

## The change — top bar, 32px black

### 1. Move the bar to the top, 32px, black

- Bar depth **32px**, reserves **`[0, 32, 0, 0]`** — top 32 for the bar / notch, bottom 0 (no bottom bar anymore).
- **Top bar is black.** Permanent 32px black reserve across the top. This is a black bar, not no-background, not glass, not tinted. The notch sits in black, so it is hidden.
- Elements are 27px, centred in the 32px bar, 2.5px padding above and below. Re-measure live, once, to confirm clock / battery / weather art are still 27px, and report the measured heights in one line. If any element is not 27px, set it to 27px in this stage, except as noted in §2 / §3.
- Windows start below the bar (y 32, with the usual small gutter) and end at the bottom of the screen (y 1117). No bottom reserve.
- Floating default (1100×619, centred on the floating workspace) must be recomputed for the new usable area — centre it in the space below the top bar, not in the old bottom-bar geometry. Report the new centre.

### 2. Right ear stays just as it is

- Time, battery, weather — same size, same order, same place on the right.
- Time / battery: 40px SF Compact Display Black at 30%, ink 27px.
- Weather: visible art 27px, centred, Figma preferred / custom fallback, art cut-off 30% in `WeatherIcons.js` `svgArt`.
- **Right-ear nudge up 4px brief is superseded — do NOT build it.** The right ear stays as it was in `b47e720`, centred in the 32px bar, 2.5px padding. Do not nudge it up.
- Right-ear design work separately, later, is still pending — do not do it in this stage.

### 3. Left side — two distinct islands

- **Far left island: workspaces.** Workspaces on the far left island, leftmost thing on the bar. Chips 28 wide, 2px gap, row width `30n−2`, centred in the island, centred vertically in the 32px bar. Click → focus workspace, leader Super+D then 1–9 unchanged.
- **Next island: tray.** To the right of the workspaces island, separated by a gap, so either island can move on its own without touching the other. Do not join them into one long island.
- **Primary tray icons out, visible all the time:** Wi-Fi (N), Bluetooth (T), sound / audio, mic (M). Four icons, in that order, centred vertically in the 32px bar. Keep their leader keys N / T / M exactly as they are. Sound has no leader key — keep it that way unless the Q group already covers it.
- **All other tray icons hidden in a sliding tray:** Locus, Superwhisper, Omapop, FX, scratchpad, Matrix Screens, Monitor, Tricky Tiles, jimmy.menu launcher icon, agents / AI mark. They are NOT visible on the bar at rest. They live in a sliding tray that opens from the tray island.
- **Sliding tray opens on hover, or leader key Super+D then Q.** Hover over the tray island slides the tray out; Super+D then Q opens it by keyboard, arrow keys to navigate, Enter to open / toggle, Esc to close. The Q group is the existing catch-all group — keep its contents as they were, plus the hidden tray icons if they were not already in Q.
- The sliding tray itself: no background? No — this is a black top bar, so the tray should be black as well, matching the bar, with the same elements, same size, no border. It slides out below the bar, growing downward, not upward. It closes on Esc, on hover-out, or on selecting an item.

### 4. Fullscreen — keep the rule from the last brief

- **YouTube video fullscreen:** 0,0, full screen, no reserve, no border.
- **Window just maximized / fullscreen with tabs:** keep the reserve, top 32px, split fullscreen, no border.
- Normal windows: reserves `[0, 32, 0, 0]`, top 32 for the bar / notch.
- Border gone in fullscreen (both kinds), normal focused windows keep their border.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-32px-black-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn Voltage** — check it there, do NOT switch themes in this stage.
- Verify live, once each: bar 32px black across the top, reserves `[0, 32, 0, 0]`, elements 27px centred with 2.5px padding, right ear unchanged, workspaces far left, tray next with only Wi-Fi / Bluetooth / sound / mic out, sliding tray opens on hover and on Super+D Q, float centre recomputed, fullscreen rule (YouTube 0,0 / maximized keep reserve, both no border), no QML errors.
- Report (short): measured heights, new float centre, what was verified once each, and what James should check by eye (does the 32px black bar read right? are workspaces / tray in the right places? does the sliding tray open / close cleanly?).

## Out of scope — explicitly

- Do NOT build the right-ear nudge up 4px. That brief is superseded.
- Do NOT change the right-ear design in this stage. James will do more design work on the right ear separately, later.
- Do NOT change the weather icons, their mapping, or the weather data fix in this stage.
- Do NOT add a background, border, pill, or centre black back to the *elements* — the bar itself is black, the elements sit on black, no border on the bar.
- Do NOT change the float default size (1100×619), only its centre.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
