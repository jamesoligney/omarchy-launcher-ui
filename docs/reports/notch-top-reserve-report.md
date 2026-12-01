# Notch top reserve, always, including fullscreen (2026-11-30)

**Cause:** the 32px top reserve was already in place for normal windows (`monitors.lua`, `[0, 32, 0, 46]`), but Hyprland's **true fullscreen ignores reserves**, so a fullscreen window filled the screen from y 0, under the notch.

**Changed:**
- **New `~/.config/hypr/notch.lua`** (required from `hyprland.lua`):
  - Any fullscreen on the notched panel (eDP) is turned into Hyprland's split state: **maximized for the compositor** (it keeps the 32px top reserve, below the notch) while the **app is told it is fullscreen** (it drops its own chrome).
  - This covers Super+F and fullscreen an app requests itself (YouTube, F11). Super+F now toggles that state.
  - Other monitors keep true fullscreen.
- **`jimmy.bar`:** app-side fullscreen counts as fullscreen, so the bar hides, and the bar's **bottom reserve strip now hides with it**. The fullscreen window gets the bottom back, never the top.
- **Already correct, unchanged:** `monitors.lua` (top 32), `shell.toml` (bar 46), `float-default.lua`, `shell.json` (no reserve settings).

**Verified once each** (throwaway terminal on workspace 8; live theme **Afterburn Overdrive**, not switched):
- **Normal windows:** top at y 39, below the notch.
- **Fullscreen request:** the window lands at **y 34 → 1115**. The bar is hidden, its layers are gone, and reserves on that workspace are `[0, 32, 0, 0]`. Back on your workspace they return to `[0, 32, 0, 46]`.
- No config or QML errors. The test window is closed.

**For you to check by eye:** fullscreen a YouTube video in Helium and press Super+F on any window. Does anything go under the notch? Also check that apps leave fullscreen cleanly (Esc / F11 / Super+F again).

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-183925-notch-top-reserve`

![Fullscreen below the notch](notch-top-reserve/fullscreen-below-notch.png)
