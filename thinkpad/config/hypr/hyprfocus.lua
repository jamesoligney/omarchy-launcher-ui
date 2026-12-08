-- hyprfocus (hyprwm/hyprland-plugins @ 2e03a09, the pin for Hyprland 0.57.2),
-- built from ~/.local/src/hyprland-plugins/hyprfocus into ~/.local/lib/hypr.
-- A window gaining keyboard focus shrinks a little toward its centre and
-- springs back past full size before settling. Rebuild after a Hyprland update.
-- Never unload it mid-session; restart the session instead.

local SO = os.getenv("HOME") .. "/.local/lib/hypr/hyprfocus.so"

local function loaded()
  if rawget(hl, "get_loaded_plugins") == nil then return false end
  for _, p in ipairs(hl.get_loaded_plugins()) do
    if p.name == "hyprfocus" then return true end
  end
  return false
end

-- Load on hyprland.start, not during parse: a plugin's init reloads config.
if not _G.__jimmy_hyprfocus_start then
  _G.__jimmy_hyprfocus_start = true
  hl.on("hyprland.start", function()
    local f = io.open(SO, "r")
    if f and not loaded() then f:close(); hl.plugin.load(SO) end
  end)
end

if loaded() then
  hl.config({
    plugin = {
      hyprfocus = {
        enable = true,
        animate_floating = true,
        keyboard_focus_animation = "shrink",
        mouse_focus_animation = "none",
        shrink_percentage = 0.95,
      },
    },
  })
  -- easeInOutBack: overshoots past full size, then settles.
  hl.curve("hyprfocusBack", { type = "bezier", points = { { 0.68, -0.6 }, { 0.32, 1.6 } } })
  hl.animation({ leaf = "hyprfocusIn", enabled = true, speed = 1.5, bezier = "hyprfocusBack" })
  hl.animation({ leaf = "hyprfocusOut", enabled = true, speed = 3, bezier = "hyprfocusBack" })
end
