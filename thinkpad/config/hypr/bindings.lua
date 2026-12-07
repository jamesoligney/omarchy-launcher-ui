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

-- Centre the active window, floating, at 75% of the screen and exactly 16:9.
-- eDP-1 is 1920x1080 at scale 1.25 (1536x864 logical), so 1152x648 at
-- (192, 108) logical is 1440x810 at (240, 135) in real pixels. Floats with
-- "on", not "toggle", so pressing it again keeps it there.
o.bind("SUPER + SHIFT + C", "Centre floating window (16:9, 75%)", function()
  hl.dispatch(hl.dsp.window.float({ action = "on" }))
  hl.dispatch(hl.dsp.window.resize({ x = 1152, y = 648 }))
  hl.dispatch(hl.dsp.window.move({ x = 192, y = 108 }))
end)

-- Emoji and clipboard pickers are Vicinae's, on Alt+E / Alt+V (2026-12-07).
-- The stock Super+Ctrl+E / Super+Ctrl+V (Omarchy pickers) are dropped.
-- Right Alt alone is push-to-talk and Alt+Space toggles dictation; neither
-- is touched here.
hl.unbind("SUPER + CTRL + E")
hl.unbind("SUPER + CTRL + V")
o.bind("ALT + E", "Emojis and symbols (Vicinae)", "vicinae cmd launch core:search-emojis")
o.bind("ALT + V", "Clipboard history (Vicinae)", "vicinae cmd launch clipboard:history")

-- Super+O pop-out (float & pin): stock pops at 1300x900, taller than this
-- screen (1536x864 logical), so the centred window ran up under the bar.
-- 1152x648 (75%, 16:9) centres at y=108, clear of the 26px bar.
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
  o.bind("Escape", "Leave the leader", hl.dsp.submap("reset"))
  hl.bind("catchall", hl.dsp.submap("reset"))
end)
