# Right ear: equal heights, equal padding (2026-11-30)

**Built on:** `8c9c190` (bottom bar trimmed to 46). Live theme **Afterburn Voltage** (not switched).

**Measured live:**
- **Time and battery ink: 27 tall each**; same font, same height. That's 54 physical px, with **9.5 above and 9.5 below**.
- **Weather, before:** a 72px box with about 48 of art, on the old fixed sizes.

**Changed:**
- **One place sizes the weather** (`jimmy.shared/WeatherIcon.qml`, new `artHeight` mode). The icon's **visible art** is made exactly the requested height and the item is the art's own box, so it centres like the text. Aspect is kept, nothing is stretched or cropped, and the gradients are intact.
- **The art box per SVG** (`WeatherIcons.js` `svgArt`) is measured by rendering each file, counting alpha of 30% or more. The filter margin and the glass's faintest fade are margin; at a 10% cut-off the glass cloud came out visibly smaller than the text. The fallback glyphs use their own path bounds.
- **`jimmy.bar`:** a `TextMetrics` on the clock text gives the ink height (27). The weather art is set to it, and the time and battery are offset so their **ink** (not their line box) sits on the bar's centre.
- The old `primary.glyph-size` / `primary.fallback-size` tokens are removed (unused).

**Result:**
- Time and battery: **top 9.5 / bottom 9.5**.
- Weather: art exactly 27 by its art box. On screen, a red-channel cut reads it as 27.5 tall, top 8 / bottom 10.5, because that cut also picks up the faint glow above the cloud and misses its faint lower edge.
- **Depth unchanged at 46:** padding was already equal. Reserves are still `[0, 32, 0, 46]`.
- **Other islands:** the workspace chips are centred exactly (17 / 17). The left icon row sits 0.75px high (13 / 14.5). That's the stock glyphs' own optical centring, a different cause, so I left it as is.

**Verified once each:** heights and padding as above (text briefly rendered opaque for a clean measurement, then restored to 30%), no QML or config errors, no background or border.

**For you to check by eye:**
- Is the space above and below equal now on the right ear?
- Does the cloud read the same height as the text? If it reads slightly high or small, the art cut-off (30%) is the knob.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-155539-right-ear-equal-heights`

![Right ear](right-ear-equal-heights/right-ear.png)
![Measurement (text opaque)](right-ear-equal-heights/right-ear-opaque-measure.png)
