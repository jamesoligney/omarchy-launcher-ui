# Weather diagnosis (2026-11-30) — no build

**What Argon did:** it finished and committed: **`7628276`** "integrate first three Figma glassmorphism weather icons at 72px". Its report (`docs/reports/figma-weather-first-three-report.md`) maps `sun` / `cloud` / `cloud-rain` to the three Figma SVGs at 72px, with every other condition falling back to the custom filled set at 28px. Backup: `20261130-144120-figma-weather-first-three`.
- **Nothing is half-done:** `git status` is clean, and the live `Bar.qml`, `WeatherIcon.qml`, `WeatherIcons.js`, the three SVGs (`jimmy.shared/weather-icons/`) and `shell.toml` are byte-identical to the commit. There is no `~/Downloads/weather-icons/`; copies are in the repo's `weather-icons/` and in the plugin.

**Why there is no weather icon:** there is **no weather data**, and it is not Argon's code. `omarchy-shell jimmy.bar status`: `weather.icon = ""`, `state: offline`, `"not updated yet"`, retries exhausted `[3, 3]`. With no condition the slot hides itself (`visible: weatherIcon !== ""`). Both sources fail:
- **wttr.in returns HTTP 500 "weather data source not available"** for the saved location (Berkeley, `37.8716,-122.2727`, also by name). It is an upstream outage for that spot; San Jose returns 200.
- **Open-Meteo returns HTTP 403** to curl's default User-Agent, which `jimmy.weather` sends (`curl -fsS`). This was already noted as a known issue in a `Bar.qml` comment.
- Boot timing made it look sudden: the shell started at 15:05:46, a second before Wi‑Fi (15:05:47). A manual `refreshWeather` (done once) still failed, so the cause is the two sources, not the boot.

**Still intact:**
- The **SVG path works.** One test through Argon's `setWeatherIcon sun` IPC rendered the Figma sun correctly in the slot (crop below), and the override was cleared afterwards.
- The **old custom filled set is intact.** All its paths are still in `WeatherIcons.js` and are still the fallback for every non-Figma condition. Going back to it entirely is one step: revert `7628276`.
- Bar 75px, reserves `[0, 75, 0, 0]`, time and battery showing, no QML or SVG errors in the log.

**Next build brief should say:** **keep Argon's work** (no rollback) and **fix the weather data**. In `jimmy.weather`, send a real User-Agent on the Open-Meteo curl calls, so the bar gets a current condition from Open-Meteo while wttr.in is down for Berkeley. Optionally, retry on a short backoff after a boot-time network failure instead of waiting the full 15 minutes. Until then the icon reappears on its own only when wttr.in recovers (next scheduled refresh every 15 minutes).

No code changed, no shell restart, no backup needed (nothing uncommitted).

![Figma sun via setWeatherIcon test](weather-diagnosis/svg-sun-test.png)
