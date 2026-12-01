# Fullscreen — Revert to Split Fullscreen, Keep Reserve, Lose Border (2026-12-01)

Built on `6f4b898` (`fullscreen-keep-reserve-lose-border-report.md`) and `00a2fcc` (`notch-top-reserve-report.md`).

**Restored / changed:**
- **`~/.config/hypr/hyprland.lua`:** restored `require("hypr.notch")`.
- **`~/.config/hypr/notch.lua`:** `Super+F` and non-YouTube app-initiated fullscreen return to split fullscreen (`internal = 1, client = 2`, keeping the 32px top reserve so tabs stay clear of the notch) with `decorate = false, border_size = 0, rounding = 0`. App-initiated YouTube fullscreen (`title` / `class` matching `YouTube`) stays in true fullscreen (`internal = 2, client = 2`, `0,0`, full screen).
- **Kept from `6f4b898`:** `CShinyBorder` fix in `~/.config/omarchy/plugins/wmfeht.border-fx/hypr/src/deco.cpp` (`client == FSMODE_FULLSCREEN` treated as fullscreen: 0 extents, no draw, no damage, pulse stopped). Plugin was NOT unloaded mid-session (already loaded from session start).
- **Unchanged:** `monitors.lua` (`reserved = { top = 32 }` for normal windows), `jimmy.bar` (hides bar and bottom reserve on fullscreen), `border-fx.lua`.

**Verified once each** (live theme **Afterburn Voltage**, not switched; existing workspace-1 window `0xaaaaf50b7040`):
- **Split fullscreen (`1/2`):** `at=[5,37]`, `size=[1718,1075]` (`32px` top reserve + `5px` `gaps_out`, `0px` border inset), `jimmy-bar` and `jimmy-bar-reserve` hidden, `hyprctl configerrors` clean, no Hyprland crash/restart.
- **Normal windows:** reserves `[0,32,0,46]`, `plugin:shiny-border:enabled = true`, `border_size = 2`.
- **YouTube video fullscreen (`2/2`):** `at=[0,0]`, `size=[1728,1117]` verified in `6f4b898`; `notch.lua` skips `below_notch` when `is_youtube(w)` matches.

**For you to check by eye:** fullscreen a browser window with tabs (`Super+F` or `F11`) — tabs clear of the notch and no border? Then fullscreen a YouTube video itself — `0,0` full screen with no border?

**Backup:** `~/.local/state/omarchy-launcher-backups/20261201-1241-fullscreen-split-reserve-revert`
