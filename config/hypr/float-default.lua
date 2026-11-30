-- Floating default (bar brief Q8, Stage 18): a window that floats starts at
-- this size, centred on the monitor's usable area (below the bar's reserve).
--
-- Inheritance (2026-11-27): a new window follows its workspace's mode. A
-- fresh workspace starts floating (Omarchy's default workspace layout is set
-- to floating: ~/.local/state/omarchy/workspace-layouts/default.lua), and
-- Super+L moves it on to tiling or scrolling. On a floating workspace windows
-- open, arrive and come back from fullscreen floating at this size, centred;
-- on a tiled or scrolling one they tile. Omarchy's workspace-modes module
-- does the floating and tiling; this file sizes what floats and tiles what
-- the module does not own.
-- Change the size here, in one place. 1100x619 is measured from the Zen
-- window James sized by hand (Stage 20). Centred on the usable area (below
-- the 32px notch reserve, above the 46px bottom bar, 2026-11-30), it lands
-- at about (314, 242) (it was (314, 286) under the 75px top bar).
o.float_default = { width = 1100, height = 619 }

local size = { o.float_default.width, o.float_default.height }
-- Windows the default sizes carry this tag, so a workspace switched to
-- floating can tell them from dialogs and apps that size themselves.
local TAG = "float-default"

-- Special workspaces lay their windows out themselves: the quake console is
-- a half-height panel sized by its gaps, the scratchpad a full screen, the
-- screensaver and share overlays their own. A workspace selector tells them
-- apart as a class -- s[false] is every ordinary workspace -- so the default
-- never reaches one, however it opens (Stage 27).
local ORDINARY = "s[false]"

-- Plain hl.window_rule, not o.window: o.window would file these matches in
-- Omarchy's o.floating_apps, whose patterns its floating mode builds on.

-- The stock picture-in-picture overlays keep their own place: the plain one is
-- Omarchy's pip-tagged window, Google Meet's is its browser tag plus a
-- "Meet - ..." title. Both get this marker, so one exact tag excludes them
-- and no other window is touched. Stock gives them their own size, pin and
-- corner (Stage 27).
local PIP_TAG = "pip-meet"
hl.window_rule({ match = { tag = "pip" }, tag = "+" .. PIP_TAG })
hl.window_rule({ match = { tag = "chromium-based-browser", title = "^Meet - .+" }, tag = "+" .. PIP_TAG })

-- Windows that open floating: Omarchy's floating-window tag (its terminals,
-- btop, file pickers, previews, mpv, imv...). Loaded after Omarchy's
-- defaults, so it replaces the stock 875x600. A rule matching `float = true`
-- does not fire for windows floated by another rule, so the tag is the
-- match; dialogs an app floats itself keep the size the app asks for.
hl.window_rule({ match = { tag = "floating-window", workspace = ORDINARY }, size = size, center = true, tag = "+" .. TAG })

local function place(window)
  local target = "address:" .. window.address
  hl.dispatch(hl.dsp.window.resize({ x = size[1], y = size[2], relative = false, window = target }))
  hl.dispatch(hl.dsp.window.center({ window = target }))
end

local function has_tag(window, name)
  for _, tag in ipairs(window.tags or {}) do
    if tag == name or tag == name .. "*" then return true end
  end
  return false
end

-- Which windows keep their own size. Hyprland's Lua cannot ask a window
-- whether it is a dialog (no modal or parent field, and window queries take
-- no modal filter), so a window is classed as it opens, when the rules have
-- just fired: one that opened floating without the default rule or Omarchy's
-- floating-window tag floated on its own account (a dialog or popup Hyprland
-- floated, a modal, an app with its own float rule) and is tagged
-- SELF_FLOATED, for good. Every other window is a normal app window,
-- including ones open since before this existed. Apps with their own stock
-- float size are also recognised by o.floating_apps, for older windows.
local SELF_FLOATED = "self-floated"
local FLOATING_WS = "omarchy-floating-workspace"
-- A window the user floated with Super+T, as opposed to one the default
-- floated as it opened. A special workspace keeps a manual float as it is;
-- the default's float is given back to the workspace's own layout (Stage 27).
local USER_FLOATED = "user-floated"

local function special_workspace(workspace)
  local id = workspace and tonumber(workspace.id)
  return id ~= nil and id < 1
end

