-- hyprfocus was removed 2026-12-07. It cannot be unloaded mid-session (that
-- can crash Hyprland), so until the next login this switches it off if it is
-- still loaded; otherwise a reload would bring back its default flash. Once the
-- session has restarted, delete this file and its require line in hyprland.lua.
if rawget(hl, "get_loaded_plugins") ~= nil then
  for _, p in ipairs(hl.get_loaded_plugins()) do
    if p.name == "hyprfocus" then
      hl.config({ plugin = { hyprfocus = { enable = false } } })
    end
  end
end
