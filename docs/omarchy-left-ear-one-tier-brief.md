# Left Ear — One Tier, No Window Title, Centred Icons Slightly Larger Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided

- **No-background bar is confirmed and sticks.** James, 2026-11-30: "It's fine without the background. I rarely use light backgrounds, like almost never, less than 1%. So I've tried a handful of backgrounds and themes, and this is absolutely fine without any background on the menu bar. It's fantastic. I love it. Let's stick with it."
  - Do NOT add a background back in this stage, in any form. No tint, no glass, no border, no centre black.
- **Bottom bar is close, but NOT this stage.** James is very close to moving the whole operation to the bottom of the screen, and at that time everything will be on the same horizontal level. Do NOT move the bar to the bottom in this stage. This stage is top bar only, with the left ear flattened to one tier.

## The change — left ear, one tier

1. **Remove the focused window title.** Delete the window name from the left ear entirely — the top tier that showed the focused window's full title.
   - James: "I don't need that. I know which window I'm in. I never have that many windows on a screen that I'm confused about which window I'm in. And if I work myself into that sort of a practice, I will put that back."
   - Do NOT replace it with an app name, an icon, or a shorter title. Remove it, leave that space empty.
   - The code / binding for showing the title should be removed or disabled cleanly, not left as a hidden empty row that still takes space.
2. **Move the left ear back to one tier.** With the title gone, the left ear is now a single row only — the bottom row of icons that was previously the second tier.
   - That row is: locus, audio, superwhisper.panel, omapop, omarchy-fx, scratchpad, matrixscreens, monitor, tricky-tiles, jimmy.menu launcher icon, then Wi-Fi / Bluetooth / mic / agents status lights. Keep the order, keep the contents, keep the leader keys (N, T, M, A, Q group) exactly as they are.
3. **Centre that row of icons.** The single row should be centred in the left ear — not left-justified, not right-justified against the notch. Centre it in the left ear's space, horizontally.
   - The left ear is the space from the left edge of the screen to the centre / notch area. Centre the row in that space.
4. **Make that row of icons just ever so slightly larger.** Go big first then pull back — do not creep — but this is "ever so slightly", so try a small step up from the current size, report what size was tried, and let James judge by eye. Do NOT make them pop-out size, do NOT make them as large as the right-ear time / battery / weather.
   - Keep the icons themselves the same, just slightly larger. Keep the spacing proportional — do not add large gaps between them.
5. **Everything else stays on the same level.** Right ear (time / battery / weather) stays where it is. Centre workspaces stay where they are — James notes the workspace grouping "sits a little bit lower" than the main level, and that is expected and stays for now. The bottom-bar move, where everything will be on the same horizontal level, is a later stage, not this one.
6. **No background, no border.** This stage keeps the no-background bar from the previous stage. Do not add any background, border, pill, or centre black back in this stage.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the left ear only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/left-ear-one-tier-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Verify live on Afterburn Redline, once each: window title gone, left ear is one centred row, icons slightly larger, row fits in the left ear, leader keys N / T / M / A / Q still work, bar 75px, reserves `[0, 75, 0, 0]`, no background, no border, no QML errors.
- Report (short): what icon size was tried, what was verified once each, and what James should check by eye (does the centred single row read right? are the icons the right size — slightly larger, not too big?).

## Out of scope

- Do NOT move the bar to the bottom in this stage. That is a later, separate decision.
- Do NOT change the right ear (time / battery / weather) in this stage. James will do more design work on the right ear separately, later.
- Do NOT change the centre workspaces, their position, or their size in this stage.
- Do NOT change the weather icons, their mapping, or the weather data fix in this stage.
- Do NOT add a background, border, pill, or centre black back.
- Do NOT change the float default, inheritance, Super+L / Super+T, leader keys, oma-cast, Vicinae, or the pickers.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