local function own_float_size()
  local set = {}
  for key, list in pairs({ class = o.floating_apps.class, title = o.floating_apps.title }) do
    for _, pattern in ipairs(list or {}) do
      local ok, found = pcall(hl.get_windows, { [key] = pattern })
      if ok then for _, w in ipairs(found) do set[w.address] = true end end
    end
  end
  return set
end

local function keeps_own_size(window, own)
  return (window.fullscreen or 0) ~= 0 or has_tag(window, SELF_FLOATED) or own[window.address]
end

-- A new app window on a floating workspace ends at the default, however it
-- mapped: Omarchy's mode floats it the stock way (its size, a cascade), and
-- one that asks to open maximized (Helium remembers its last window as
-- maximized) can map tiled. So the window is classed at once, and a moment
-- later, once the mode has run, a normal app window on a floating workspace
-- is floated if still tiled and set to the default. On a tiled or scrolling
-- workspace it is left to tile, Helium included.
local function window_at(address)
  for _, w in ipairs(hl.get_windows()) do
    if w.address == address then return w end
  end
end

hl.on("window.open", function(window)
  local id = window.workspace and tonumber(window.workspace.id)
  if id and id < 1 then
    -- A stock workspace rule can move a window onto a special workspace after
    -- the float rules have run (a share window, "special silent"). The
    -- workspace lays it out itself: give back the default's float, and class
    -- a window that floated there on its own as self-floated.
    if window.floating and has_tag(window, TAG) and not has_tag(window, SELF_FLOATED)
        and not has_tag(window, USER_FLOATED) and not window.pinned and (window.fullscreen or 0) == 0 then
      hl.dispatch(hl.dsp.window.float({ action = "off", window = "address:" .. window.address }))
    elseif window.floating and not has_tag(window, TAG) and not has_tag(window, "floating-window")
        and not has_tag(window, "omarchy-mode-opened") then
      hl.dispatch(hl.dsp.window.tag({ tag = "+" .. SELF_FLOATED, window = "address:" .. window.address }))
    end
    return
  end
  if window.floating and not has_tag(window, TAG) and not has_tag(window, "floating-window")
      and not has_tag(window, "omarchy-mode-opened") then
    hl.dispatch(hl.dsp.window.tag({ tag = "+" .. SELF_FLOATED, window = "address:" .. window.address }))
    return
  end
  local address = window.address
  hl.timer(function()
    local w = window_at(address)
    local id = w and w.workspace and tonumber(w.workspace.id)
    if not id or id < 1 or not has_tag(w, FLOATING_WS) or keeps_own_size(w, own_float_size()) then return end
    if not w.floating then
      hl.dispatch(hl.dsp.window.float({ action = "on", window = "address:" .. address }))
    end
    place(w)
  end, { type = "oneshot", timeout = 30 })
end)

-- A workspace switching to floating resets its windows to the default size,
-- centred, every time (Stages 21-22): Super+L / the layout toggle (both
-- o.workspace_mode) and a changed default applied on reload (the module's
-- apply). Omarchy marks every window on a floating workspace with a tag that
-- survives reloads, so the windows that just gained it are the ones that
-- just switched; a reload that only restores saved modes resets nothing.
-- Every normal app window on the workspace is reset, whatever floated it.
local function on_floating()
  local seen = {}
  for _, window in ipairs(hl.get_windows({ tag = FLOATING_WS })) do seen[window.address] = true end
  return seen
end

local function reset_switched(before)
  local own = own_float_size()
  for _, window in ipairs(hl.get_windows({ tag = FLOATING_WS })) do
    if not before[window.address] and not keeps_own_size(window, own) then place(window) end
  end
end

-- The other way (Stage 24): a workspace switched to a tiled layout tiles
-- its normal app windows. Omarchy's mode only tiles windows it floated
-- itself; this also tiles ones floated by Super+T or by the old global
-- default. Dialogs, apps that size themselves, fullscreen and pinned windows
-- are left as they are.
local function tile_switched(spec)
  if type(spec) ~= "table" or not spec.workspace or spec.mode == "floating" then return end
  local own = own_float_size()
  for _, window in ipairs(hl.get_windows({ workspace = tostring(spec.workspace) })) do
    if window.floating and not window.pinned and not keeps_own_size(window, own) then
      hl.dispatch(hl.dsp.window.float({ action = "off", window = "address:" .. window.address }))
    end
  end
end

local function resetting(fn)
  return function(spec, ...)
    local before = on_floating()
    local result = fn(spec, ...)
    reset_switched(before)
    tile_switched(spec)
    return result
  end
end

