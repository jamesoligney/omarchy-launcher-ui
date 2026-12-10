-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- ThinkPad bar pills (jimmy.thinkpad-bar) fill at 50%: skip the Glassy bar's
-- blur behind anything under 55% opaque, so the pills stay see-through.
-- After the toggles so it wins over bar-glassy.lua's ignore_alpha 0.3.
hl.layer_rule({
  match = { namespace = "^omarchy-bar$" },
  ignore_alpha = 0.55,
})

-- wmfeht.border-fx (Omarchy plugin control plane; pcall if the file is missing)
pcall(require, "hypr.border-fx")

do local d = debug.getinfo(1, "S").source:match("^@(.*/)") or os.getenv("HOME") .. "/.config/hypr/"; local p = d .. "tricky-tiles.lua"; local f = io.open(p); if f then f:close(); dofile(p) end end -- Tricky Tiles (remove via its panel)

-- hyprfocus: focus shrink-and-bounce (see hypr/hyprfocus.lua)
pcall(require, "hypr.hyprfocus")

-- SwayNC glass: blur behind toasts and the notification centre only where painted.
hl.layer_rule({ match = { namespace = "^swaync-(notification-window|control-center)$" }, blur = true, ignore_alpha = 0.3 })
-- Same glass for the centred Alt+D panels.
hl.layer_rule({ match = { namespace = "^omarchy-(keyboard-panel|tray-overlay)$" }, blur = true, ignore_alpha = 0.3 })

-- Rounded corners and a gap between windows only. Last, so it wins over the
-- toggles (window-no-gaps zeroes both); edge gaps and borders stay theirs.
hl.config({ general = { gaps_in = 4 }, decoration = { rounding = 12 } })
o.window({ tag = "pop" }, { rounding = 12 })
