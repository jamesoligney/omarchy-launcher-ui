# ThinkPad build (branch `thinkpad` only)

ThinkPad X1 Carbon 6th, 1920x1080, stock `omarchy.bar` (26px). Mac work stays on `master`.

- `plugins/jimmy.workspaces/` — live at `~/.config/omarchy/plugins/jimmy.workspaces/`. Port of the Mac workspace tiles without the rail: 42:27 tiles scaled to the bar (22px tall), 1px gap, rounded row ends, 18px numbers, window count as a segmented bar flush with the tile's left edge (1 short centred segment; 2-4 fill the height, gaps show the count; cap 4), sliding accent tile with squash/stretch anchored to the bottom, Mac number wiggle (-16/+13/-8/+4, 1.22 pop, ~400ms). After the row: 1px divider, then a muted drawn layout icon (floating: overlapping squares, tiling: split panes, scrolling: card strip), live on Super+L (IPC target `omarchy.workspaces refresh`), same wiggle on change.
- `config/omarchy/shell.json` — bar layout using `jimmy.workspaces`.

Disable / revert to stock: in `~/.config/omarchy/shell.json` change `"jimmy.workspaces"` to `"omarchy.workspaces"`, then `omarchy restart shell` (never `refresh`).
Plugin file edits need `omarchy restart shell` to show in the live bar.

Battery: `plugins/jimmy.power/` is stock `omarchy.power` with the bar button swapped for a text-only one: the percent alone, no icon (UPower bindings, no polling); the panel is unchanged. Revert: in `shell.json` change `"jimmy.power"` back to `"omarchy.power"`.

World clock (`omarchy.elsewhen`) removed from `centerEnd` in `shell.json`. Restore: `omarchy bar put omarchy.elsewhen --section centerEnd --index 0` (its city list is in the backup `20261207-111143-thinkpad-no-batt-icon-no-worldclock/shell.json`).

Menubar font: `plugins/jimmy.thinkpad-bar/` is stock `omarchy.bar` (Bar.qml + BarModel.js) with one line changed, `fontFamily: "SF Compact Display"` (Medium); active via `omarchy bar use jimmy.thinkpad-bar`. `config/fontconfig/conf.d/60-sf-compact-display-thin.conf` (live in `~/.config/fontconfig/conf.d/`) gives the Thin face its own family so Qt can't pick Medium. Font files (Thin + Medium) are in `~/.local/share/fonts/`, not in git. Switch to the thin face: set `fontFamily` to `"SF Compact Display Thin"`. Revert to stock: `omarchy bar use omarchy.bar`. The clone does not follow stock bar updates; re-clone after an Omarchy update if needed.

HEY removed (2026-12-07): `omarchy-webapp-remove HEY` (desktop entry + icon; mailto now opens Zen), and its three preinstalled binds unbound in `~/.config/hypr/bindings.lua` (snapshot: `config/hypr/bindings.lua`): Super+Shift+C (calendar), Super+Shift+E (email), Super+Shift+Alt+E (new email). Super+Shift+C now floats the active window and puts it at 1152x648 logical at (192,108) = 1440x810 at (240,135) physical (scale 1.25), 75% and 16:9; repeat presses keep it there.

Layout (2026-12-07): left = tray + misc icons + indicators + system update; center = `jimmy.workspaces` (with its layout icon); right = `jimmy.clock`, `jimmy.power`, weather. Omarchy menu icon (`omarchy.menu`) removed; Super+Space still opens the Omarchy menu. `plugins/jimmy.clock/` is stock `omarchy.clock` with the bar label split into time and date 20px at 65% ink with a 20px gap, matching the battery percent (20px, 65%); no side margins on either widget, 20px spacer between them, so the gaps are even; formats via `timeFormat` / `dateFormat` in its shell.json entry; panel unchanged. Revert: restore `shell.json` from backup `20261207-112440-thinkpad-layout-rearrange`.

Right side (2026-12-07, latest): time, date and battery percent 20px in SF Compact Display Thin at 65% ink (rest of the bar stays Medium); `plugins/jimmy.weather/` is stock `omarchy.weather` with the icon drawn at 20px (stock fixes it at 12px), panel unchanged. Gaps ~43px logical each, evened by eye-measurement: 40px inside the clock, spacers 34 (clock-battery) and 32 (battery-weather) to cancel glyph side-bearings. Revert weather: `"jimmy.weather"` -> `"omarchy.weather"` in `shell.json`.