-- The module defines o.workspace_mode when it loads, so load it first.
local modes = require("default.hypr.workspace-modes")
o.workspace_mode = resetting(o.workspace_mode)
modes.apply = resetting(modes.apply)

-- A window arriving on a workspace, by being moved there or by leaving
-- fullscreen, takes that workspace's mode. On a floating workspace the mode
-- floats a tiled arrival and places it the stock way one tick later; the
-- default wins: a little after the mode, it is set to the default. On a tiled
-- or scrolling workspace the mode tiles only windows it floated itself, so a
-- normal app window still floating there (Super+T, the old global default) is
-- tiled. Dialogs, apps that size themselves, pinned and fullscreen windows
-- keep their state.
local function after_mode(window)
  local was_floating, address = window.floating, window.address
  hl.timer(function()
    local w = window_at(address)
    local id = w and w.workspace and tonumber(w.workspace.id)
    if not id or id < 1 or (w.fullscreen or 0) ~= 0 or keeps_own_size(w, own_float_size()) then return end
    if has_tag(w, FLOATING_WS) then
      if w.floating and not was_floating then place(w) end
    elseif w.floating and not w.pinned then
      hl.dispatch(hl.dsp.window.float({ action = "off", window = "address:" .. address }))
      hl.dispatch(hl.dsp.window.tag({ tag = "-" .. USER_FLOATED, window = "address:" .. address }))
    end
  end, { type = "oneshot", timeout = 30 })
end
hl.on("window.move_to_workspace", function(window, workspace)
  -- A window carried onto a special workspace (Super+Shift+Grave,
  -- Super+Alt+S) is laid out by that workspace, not floated at the default.
  -- Only a window the default floated is given back: a manual float, a
  -- dialog, a pinned or fullscreen window keeps the state it arrived with.
  if special_workspace(workspace) and has_tag(window, TAG) and not has_tag(window, SELF_FLOATED)
      and not has_tag(window, USER_FLOATED) and not window.pinned and (window.fullscreen or 0) == 0 then
    local address = window.address
    hl.timer(function()
      local w = window_at(address)
      local id = w and w.workspace and tonumber(w.workspace.id)
      if id and id < 1 and w.floating and not w.pinned and (w.fullscreen or 0) == 0 then
        hl.dispatch(hl.dsp.window.float({ action = "off", window = "address:" .. address }))
      end
    end, { type = "oneshot", timeout = 30 })
  end
  after_mode(window)
end)
hl.on("window.fullscreen", function(window) after_mode(window) end)

-- Super+T (bindings.lua): a per-window override of the workspace's mode,
-- kept until the window moves to another workspace or its workspace's mode
-- changes (both apply the mode again). Floating a window gives it the default size,
-- centred, the first time; after that it returns to the floating size and
-- place it last had (Hyprland keeps the size but not the place), so a
-- position the user set survives tiling and floating again. Per window, and
-- separate from the workspace reset above. On a special workspace the window
-- floats where it is: the workspace owns its layout and the default is not
-- its to give.
local last = {}  -- address -> { x, y, width, height } of its last float
function o.float_toggle()
  local window = hl.get_active_window()
  if not window then return end
  local address = window.address
  if window.floating then
    last[address] = { window.at.x, window.at.y, window.size.x, window.size.y }
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    hl.dispatch(hl.dsp.window.tag({ tag = "-" .. USER_FLOATED, window = "address:" .. address }))
    return
  end
  hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
  hl.dispatch(hl.dsp.window.tag({ tag = "+" .. USER_FLOATED, window = "address:" .. address }))
  if special_workspace(window.workspace) then return end
  local g = last[address]
  if g then
    hl.dispatch(hl.dsp.window.resize({ x = g[3], y = g[4] }))
    hl.dispatch(hl.dsp.window.move({ x = g[1], y = g[2] }))
  else
    place(window)
  end
end

-- A reload keeps windows as they are, so a normal app window already on a
-- special workspace (the console's agent, opened before the rules above) is
-- brought back to that workspace's layout once, on load. Same guards as a
-- move: only the default's float is given back.
for _, window in ipairs(hl.get_windows()) do
  local id = window.workspace and tonumber(window.workspace.id)
  if id and id < 1 and has_tag(window, TAG) and not has_tag(window, SELF_FLOATED)
      and not has_tag(window, USER_FLOATED) and not window.pinned and (window.fullscreen or 0) == 0 then
    hl.dispatch(hl.dsp.window.float({ action = "off", window = "address:" .. window.address }))
  end
end
