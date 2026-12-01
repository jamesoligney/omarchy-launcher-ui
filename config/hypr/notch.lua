-- The notch is always reserved (2026-11-30): monitors.lua keeps 32 at the top
-- of eDP-1, and Hyprland's true fullscreen ignores reserves, so a fullscreen
-- window there is turned into Hyprland's split state: maximized inside the
-- compositor (it keeps the top reserve, below the notch) while the app is
-- told it is fullscreen (it drops its own chrome). Super+F and fullscreen an
-- app asks for itself (a video, F11) both land in it. jimmy.bar treats the
-- app-side fullscreen as fullscreen: the bar and its bottom reserve step
-- aside, so the window gets the bottom back but never the notch.
local NOTCHED = "^eDP"

local function notched(window)
  local m = window and window.monitor
  local ok, name = pcall(function() return m.name end)
  return ok and type(name) == "string" and name:match(NOTCHED) ~= nil
end

local function is_youtube(window)
  local title = window and window.title or ""
  local class = window and window.class or ""
  return title:match("YouTube") ~= nil or class:lower():match("youtube") ~= nil
end

local function below_notch(window)
  hl.dispatch(hl.dsp.window.fullscreen_state({ internal = 1, client = 2, window = "address:" .. window.address }))
end

-- The window's state is not updated when the event fires: read it a tick later.
-- App-initiated YouTube fullscreen stays true fullscreen (0,0); all other
-- fullscreen windows keep the 32px top reserve via split fullscreen.
hl.on("window.fullscreen", function(window)
  local address = window.address
  hl.timer(function()
    for _, w in ipairs(hl.get_windows()) do
      if w.address == address and (w.fullscreen or 0) == 2 and notched(w) and not is_youtube(w) then
        below_notch(w)
      end
    end
  end, { type = "oneshot", timeout = 1 })
end)

-- Below-notch fullscreen uses internal=1 (maximized) so Hyprland keeps the
-- 32px top reserve, which would otherwise keep window borders/decorations.
-- Suppress them for that split state so fullscreen has no border or rounding.
o.window({ fullscreen_state_internal = 1, fullscreen_state_client = 2 }, {
  decorate = false,
  border_size = 0,
  rounding = 0,
})

hl.unbind("SUPER + F")
o.bind("SUPER + F", "Full screen (below the notch)", function()
  local window = hl.get_active_window()
  if not window then return end
  if (window.fullscreen or 0) ~= 0 or (window.fullscreen_client or 0) ~= 0 then
    hl.dispatch(hl.dsp.window.fullscreen_state({ internal = 0, client = 0, window = "address:" .. window.address }))
  elseif notched(window) then
    below_notch(window)
  else
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen" }))
  end
end)
