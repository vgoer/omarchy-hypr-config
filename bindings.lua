-- ╭─────────────────────────────────────────────────────────────────────────╮
-- │  Omacale keybindings — paste into ~/.config/hypr/bindings.lua           │
-- │  Each action is an IPC call into the running Omarchy shell:             │
-- │  omarchy-shell omacale <launcher|dashboard|session|settings|close>      │
-- │  Keys below are unbound in a stock Omarchy install. Check yours with:   │
-- │  omarchy menu keybindings --print                                       │
-- ╰─────────────────────────────────────────────────────────────────────────╯

-- ── Helpers ─────────────────────────────────────────────────────────────────
-- o.rebind is provided by Omarchy (default/hypr/helpers.lua); restated here so
-- this file is self-contained when pasted. Same arguments as o.bind.

function o.rebind(keys, description, dispatcher, options)
  hl.unbind(keys)
  o.bind(keys, description, dispatcher, options)
end

-- ── Drawers ─────────────────────────────────────────────────────────────────

o.rebind("SUPER + A", "Omacale launcher", "omarchy-shell omacale launcher")
o.bind("SUPER + D", "Omacale dashboard", "omarchy-shell omacale dashboard")
o.bind("SUPER + N", "Omacale notifications sidebar", "omarchy-shell omacale sidebar")
o.bind("SUPER + U", "Omacale quick toggles", "omarchy-shell omacale utilities")
o.bind("SUPER + SHIFT + ESCAPE", "Omacale session menu", "omarchy-shell omacale session")
o.bind("SUPER + SHIFT + I", "Omacale settings", "omarchy-shell omacale settings")
-- Serpantinum's Wi-Fi / Bluetooth / Ethernet panel, in the top-right corner.
-- The status icons and Super+Ctrl+N / B stay on the list popouts.
-- o.bind("SUPER + ALT + N", "Omacale network panel", "omarchy-shell omacale popout netorbit")

-- ── Dashboard tabs ──────────────────────────────────────────────────────────

o.bind("SUPER + ALT + D", "Omacale media", "omarchy-shell omacale dashboardTab media")
o.bind("SUPER + ALT + P", "Omacale performance", "omarchy-shell omacale dashboardTab performance")
o.bind("SUPER + E", "File manager", { omarchy = "nautilus" })

-- HyDE's game launcher, as an Omarchy overlay. Super+G is window grouping.
o.bind("SUPER + CTRL + G", "Game launcher", { panel = "goer.gamelauncher" })

-- ── Keyboard ────────────────────────────────────────────────────────────────
-- Omarchy's own SUPER + CTRL + A/B/W/P and 1..9 already open Omacale's popouts
-- (1..9 count the third-party widgets in the plugin pill). This one is the
-- bar focus mode: the bar takes the keyboard and a cursor walks its items --
-- j/k or arrows move, Enter/Space act, Menu or Shift+F10 opens a tray item's
-- menu, 1..9 switch workspace, Escape leaves. code:19 is the 0 key, which
-- Omarchy's code:10..18 loop leaves free.

o.bind("SUPER + CTRL + code:19", "Omacale bar focus", "omarchy-shell omacale barFocus")

-- Serpantinum's Wi-Fi / Bluetooth / Ethernet panel, in the top-right corner.
o.bind("SUPER + ALT + N", "Omacale network panel", "omarchy-shell omacale popout netorbit")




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


-- my add
-- Essential application bindings.
o.rebind("SUPER + RETURN", "Terminal",{
    omarchy = "terminal"
})

o.rebind("SUPER + SHIFT + RETURN", "Floating Terminal", {
    launch = "kitty --class kitty-floot"
})

o.rebind("SUPER + Q", "Browser", { omarchy = "browser" })


-- o.bind("SUPER + SHIFT + T", "btop", {
--    launch = "kitty --class btop-float btop"
-- })

o.rebind("SUPER + W", "Toggle floating/tiling", hl.dsp.window.float({
    action = "toggle"
}))


o.bind("SUPER + C", "Close window", hl.dsp.window.close())


-- 粘贴板 / clipboard
-- Send with explicit mods to the focused surface by omitting the window target,
-- so universal clipboard shortcuts reach both normal windows and focused
-- layer-shell surfaces such as Omarchy panels. A virtual keyboard (wtype) won't
-- do: the physically held SUPER merges into the injected chord at the seat.
-- The down/up split works around Hyprland send_shortcut sometimes leaving
-- synthetic key state stuck/repeating.
-- https://github.com/hyprwm/Hyprland/discussions/14099
local function send_shortcut_once(mods, key)
    return function()
        hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "down" }))

        hl.timer(function()
        hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "up" }))
        end, { timeout = 50, type = "oneshot" })
    end
