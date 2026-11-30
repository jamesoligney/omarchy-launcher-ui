# Weather data fix (2026-11-30)

**Changed:**
- **`jimmy.weather/Panel.qml`:**
  - One `curl(seconds, url)` helper now sends `-A "jimmy.weather/1.0 (Omarchy shell)"`, an honest UA, on **every** fetch: Open-Meteo forecast, Open-Meteo geocoding, wttr.in, geo.omarchy.org.
  - **Backoff:** if both sources exhaust their quick retries and there is still no condition, the whole refresh runs again after **1, 2 and 4 min**, stopping at the first success. The 15-minute refresh is unchanged.
  - wttr.in is kept: the bar uses Open-Meteo's condition when coordinates are set, otherwise wttr's (unchanged logic).
- **`jimmy.bar/Bar.qml` (one line):** "offline" now means **both** sources are failing. Before, wttr.in alone failing marked the weather offline, which dimmed the icon to 50% and added the offline dot even with good Open-Meteo data.

The icon mapping, sizes and fallback are unchanged.

**Result:** Open-Meteo returns **200** for Berkeley with the UA (403 without it). The bar shows **`cloud`**, which is the **Figma cloud at 72px**, at full strength (`state: fresh`, "updated just now"). wttr.in is still 500 for Berkeley (`retries [3, 0]`: wttr failing, Open-Meteo fine).

**Verified once each:**
- Open-Meteo returns 200.
- Condition and icon are live; one look at the slot (below).
- Bar 75px, `[0, 75, 0, 0]`, no QML errors, Afterburn Redline.

Two shell restarts, each on its own: the bar held the old weather widget instance, and the `Bar.qml` line needed one too.

**For you to check by eye:** is the icon showing, and does the 72px Figma cloud read well next to the chunky time and battery?

**Adding the rest of the Figma icons:**
- **Where:** drop the SVG into `~/.config/omarchy/plugins/jimmy.shared/weather-icons/` (the live copy; mirror it in the repo's `weather-icons/`).
- **To make it live:** add one line to `svgs` in `jimmy.shared/WeatherIcons.js`, `"<icon name>": "weather-icons/<file>.svg"`. The icon name is the one `key()` already derives from the Open-Meteo code. The names still on the fallback set are `moon`, `cloud-sun`, `cloud-moon`, `cloud-fog`, `cloud-drizzle`, `cloud-hail`, `cloud-snow` and `cloud-lightning`.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-151155-weather-data-fix`

![Weather slot](weather-data-fix/slot.png)
