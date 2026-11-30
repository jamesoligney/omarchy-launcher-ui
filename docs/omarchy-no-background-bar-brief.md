# No-Background Bar + Map the Rest of the Figma Weather Icons Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/weather-data-fix-report.md (commit `cd411f5`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has done / wants

- James, 2026-11-30: the 72px Figma cloud "looks fantastic. I want to keep these."
- James has now pulled **the rest of the Figma icons** and put them in that same folder — the repo's `weather-icons/` folder, mirrored in `~/.config/omarchy/plugins/jimmy.shared/weather-icons/`.
- James will do a little more design work on the right ear (time, battery, weather) separately, later. Do NOT change the right-ear time / battery / weather sizes, fonts, or opacity in this stage, except as needed to make them legible with no background (see below).
- James almost always has very dark backgrounds, especially at the top of the screen.

## Part 1 — Map the rest of the Figma icons

1. **Audit the folder first.** List every SVG in `~/.config/omarchy/plugins/jimmy.shared/weather-icons/` and in the repo's `weather-icons/`, with exact filenames. State in the report which icons are actually there. Do not guess, do not invent missing ones.
2. **Map each one to the appropriate Open-Meteo weather pattern.** Add one line per icon to `svgs` in `jimmy.shared/WeatherIcons.js`, `"<icon name>": "weather-icons/<file>.svg"`, using the icon name `key()` already derives from the Open-Meteo code.
   - Names still on the fallback custom filled set after the data fix (`cd411f5`), waiting for Figma versions: `moon`, `cloud-sun`, `cloud-moon`, `cloud-fog`, `cloud-drizzle`, `cloud-hail`, `cloud-snow`, `cloud-lightning`.
   - Figma names James has used / discussed, mapped to those where they match: thunder = `cloud-lightning`, cloudy and rainny = `cloud-sun` / rain mix, night cloudy = `cloud-moon`, night = `moon`, full moon = `moon` (special case, only if the file is clearly a full-moon variant), heavyrain and storm = `cloud-hail` / `cloud-lightning` as appropriate, clear = `sun` (day) / `moon` (night).
   - If a Figma file does not cleanly map to one Open-Meteo name, say so in the report and leave it unmapped — do not force a wrong mapping.
   - Keep the custom filled set as fallback for any condition with no Figma icon yet. Do not remove the fallback.
3. **Verify live, once each:** with a live Open-Meteo condition, the slot shows the correct Figma icon; for a condition with no Figma icon yet, it shows the custom fallback. Use the `setWeatherIcon` IPC test once per icon group if needed, then clear the override — no screenshot loops.

## Part 2 — Remove the island backgrounds altogether, remove the ear borders

**This is the main change in this stage. Try it first, see how it reads.**

1. **Remove the backgrounds of the islands altogether.** Left ear, right ear, and centre — no fill at all. No tint, no dark glass, no white/black glass, no gradient, no lift, no highlight. The bar should be just the elements overlaid on the screen — use the screen / wallpaper behind the trays as the background.
   - James's backgrounds are almost always very dark, especially at the top, so the elements should read on dark wallpaper. Do not add a light background to compensate.
2. **Remove the borders from the ears themselves.** No 1px accent border, no shimmer, no static border, no edge on bottom / inside / top / outside. No border at all, on any island.
   - This supersedes the drop-shimmer static-border brief (1px accent border only on bottom + inside) — that border is NOT to be built. Remove borders entirely in this stage.
3. **Keep the elements exactly where they are.** Left island: title top, icon row below, both left-justified, 30px padding. Centre: workspaces under the notch, centred on 864. Right island: time / battery / weather, as they are now (40px Black time / battery at 30% per the drop-shimmer brief, weather 72px Figma / 28px fallback). Do not move, resize, or re-space anything in this stage, except for legibility (next point).
4. **Legibility only, if needed.** If an element is unreadable with no background (e.g. a dark glyph on dark wallpaper), fix legibility in the smallest way possible — e.g. text / glyph opacity or colour — and say what you changed in one line in the report. Do NOT add a background, shadow, pill, or border back to fix legibility. If you cannot make it legible without a background, say so in the report and leave that element as-is for James to judge by eye.
5. **Centre black is also gone in this stage.** The centre island under the notch was solid black fading to transparent — with no backgrounds at all, that black is removed too. The notch will be visible against the wallpaper again — that is expected in this test, James wants to see it. Do not add a notch disguise in this stage.
6. **What stays:** the bar is still 75px deep, reserves `[0, 75, 0, 0]`, windows start y 82. The Canvas / shapes that drew the ears and centre are removed or made transparent — do not leave a transparent shape that still blocks clicks or reserves space. Panels, toasts, pickers, and pop-outs keep their card look — only the bar islands themselves lose their background / border.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the bar / weather slot only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except where an element colour is genuinely needed for legibility on dark wallpaper. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/no-background-bar-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Verify live on Afterburn Redline, once each: no island background, no ear border, bar 75px, reserves `[0, 75, 0, 0]`, time / battery / weather showing, weather icon mapped correctly, workspaces legible, no QML errors.
- Report (short): which Figma files were found and mapped to which Open-Meteo names, what was removed (backgrounds, borders, centre black), what legibility change if any was made, what was verified once each, and what James should check by eye (does it read as just elements overlaid on the screen? is anything unreadable on his dark wallpaper?).

## Out of scope

- Do not change the right-ear design (time / battery / weather sizes, fonts, opacity) in this stage, except for legibility with no background as in Part 2 §4. James will do more design work on the right ear separately, later.
- Do not add a new notch disguise, do not change the centre fade, do not change the curve radius (16) — the ears are gone, the radius is moot in this stage.
- Do not change the float default, inheritance, Super+L / Super+T, leader keys, oma-cast, Vicinae, or the pickers.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer, no border of any kind.
