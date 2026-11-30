# Figma Weather Icons — First Three Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has done

James exported three icons from the Figma "Weather Glassmorphism" set as SVG, sRGB, 1x, and moved them into a folder named `weather-icons` in the project folder. James, 2026-11-30: "i think i've pulled sunny, cloudy, and rainy right now" — so the three are expected to be sunny, cloudy, and rain, but **audit the folder first and list the actual filenames — do not guess**.

The folder was last seen in `~/Downloads/weather-icons` (28.9 kB, 2026-11-30 14:09 in James's file manager screenshot). If that is not the project folder James means, find the `weather-icons` folder in the repo / project folder and say which path was used in the report.

## The change — convert the first three, test them big

1. **Audit first.** List the files in the `weather-icons` folder, with exact filenames. State in the report which three icons they are. If there are more or fewer than three, or the names do not match sunny / cloudy / rain, say so and build with what is actually there — do not invent the missing ones.
2. **Convert them to an appropriate format for our use.** Exported SVG, sRGB, gradients preserved. Two routes were discussed — choose the one that keeps the gradients and glass look exactly as drawn, and say which route was taken in one line:
   - Use the SVGs directly as `Image { source: "...svg" }` in QML, in the plugin, OR
   - Convert the SVG path data into QML `Shape` / Canvas paths, in the pattern of the current `WeatherIcons.js` generator (`tools/weather-icons.py` → `jimmy.shared/WeatherIcons.js`).
   - Do NOT flatten them to PNG, do NOT strip the gradients, do NOT recolour them to the theme accent. They are colourful glass icons — sun orange/yellow, rain blue, moon purple — keep them as drawn.
3. **Test them at the new, larger size.** James, 2026-11-30: "i like the big chunky time/battery/weather (we'll be increasing the size of the weather)". This stage is the first test of that — put the new icons on the island at a larger size than the current 28px weather glyph, go big first then pull back, do not creep. Report what size was tried and how it reads next to the 40px Black time / battery at 30%.
4. **Map them to Open-Meteo codes.** Map each icon to the Open-Meteo weather code(s) it covers, e.g. sunny = clear / partly cloudy day, cloudy = overcast, rain = rain / showers. Do not add icons that were not exported. The bar's weather source is Open-Meteo — if a code has no icon yet, it falls back to the current custom filled set for that code, and the report says so.
5. **Keep the current custom filled set for everything else.** Do not replace the whole weather set in this stage. Only the three exported icons change. Everything else stays as it is.

## Build checklist (standing rules)

- **Minimum testing only.** Open once, type once / click once, Esc once, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the centre black. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/figma-weather-first-three-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Verify live on Afterburn Redline and on Afterburn default, then restore Redline.
- Verify live, once each: the three new icons show, at the larger size, with gradients intact, mapped to the right Open-Meteo codes, bar 75px, reserves `[0, 75, 0, 0]`, no QML errors.
- Report (short): which three files were used and where they were found, which conversion route was taken, what size was tried, what was verified once each, and what James should check by eye (do the glass icons read at the larger size? do they sit right next to the chunky time / battery?).

## Out of scope

- Do not export / convert the full Figma set — only the three in the folder.
- Do not replace the whole weather set, do not change the Erik Flowers outline set (not in use), do not change the weather panel in this stage.
- Do not change the centre, the fade, the curve radius (16), the ears, the border, or any element position, except for the weather icon size in this stage.
- Do not change the float default, inheritance, Super+L / Super+T, leader keys, oma-cast, Vicinae, or the pickers.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
