# Weather Data Fix — Point the Bar at the Figma Icons Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/weather-diagnosis-report.md (commit `1a1a365`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What we know — diagnosis, commit `1a1a365`

- Argon finished and committed **`7628276`** "integrate first three Figma glassmorphism weather icons at 72px". Git is clean, live `Bar.qml`, `WeatherIcon.qml`, `WeatherIcons.js`, the three SVGs (`jimmy.shared/weather-icons/`) and `shell.toml` are byte-identical to that commit. **Keep Argon's work — no rollback.**
- James likes the new icons, what little he saw of them. Keep them.
- The three icons are `sun` / `cloud` / `cloud-rain`, mapped to the Figma SVGs at 72px, every other condition falls back to the custom filled set at 28px.
- **Why there is no weather icon:** no weather data, not Argon's code. `weather.icon = ""`, state offline, "not updated yet", retries exhausted `[3, 3]`. Slot hides itself when `weatherIcon == ""`.
  - wttr.in returns HTTP 500 "weather data source not available" for Berkeley (`37.8716,-122.2727`, also by name). Upstream outage for that spot; San Jose returns 200.
  - Open-Meteo returns HTTP 403 to curl's default User-Agent, which `jimmy.weather` sends (`curl -fsS`). This was already noted as a known issue in a `Bar.qml` comment.
  - Boot timing is not the cause: shell started 15:05:46, Wi-Fi 15:05:47, a manual `refreshWeather` still failed.
- SVG path works: a test through Argon's `setWeatherIcon sun` IPC rendered the Figma sun correctly, override cleared afterwards. Old custom filled set is intact in `WeatherIcons.js`.

## The change — fix the weather data, point at the Figma icons

1. **Fix Open-Meteo in `jimmy.weather`.** Send a real User-Agent on the Open-Meteo curl calls (e.g. a normal browser / `curl` UA string — use a standard, honest UA, not a spoofed browser fingerprint), so Open-Meteo stops returning 403 and the bar gets a current condition from Open-Meteo while wttr.in is down for Berkeley.
   - Do this in the one place `jimmy.weather` makes its Open-Meteo calls, not by patching every call site separately.
   - Verify live, once: Open-Meteo returns 200 for Berkeley, the bar gets a condition, and the icon slot shows.
2. **Point the bar at the Figma icons for the conditions we have.** With a live condition, the slot must show the Figma icon for that condition — sun / cloud / cloud-rain at 72px — and fall back to the custom filled set at 28px for every other condition. Do not change the icon mapping, sizes, or fallback in this stage, except to make sure the live data actually reaches the mapping.
3. **Retry on a short backoff after a boot-time network failure, instead of waiting the full 15 minutes.** If the shell starts before Wi-Fi, or the first fetch fails, retry on a short backoff (a few retries, a minute or two apart — go with a sensible short interval, do not poll continuously). Do not change the normal 15-minute refresh interval.
4. **Keep wttr.in as a source, do not remove it.** It is down for Berkeley right now, San Jose works — this is an upstream outage, not a code bug. Open-Meteo is the working path while wttr.in is down. If wttr.in recovers, the bar should use whichever source returns a condition first — do not hard-code Open-Meteo only.

## Future icons — how James will add them

James will pull the rest of the Figma icons and **drop them right in that same folder** — the repo's `weather-icons/` folder (the copies in `jimmy.shared/weather-icons/` are the live ones; the diagnosis says there is no `~/Downloads/weather-icons/` anymore, copies are in the repo's `weather-icons/` and in the plugin).

- In this stage, **do not** add icons that are not there yet, and do not change the folder layout.
- In the report, say in one line: where a new SVG should be dropped, and what the mapping step is to make it live (filename → Open-Meteo code → icon name), so James can drop in the rest and a later stage can wire them with no guessing.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the weather slot only, if you must, then stop.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the centre black. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/weather-data-fix-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Verify live on Afterburn Redline, once each: Open-Meteo returns 200 for Berkeley, bar shows a current condition, weather slot shows the correct Figma icon at 72px for that condition (or the custom fallback at 28px if the condition is not one of the three), bar 75px, reserves `[0, 75, 0, 0]`, no QML errors.
- Report (short): what UA was sent, what Open-Meteo returned, what condition / icon is showing now, what was verified once each, and what James should check by eye (is the icon showing now? does it read at 72px next to the chunky time / battery?).

## Out of scope

- Do not replace the whole weather set, do not add icons not yet exported, do not change the Erik Flowers outline set (not in use), do not change the weather panel in this stage.
- Do not change the centre, the fade, the curve radius (16), the ears, the border, or any element position, except for the weather icon showing again in this stage.
- Do not change the float default, inheritance, Super+L / Super+T, leader keys, oma-cast, Vicinae, or the pickers.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
