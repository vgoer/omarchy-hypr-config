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


-- my add
-- Window opacity, gaps and rounding are Settings › Windows
-- (omacale.lua reads them from the shell). Nothing to set here.
pcall(dofile, os.getenv("HOME") .. "/.config/omarchy/plugins/omacale.bar/omacale.lua")

-- yaocccc/picom sample.conf, retuned so it stays usable on a tiling layout.
-- The sample spring is one curve for open, close and drag. Shared like that,
-- a zoom from nothing smears the window, the linear fade outlasts the motion,
-- and a drag sits ~180px behind the pointer.
--
-- Open still zooms from the window's own center, but from 40% so the contents
-- stay readable. Close still squeezes height to the midline, damped so it
-- cannot spring through zero. Drag and border-resize use a stiffer spring
-- (about 70px behind a normal pointer) and settle in ~120ms.
-- Must stay below the omacale dofile, which sets its own window animations.

-- hl.curve("picomOpen", { type = "spring", mass = 1, stiffness = 260, dampening = 24 })
-- hl.curve("picomClose", { type = "spring", mass = 1, stiffness = 260, dampening = 32.3 })
-- hl.curve("picomMove", { type = "spring", mass = 1, stiffness = 1100, dampening = 70 })
-- hl.curve("picomFadeIn", { type = "bezier", points = { { 0.16, 0.84 }, { 0.2, 1 } } })
-- hl.curve("picomFadeOut", { type = "bezier", points = { { 0.4, 0 }, { 0.68, 0.15 } } })

-- hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, spring = "picomOpen", style = "popin 40%" })
-- hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.5, spring = "picomClose", style = "gnomed" })
-- hl.animation({ leaf = "windowsMove", enabled = true, speed = 1.2, spring = "picomMove" })

-- hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.8, bezier = "picomFadeIn" })
-- hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.2, bezier = "picomFadeOut" })

-- -- Omacale turns both off. Move tracks the pointer; resize uses the same spring.
-- hl.config({
--     misc = {
--         animate_mouse_windowdragging = true,
--         animate_manual_resizes = true,
--     },
-- })
