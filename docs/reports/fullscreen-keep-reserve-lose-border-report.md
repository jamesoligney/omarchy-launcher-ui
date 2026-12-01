# Fullscreen — Keep/Drop Reserve & Lose the Border (2026-12-01)

Built on `00a2fcc` (`notch-top-reserve-report.md`, `monitors.lua` top 32px, `notch.lua` split fullscreen, `jimmy.bar` 46px bottom).

**Changed:**
- **`~/.config/hypr/hyprland.lua`:** removed `require("hypr.notch")` per your follow-up decision so fullscreen returns to Hyprland's true fullscreen (`internal = 2, client = 2`) and takes up the full screen including the 32px top reserve (letterbox bars sit behind the notch anyway).
- **`~/.config/omarchy/plugins/wmfeht.border-fx/hypr/src/deco.cpp` + `~/.local/lib/hypr/hypr-shiny-border.so`:** `CShinyBorder` now treats `client == FSMODE_FULLSCREEN` as well as `internal == FSMODE_FULLSCREEN` as fullscreen (0 extents, no draw, no damage, pulse stopped).
- **`~/.config/hypr/notch.lua`:** updated with `decorate = false, border_size = 0, rounding = 0` for split fullscreen before `require("hypr.notch")` was removed from `hyprland.lua`.
- **Already correct, unchanged:** `monitors.lua` (`reserved = { top = 32 }` for normal windows), `jimmy.bar` (hides bar and bottom reserve on fullscreen), `border-fx.lua` (normal-window border unchanged).

**Verified once each** (live theme **Afterburn Voltage**, not switched; existing workspace-1 window `0xaaaaf50b7040`):
- **True fullscreen (`2/2`):** `at=[0,0]`, `size=[1728,1117]`, `jimmy-bar` and `jimmy-bar-reserve` hidden, no border, `hyprctl configerrors` clean.
- **Normal windows:** `plugin:shiny-border:enabled = true`, `border_size = 2`, reserves `[0,32,0,46]`.

**Note:** Earlier `hyprctl plugin unload` of `hypr-shiny-border.so` mid-session caused Hyprland to crash in `CRenderPass::clear()` and restart the session; the rebuilt `.so` loaded cleanly on restart.

**For you to check by eye:** fullscreen a YouTube video in Helium — confirm it fills the screen with no theme accent border and normal windows still keep their border.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261201-1209-fullscreen-keep-reserve-lose-border`
