-- Change the default Omarchy look'n'feel.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

-- New floating windows open at 75% of the screen, exactly 16:9, centred:
-- 1152x648 at (192,108) logical = 1440x810 at (240,135) physical (scale 1.25),
-- the same spot as Super+Shift+C, below the 26px bar. Done on open, not by
-- rule, because the stock floating-window size rule (875x600) wins over rules.
hl.on("window.open", function(window)
  if not window.floating then
    return
  end
  local w = "address:" .. window.address
  hl.dispatch(hl.dsp.window.resize({ x = 1152, y = 648, relative = false, window = w }))
  hl.dispatch(hl.dsp.window.move({ x = 192, y = 108, relative = false, window = w }))
end)

-- No Omarchy titlebar (hyprbars) on floating windows. Borders and tiled
-- windows are untouched; app-drawn bars (Helium web apps) are the app's own.
if hl.plugin and hl.plugin.hyprbars then
  hl.window_rule({ match = { float = true }, ["hyprbars:no_bar"] = true })
end

-- ThinkPad: Afterburn's border and glow off; wmfeht.border-fx draws the ring
-- (it reserves its own padding, so border_size 0 does not shift the layout).
-- The glow is a window rule, not decoration.shadow, because afterburn-watch
-- turns the shadow back on with hyprctl eval at every heat-level change.
hl.config({ general = { border_size = 0 } })
o.window(".*", { no_shadow = true })
