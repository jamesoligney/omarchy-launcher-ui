# No-background bar + the rest of the Figma weather icons (2026-11-30)

**Figma icons:** both folders now hold the same 11 SVGs. James's new files were only in the repo's `weather-icons/`, so I mirrored them into the live `jimmy.shared/weather-icons/` and dropped `cloudy-rainy.svg`, which is identical to the new `rain.svg`. Mapped in `WeatherIcons.js` by the names `key()` already uses:

| Name (Open-Meteo) | File |
|---|---|
| `sun` (0 day) | sunny |
| `moon` (0 night) | clear-night |
| `cloud-sun` (1–2 day) | mostly-sunny |
| `cloud-moon` (1–2 night) | cloudy-night |
| `cloud` (3) | cloudy |
| `cloud-rain` (61, 63, 80) | rain |
| `cloud-rain-wind` (65, 81, 82, heavy rain) | heavy-rain-storm |
| `cloud-lightning` (95+) | thunder |

- **Unmapped**, because `key()` has no name for them: `full-moon` (no separate full-moon condition), `mostly-cloudy` (codes 1–2 are one name, `cloud-sun`) and `rain-night` (rain has no night variant).
- **Still on the filled fallback:** fog, drizzle, hail and snow.

**Bar (`jimmy.bar/Bar.qml`, `shell.toml`):**
- The ears' Canvas is removed (dark glass fill and the 1px accent border).
- The centre's black surface (`jimmy-bar-centre`) is removed.
- Their tokens are removed (`bar.glass-alpha`, `bar.border-alpha`, `bar.inner-radius`, `bar.fade-end`).
- **No background or border on any island.** No shape is left behind: the only bar surfaces are `jimmy-bar` and its 1px reserve. The notch shows against the wallpaper again, as expected. **No legibility change was made.** Elements, sizes and positions are untouched.

**Verified once each:**
- Live condition `cloud` showing as the Figma cloud.
- One override pass across the eight mapped names, all rendering, and a `cloud-snow` fallback (crop below); override cleared afterwards.
- No island background or border, bar 75px, `[0, 75, 0, 0]`, no QML errors, Afterburn Redline.

**For you to check by eye:**
- Does it read as just elements over the screen?
- **The plugged-in battery % (accent red at 30%) is the faintest element on dark wallpaper.** It is readable but weak, and I left it for your right-ear pass.
- The notch is visible again.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-152638-no-background-bar`

![Bar](no-background-bar/bar.png)
![Icons: sun, cloud-sun, moon, cloud-moon, cloud-rain, cloud-rain-wind, cloud-lightning, snow fallback](no-background-bar/icons.png)
