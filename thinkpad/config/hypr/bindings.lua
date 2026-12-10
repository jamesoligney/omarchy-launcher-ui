-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- HEY removed (2026-12-07): drop its preinstalled webapp binds.
hl.unbind("SUPER + SHIFT + C")
hl.unbind("SUPER + SHIFT + E")
hl.unbind("SUPER + SHIFT + ALT + E")

-- Center the active window, floating, at 75% of the screen and exactly 16:9.
-- eDP-1 is 1920x1080 at scale 1.25 (1536x864 logical), so 1152x648 at
-- (192, 108) logical is 1440x810 at (240, 135) in real pixels. Floats with
-- "on", not "toggle", so pressing it again keeps it there.
o.bind("SUPER + SHIFT + C", "Center floating window (16:9, 75%)", function()
  hl.dispatch(hl.dsp.window.float({ action = "on" }))
  hl.dispatch(hl.dsp.window.resize({ x = 1152, y = 648 }))
  hl.dispatch(hl.dsp.window.move({ x = 192, y = 108 }))
end)
o.bind("ALT + C", "Center floating window (keep size)", hl.dsp.window.center())

-- Emoji and clipboard pickers are Vicinae's, on Alt+E / Alt+V (2026-12-07).
-- The stock Super+Ctrl+E / Super+Ctrl+V (Omarchy pickers) are dropped.
hl.unbind("SUPER + CTRL + E")
hl.unbind("SUPER + CTRL + V")
o.bind("ALT + E", "Emojis and symbols (Vicinae)", "vicinae cmd launch core:search-emojis")
o.bind("ALT + V", "Clipboard history (Vicinae)", "vicinae cmd launch clipboard:history")

-- Dictation on Alt+Space only (2026-12-08); Right Alt is freed.
-- Tap Alt+Space to start, tap again to send. Or hold it past 0.4 s and
-- let go to send. The logic lives in ~/.local/bin/dictation-alt-space.
-- The release fires on Space, as in Omarchy's own hold binds (a release bind
-- on Alt_L alone never fired). It runs only after our own press (the Lua
-- flag), so ordinary typing never spawns anything.
hl.unbind("ALT + SPACE")
hl.unbind("ALT + Alt_R")
local dictation_held = false
local dictation_cmd = os.getenv("HOME") .. "/.local/bin/dictation-alt-space "
o.bind("ALT + SPACE", "Dictation (tap to toggle, hold to talk)", function()
  dictation_held = true
  hl.exec_cmd(dictation_cmd .. "press")
end)
local function dictation_release()
  if dictation_held then
    dictation_held = false
    hl.exec_cmd(dictation_cmd .. "release")
  end
end
o.bind("ALT + SPACE", "Dictation: let go to send", dictation_release, { release = true, transparent = true, ignore_mods = true, non_consuming = true })

-- Super+O pop-out (float & pin): stock pops at 1300x900, taller than this
-- screen (1536x864 logical), so the centered window ran up under the bar.
-- 1152x648 (75%, 16:9) centers at y=108, clear of the 26px bar.
hl.unbind("SUPER + O")
o.bind("SUPER + O", "Pop window out (float & pin)", "omarchy-hyprland-window-pop 1152 648")

-- Alt+D leader: Alt+D, then one letter. T time, C calendar, B battery,
-- W weather, Esc leave. Any bound letter resets the submap; any other key
-- leaves it too (catchall), so Alt+D alone does nothing until a letter.
o.bind("ALT + D", "Leader", hl.dsp.submap("leader"))
pcall(hl.define_submap, "leader", "reset", function()
  o.bind("T", "Time", [[notify-send -a Time "$(date '+%-I:%M %p')" "$(date '+%A %-d %B')"]])
  o.bind("C", "Calendar", "omarchy-shell shell toggle omarchy.clock")
  o.bind("B", "Battery and power", "omarchy-shell shell toggle omarchy.power")
  o.bind("W", "Weather", "omarchy-shell shell toggle omarchy.weather")
  o.bind("N", "Network", "omarchy-shell shell toggle omarchy.network")
  o.bind("Q", "Tray", "omarchy-shell jimmy.tray toggle")
  o.bind("Escape", "Leave the leader", hl.dsp.submap("reset"))
  hl.bind("catchall", hl.dsp.submap("reset"))
end)

-- Alt+L cycles the workspace layout (2026-12-08). Unlike stock Super+L, a
-- window floated by hand is tiled too when the layout turns tiled or scrolling.
o.bind("ALT + L", "Cycle workspace layout", os.getenv("HOME") .. "/.local/bin/layout-cycle")

-- close-window-or-tab: begin
-- Alt+W (2026-12-08): close-tab only. A browser gets Ctrl+W; any other
-- window: nothing. Ctrl+W goes through hl.dsp.send_key_state, not wtype:
-- wtype merges with the held Alt. Super+W / Super+Q stay the window closers.
local tab_close_browsers = {
  chromium = true, ["google-chrome"] = true, chrome = true, ["brave-browser"] = true,
  ["microsoft-edge"] = true, ["vivaldi-stable"] = true, helium = true,
  firefox = true, zen = true, librewolf = true, ["one.ablaze.floorp"] = true,
}
o.bind("ALT + W", "Close browser tab", function()
  local window = hl.get_active_window()
  if tab_close_browsers[((window and window.class) or ""):lower()] then
    hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "W", state = "down" }))
    hl.timer(function()
      hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "W", state = "up" }))
    end, { timeout = 50, type = "oneshot" })
  end
end)
-- close-window-or-tab: end

-- Notifications are SwayNC (2026-12-10); the stock shell-daemon binds are replaced.
for _, k in ipairs({ "SUPER", "SUPER + SHIFT", "SUPER + CTRL", "SUPER + ALT", "SUPER + SHIFT + ALT", "SUPER + CTRL + ALT" }) do
  hl.unbind(k .. " + comma")
end
o.bind("SUPER + N", "Notification centre", "swaync-client -t -sw")
o.bind("SUPER + comma", "Dismiss last notification", "swaync-client --close-latest -sw")
o.bind("SUPER + SHIFT + comma", "Dismiss all notifications", "swaync-client -C -sw")
o.bind("SUPER + CTRL + ALT + comma", "Toggle silencing notifications", "swaync-client -d -sw")
