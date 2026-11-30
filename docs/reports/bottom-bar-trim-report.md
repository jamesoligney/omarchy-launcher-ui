# Bottom bar trim: 56 → 46 (2026-11-30)

**Built on:** `3523446` (the bottom bar with the 32px top-reserve correction). Live theme **Afterburn Voltage** (not switched).

**Changed:**
- `bar.height` **56 → 46**: 5 off the top and 5 off the bottom. The islands stay centred on one level in the shallower bar, and no element changed size.
- The bottom reserve follows the depth: **`[0, 32, 0, 46]`**; the top reserve stays 32.
- Tiled windows now end at **y 1064**, above the bar at 1071. The float centre comment is recomputed: about **(314, 242)**; the rule itself is unchanged.
- The token hot-reloaded: no shell restart, no `hyprctl reload`.

**Verified once each:**
- Bar layer 46 tall at y 1071; reserves as above; window extents y 39 → 1064.
- The right ear still has breathing room: time and battery ink (about 32.5) has about 7px above and below; the live cloud fits.
- No background or border, no QML errors.

**Tight spot:** the tallest Figma icons (about 48px of art, e.g. heavy rain / thunder) will lose about 1px at the top and bottom in a 46px bar. I shipped the trim as briefed.

**For you to check by eye:** is the padding right now, especially on the right ear? It's one token, `bar.height`.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-155247-bottom-bar-trim`

![Bar](bottom-bar-trim/bar.png)
![Right ear](bottom-bar-trim/right-ear.png)
