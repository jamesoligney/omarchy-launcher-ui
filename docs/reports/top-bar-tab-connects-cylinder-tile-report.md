# Tab connects cylinder and tile, bar 36px (2026-12-02)

**Changed:**
- **Tab:** 5 x 1.75px, off the centre of the cylinder, touching tile and cylinder (0px gap). The old tab was the tile's 30% colour, 1.5px tall, so it vanished against the black. It is now the accent at 65% (the cylinder's own), so it reads. Wiggle and 15px cylinder untouched.
- **Bar 34 -> 36px:** `shell.toml` `height = 36`; reserve now `[0, 36, 0, 0]` (32 notch + 4 bar zone). Rail slot now y 32-36, clear of the notch. Tile now centred 4.5 / 4.5 (the 1px lift is gone); right ear 22px centred 7 / 7. Element sizes unchanged.
- **Float centre:** (314, 267) for 1100x619 (comment in `float-default.lua`; Hyprland centres it).

**Verified once, by eye at real size:** tab visible at rest, yes. Tab visible and attached while sliding (workspace 3 to 2 and back), yes. Wiggle unchanged, still tilting on landing. No QML errors from the bar. Reserve read back from `hyprctl monitors`.

**For you to check:** is the tab now visible and is the rail clear of the notch? The tab is only 1.75px tall, so the visible stem is short.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261202-111257-tab-bar36`

![Rest](top-bar-tab-connects-cylinder-tile/rest.png)
![Slide](top-bar-tab-connects-cylinder-tile/slide.png)
