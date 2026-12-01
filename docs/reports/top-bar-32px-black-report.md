# Top Bar Back — 32px Black, Workspaces Far Left, Sliding Tray Report (2026-12-01)

**Built on:** `fb91bab` (bottom bar 46px with `b47e720` equal heights, `57486bb` right-ear nudge, and `fb91bab` split-fullscreen / YouTube 0,0 rule). Live theme left untouched (`Afterburn`).

**Changed:**
- **Top bar 32px black:** `jimmy.bar` moved back to the top at `bar.height = 32` with a permanent 32px solid black background across the full width (hiding the notch). Reserves are `[0, 32, 0, 0]`; `BarLayout.bottom = false` so panels, toasts, OSD, and reminder cards drop downward below the bar.
- **Measured heights & centring:** Clock ink = `27px`, battery ink = `27px`, weather visible art = `27px` (`primary.art-height = 27`), workspace chips = `27px`, tray slots = `27px` (`levelHeight = 27`) — all centred in the 32px bar with `2.5px` padding above and below (`primary.nudge-y = 0`, superseding the `-4px` nudge).
- **Left side — two distinct islands:**
  - Far left island (`x = 30`): workspaces (`28×27` chips, 2px gap, row width `30n−2`).
  - Next island (`x = workspaceIsland.x + workspaceIsland.width + 24`, separated by `island.left-gap = 24`): primary tray with only **Wi-Fi (`N`), Bluetooth (`T`), sound (`omarchy.audio`), mic (`M`)** visible at rest.
- **Sliding tray:** All other tray icons (Superwhisper, Omapop, FX, scratchpad, Matrix Screens, Monitor, Tricky Tiles, Lock Explorer, `jimmy.menu`, agents / AI mark `A`, Stay Awake, Silence, SetReminder, Locus) live in a solid black 32px-deep sliding tray without border that slides downward below the tray island on hover or `Super+D` then `Q` (Left/Right arrows, Enter, Esc, or hover-out to close).
- **Float centre & fullscreen:** Usable area is `y = 32..1117` (tiled windows `y = 39..1110`); the 1100×619 floating default now centres at **`(314, 265)`** (verified live on the floating Helium window). Fullscreen rules in `hypr/notch.lua` (`fb91bab`: YouTube video fullscreen at `0,0` no reserve, other fullscreen windows keep the 32px top reserve via split fullscreen, both with no border) remain intact.

**Verified once each:**
- Bar 32px solid black at top, `reserved: [0, 32, 0, 0]`, clock / battery / weather / workspaces / tray heights at 27px with 2.5px top and bottom padding.
- Workspaces far left (`x = 30`), tray island separated to its right (`x = 112`), sliding tray opens on hover and `Super+D, Q` and closes cleanly.
- Floating window centred at `(314, 265)`, no config or QML errors, idle restored (`"enabled": true, "stayAwake": false`).

**For James to check by eye:**
- Does the 32px solid black top bar with 2.5px top/bottom padding read cleanly across the notch?
- Are the far-left workspaces island and the separated primary tray island (Wi-Fi, Bluetooth, sound, mic) spaced right (`island.left-gap = 24`)?
- Does the black sliding tray open and close cleanly on hover and `Super+D` then `Q`?

**Backup:** `~/.local/state/omarchy-launcher-backups/20261201-065000-top-bar-32px-black`