Pickers (2026-12-07): Alt+E = Vicinae emojis and symbols (`vicinae cmd launch core:search-emojis`), Alt+V = Vicinae clipboard history (`vicinae cmd launch clipboard:history`), in `~/.config/hypr/bindings.lua`; stock Super+Ctrl+E / Super+Ctrl+V unbound. Dictation changed 2026-12-08 (see below). Hyprland's ALT modifier is either Alt key, so Right Alt+E / Right Alt+V also open them.

Alt+D leader (2026-12-07, `bindings.lua`, submap "leader"): T time (notification), C calendar, B battery/power, W weather, Esc or any other key leaves. Q (tray) not bound: the stock tray has no IPC or keyboard navigation; needs a tray clone. Super+D has no leader on the ThinkPad (the Mac's lives in jimmy.bar).
Super+O: rebound to `omarchy-hyprland-window-pop 1152 648`; stock 1300x900 is taller than the 864px logical screen, so the centred pinned window ran under the bar.

New floating windows (2026-12-07, `~/.config/hypr/looknfeel.lua`, snapshot `config/hypr/looknfeel.lua`): a `window.open` hook resizes/moves any floating window to 1152x648 at (192,108) logical = 1440x810 at (240,135) physical, same as Super+Shift+C (a static size rule loses to the stock 875x600 floating-window rule). The global no-border / no-titlebar change made alongside it was reverted: borders and Omarchy titlebars are stock. Helium PWA title bars (e.g. Gmail) are Helium's own frame and are left as they are.

No Omarchy titlebar on floating windows (2026-12-07, `looknfeel.lua`): a `hyprbars:no_bar` rule matching `float = true`. Borders and tiled windows unchanged; app-drawn bars (Helium web apps) are not affected. Revert: delete that block (backup `20261207-132815-thinkpad-no-titlebar-floating`).
- 2026-12-07: bar sections are floating pills (jimmy.thinkpad-bar SectionPill); bar 26 → 32px (pillGap 3). Model usage moved to far left of the bar.
- 2026-12-07: no strip fill across the top; pills carry the glass fill; pill side padding 6 → 18px; left/right sections inset 8 → 24px so pills clear the screen edges.
- 2026-12-07: pills 6px deeper (26 → 32, pillDepth); bar 32 → 38px.
- 2026-12-07: pill fill 28% theme background (fillAlpha), under the glassy blur threshold (ignore_alpha 0.3), so pills are see-through, not frosted.
- 2026-12-07: pill fill 50%; hyprland.lua layer rule raises omarchy-bar ignore_alpha to 0.55 so the 50% pills stay unblurred.
- 2026-12-07: Afterburn border and glow off (looknfeel.lua: border_size 0, no_shadow window rule). wmfeht.border-fx enabled but its window ring fails to build on Hyprland 0.57.2 (desktop/Workspace.hpp gone); panels/toasts effect only.
- 2026-12-07: Afterburn border back at 1px (looknfeel.lua), glow at its floor (afterburn GLOW_RANGE=4); no_shadow rule removed.
- 2026-12-07: Tricky Tiles installed (denonmaryland/omarchy-tricky-tiles), Lively preset as on the Mac: ttSpring mass 1 / stiffness 304.617 / dampening 26.18, scope everything, horizontal slidefade 45%. Swipes left off (stock 3-finger gestures).
- 2026-12-07: Tricky Tiles swipes on, as on the Mac: 3 fingers, horizontal = workspaces (follow fingers), vertical off.
- 2026-12-07: Tricky Tiles icon moved from the far right of the right pill into the tray (its settings panel opens from that icon, not the Style menu).
- 2026-12-07: hyprfocus built from hyprland-plugins @ 2e03a09 (pin for Hyprland 0.57.2) into ~/.local/lib/hypr/hyprfocus.so; hypr/hyprfocus.lua: keyboard focus shrink 0.95, easeInOutBack in 1.5 / out 3. No hyprfocus config existed on the Mac branch.
- 2026-12-07: hyprfocus feel: shrink 0.97, plain ease in (100ms), Lively spring out (304.617/26.18, speed 3.6) instead of easeInOutBack.
- 2026-12-07: hyprfocus removed: .so deleted, hyprfocus.lua now only disables it until the next login (delete it and its require line after a restart).
- 2026-12-07: Klack prep: ~/.config/klack/cherry-mx-red = Mechvibes "CherryMX Red - PBT" (hainguyents13/mechvibes @ 48908ce) cut into per-key WAVs (key press sounds only); systemd drop-in sets KLACK_SOUNDPACK. Package install + input group pending (needs sudo).
- 2026-12-07: Klack built from source (v1.1.0, sha256 checked) into ~/.local/bin/klack: AUR PKGBUILD fails on Zig 0.17 (--global-cache-dir; wav dep uses .ReleaseSmall, renamed .small, patched in ~/.local/src/klack only). User unit ~/.config/systemd/user/klack.service. Pack names verified against klack --list-keys.
- 2026-12-07: Klack removed (no key-up sounds, thin); Mechvibes 3.5.12 AppImage (sha256 checked) in ~/.local/opt/mechvibes, linked ~/.local/bin/mechvibes, started at login from hypr/autostart.lua. Reads /dev/input (input group).
- 2026-12-07: Border FX ported to Hyprland 0.57 (patches/border-fx-hyprland-0.57.patch, applied in the plugin checkout): moved headers, ctx-based decoration/pass-element API, presentation() rounding/floatingOffset, WINDOW_STATE_PINNED, shared decoration pointer. Builds; logic tests pass; all Hyprland symbols resolve. NOT yet loaded (waits for James away from the machine).
- 2026-12-07: Afterburn border/glow off again (border_size 0, no_shadow rule); Border FX (ported) draws the ring.
- 2026-12-07: Border FX shimmer: shimmerDeg 180 (wanders the whole ring), Mac motion values shimmerHz 0.45, lobe 0.3, scale 0.75-1.45. Plugin has no steady-rotation mode.
- 2026-12-07: Border FX effect ripple; shimmerDeg back to the Mac 35.
- 2026-12-07: Border FX back to shiny, calmer: shimmerDeg 90, shimmerHz 0.35.
- 2026-12-08: Border FX ring in the theme accent (gradient/colA/colB = accent, wrap = selection), written by theme-set hook `60-border-fx-accent`, so it follows theme switches.
- 2026-12-07: Hyprimate (Ralfs3glitis/omarchy-hyprimate) installed; hyprimate @ 6077aa9 built for Hyprland 0.57.2 into ~/.local/share/hyprimate (needed nlohmann-json); loaded from hyprland.lua; window style cloth (liquid too subtle, smoke too heavy in the scrolling layout). Workspace transitions left off (Tricky Tiles keeps the workspace slide).
- 2026-12-07: Hyprimate icon moved into the tray. Note: the shell auto-reload after a shell.json layout change sometimes drops bar widgets; omarchy restart shell fixes it.
- 2026-12-07: Hyprimate removed (plugin, build, settings, load line, bar/service entries); back on the pill bar.
- 2026-12-08: dictation on Alt+Space only; Right Alt freed (stock `ALT + SPACE` and `ALT + Alt_R` dictation binds unbound in `bindings.lua`). Tap Alt+Space to start, tap again to send; or hold past 0.4s and let go to send. Logic in `bin/dictation-alt-space` (live `~/.local/bin/dictation-alt-space`; threshold `threshold_ms`), asks `superwhisper status` whether it is recording. The release fires on Space (a release bind on Alt_L alone never fired). Superwhisper's own settings unchanged. Revert: delete the dictation block in `bindings.lua`, `hyprctl reload` (stock binds return).
- 2026-12-08: `bin/omarchy-kbd-backlight` (live `~/.local/bin/`): ThinkPad version of the build start/end command (`hold` / `release` / `status`). Wraps stock `omarchy-brightness-keyboard off/restore` on `tpacpi::kbd_backlight`; a `hold` auto-restores after 4 h (user timer `omarchy-kbd-hold-expiry`). No ambient-light daemon (no sensor). A lock + wake during a build restores the backlight early (shares the stock save file).
- 2026-12-08: Alt+C centers the active floating window at its current size (`hl.dsp.window.center()`, `bindings.lua`). Super+Shift+C label spelled "Center". Note: Super+-/= (width) and Super+Shift+-/= (height) already resize a floating window around its center (stock binds; Alt = 25px, Ctrl = 300px steps).
