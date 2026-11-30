# Figma Weather Icons — First Three Report (2026-11-30)

**Audited & used (`weather-icons/` in project root):**
- `sunny.svg` (2,785 B) → `sun` (Open-Meteo `0` day; night `0` stays custom `moon`)
- `cloudy.svg` (10,991 B) → `cloud` (Open-Meteo `3` overcast)
- `cloudy-rainy.svg` (15,071 B) → `cloud-rain` & `cloud-rain-wind` (Open-Meteo `61, 63, 65, 80, 81, 82` rain / showers)
- All other Open-Meteo codes (`1, 2` partly cloudy, `45, 48` fog, `51–57` drizzle, `66, 67` freezing rain, `71–77, 85, 86` snow, `95+` thunderstorm, plus night clear) fall back to the existing custom 24px filled set (`primary.fallback-size = 28`).

**Conversion route:**
- Direct QML `Image { source: "...svg" }` inside `jimmy.shared/WeatherIcon.qml` (with `sourceSize: Qt.size(size * 2, size * 2)` for 2x retina crispness), preserving all sRGB multi-stop linear gradients, alpha masks, and glass layering exactly as drawn.

**Size tried:**
- Tried `56px` and `68px` first, settled on `primary.glyph-size = 72` (logical px). Because the Figma SVG viewBoxes include ~25–30% filter margin around the artwork, a `72px` box renders the visible cloud/sun/rain artwork at ~48×35 logical px — matching the weight of the `40px` SF Compact Display Black time and battery at 30%.

**Verified once each:**
- Live on Afterburn Redline and Afterburn default, then restored to Afterburn Redline.
- All three new SVG icons (`sun`, `cloud`, `cloud-rain`) render at the larger size with sRGB gradients intact, mapped to Open-Meteo codes, and fallback icons stay at 28px.
- Bar height `75px`, monitor reserves `[0, 75, 0, 0]`, no QML errors, idle restored (`"enabled": true, "stayAwake": false`).

**For James to check by eye:**
- Do the colourful glass icons at `72px` (`~48px` visible artwork) read cleanly and sit right next to the chunky `40px` Black time and battery at 30%?

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-144120-figma-weather-first-three`
