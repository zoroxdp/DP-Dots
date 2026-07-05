-- ==============================================================================
-- USER CONFIGURATION: keybinds.lua
-- ==============================================================================
-- Add your custom keybinds here.
-- These will override or add to the defaults found in ~/.config/hypr/source/
-- This file can also be managed with dusky keybinds manager from the rofi
-- menu or from dusky control center.
--
-- Syntax:
--   local mainMod = "SUPER"
--   hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
--   hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"), { description = "Launch terminal" })
--
-- NOTE: 'terminal', 'browser', etc. are globals defined in default_apps.lua.
--
-- See: https://wiki.hypr.land/Configuring/Basics/Binds/
-- ==============================================================================

-- local mainMod = "SUPER"

hl.bind(
    "SUPER + Q",
    hl.dsp.exec_cmd(terminal),
    { description = "Launch Terminal", submap_universal = true }
)

hl.bind(
    "SUPER + W",
    hl.dsp.exec_cmd(browser),
    { description = "Launch Browser", submap_universal = true }
)

hl.bind(
    "SUPER + E",
    hl.dsp.exec_cmd(fileManager),
    { description = "File Manager", submap_universal = true }
)

hl.bind(
    "SUPER + R",
    hl.dsp.exec_cmd(terminal .. " --class " .. textEditor .. " " .. textEditor),
    { description = "Open Text Editor", submap_universal = true }
)

-- [2026-05-24 23:34] UNBIND (Moved away from SRC key)
hl.unbind("SUPER + SHIFT + TAB")


-- [2026-05-24 23:34] UNBIND (Moved away from SRC key)
hl.unbind("ALT + SHIFT + TAB")





-- [2026-05-24 23:36] CUST
hl.unbind("SUPER + M")
hl.bind(     "SUPER + M",     hl.dsp.focus({ workspace = "r+1" }),     { description = "Cycle Next WS", repeating = true } )

-- [2026-05-24 23:37] CUST
hl.unbind("SUPER + N")
hl.bind(     "SUPER + N",     hl.dsp.focus({ workspace = "r-1" }),     { description = "Cycle Backward", repeating = true } )

-- [2026-05-24 23:41] CUST
hl.unbind("SUPER + SHIFT + M")
hl.bind("SUPER + SHIFT + M", hl.dsp.window.move({ workspace = "r+1"}),  { description = "Move To Next Context" })

-- [2026-05-24 23:43] CUST
hl.bind("SUPER + SHIFT + N", hl.dsp.window.move({ workspace = "r-1"}), { description = "Move to Previous Context" })

-- [2026-05-24 23:46] NEW
hl.unbind("SUPER + O")
hl.bind("SUPER + O", hl.dsp.exec_cmd(dusky_scripts .. "hyprlock/lock.sh"), { description = "Lock Screen" })

-- [2026-05-24 23:47] NEW
hl.unbind("SUPER + I")
hl.bind("SUPER + I", hl.dsp.exec_cmd("pkill rofi; " .. dusky_scripts .. "rofi/rofi_mako.sh"), { description = "Notification History" })