end

-- Lean on the terminal tag from default/hypr/apps/terminals.lua so there's one
-- definition of what counts as a terminal. Dynamic tags carry a trailing "*".
local function active_window_is_terminal()
    local window = hl.get_active_window()
    if not window then
        return false
    end

    for _, tag in ipairs(window.tags or {}) do
        if tag:gsub("%*$", "") == "terminal" then
        return true
        end
    end

    return false
end

local function universal_clipboard_shortcut(default_mods, default_key, terminal_mods, terminal_key)
    return function()
        if active_window_is_terminal() then
        send_shortcut_once(terminal_mods, terminal_key)()
        else
        send_shortcut_once(default_mods, default_key)()
        end
    end
end

o.bind("CTRL + A", "Select all", send_shortcut_once("CTRL", "A"))
o.bind("CTRL + SHIFT + C", "Universal copy", universal_clipboard_shortcut("CTRL", "C", "CTRL SHIFT", "C"))
o.bind("CTRL + V", "Universal paste", universal_clipboard_shortcut("CTRL", "V", "CTRL SHIFT", "V"))
o.bind("CTRL + X", "Universal cut", send_shortcut_once("CTRL", "X"))
o.bind("CTRL + SHIFT + V", "Clipboard manager", { panel = "omarchy.clipboard" })

-- kando 
o.bind("CTRL + SHIFT + D", "Kando Menu", hl.dsp.global("menu.kando.Kando:example-menu"))

-- =====================================
-- Layouts
-- =====================================

local hy3 = hl.plugin.hy3

-- SUPER + SHIFT + L writes the chosen layout to this state file, so the choice
-- survives reloads, theme changes, and restarts. Default to hy3 while the
-- plugin is available, which keeps the previous behaviour.
local layout_names = { dwindle = true, scrolling = true, master = true, monocle = true, hy3 = true, ["lua:grid"] = true, ["lua:columns"] = true, ["lua:manual"] = true, ["lua:spiral"] = true}
local state_home = os.getenv("XDG_STATE_HOME")
if not state_home or state_home == "" then
    state_home = (os.getenv("HOME") or "") .. "/.local/state"
end
local layout = hy3 and "hy3" or "dwindle"
local layout_file = io.open(state_home .. "/hypr/layout", "r")
if layout_file then
    local saved = layout_file:read("*l")
    layout_file:close()
    if saved and layout_names[saved] and (saved ~= "hy3" or hy3) then
        layout = saved
    end
end

hl.config({ general = { layout = layout } })

o.bind("SUPER + SHIFT + L", "Layout picker", "$HOME/.config/hypr/scripts/layout-select.sh")

-- hy3's focus/move bindings only make sense while hy3 is the active layout;
-- otherwise Omarchy's default arrow bindings stay in place.
if hy3 and layout == "hy3" then
    -- Window focus
    o.rebind("SUPER + LEFT", "Focus left",
        hy3.move_focus("l"))

    o.rebind("SUPER + RIGHT", "Focus right",
        hy3.move_focus("r"))

    o.rebind("SUPER + UP", "Focus up",
        hy3.move_focus("u"))

    o.rebind("SUPER + DOWN", "Focus down",
        hy3.move_focus("d"))

    -- Move windows
    o.rebind("SUPER + SHIFT + LEFT", "Move window left",
        hy3.move_window("l", { once = true }))

    o.rebind("SUPER + SHIFT + RIGHT", "Move window right",
        hy3.move_window("r", { once = true }))

    o.rebind("SUPER + SHIFT + UP", "Move window up",
        hy3.move_window("u", { once = true }))

    o.rebind("SUPER + SHIFT + DOWN", "Move window down",
        hy3.move_window("d", { once = true }))

    -- Create groups
    o.bind("SUPER + CTRL + H", "Horizontal split",
        hy3.make_group("h"))

    o.bind("SUPER + CTRL + V", "Vertical split",
        hy3.make_group("v"))

    o.bind("SUPER + CTRL + T", "Tab group",
        hy3.make_group("tab"))

    -- Toggle split direction
    o.bind("SUPER + CTRL + O", "Toggle split direction",
        hy3.change_group("opposite"))

    -- Equalize window sizes
    o.bind("SUPER + CTRL + E", "Equalize windows",
        hy3.equalize({ scope = "group" }))
end
