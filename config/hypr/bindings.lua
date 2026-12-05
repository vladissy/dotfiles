-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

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

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- Unbind default layout switch (replaced by Shift + Alt via grp:alt_shift_toggle in input.lua).
hl.unbind("SUPER + I")

-- Windows habits pack -----------------------------------------------

-- Win+E: open file manager (like Windows Explorer).
o.bind("SUPER + E", "File manager", { launch = "nautilus" })

-- Win+L: lock the screen (like Windows). Replaces "Cycle workspace layout".
o.rebind("SUPER + L", "Lock system", "omarchy-system-lock")

-- Win+D: show desktop (toggles an empty overlay workspace, like Show Desktop).
o.bind("SUPER + D", "Show desktop", hl.dsp.workspace.toggle_special("desktop"))

-- Ctrl+Alt+Delete now opens the System menu (lock / logout / reboot) instead
-- of the default "close ALL windows" — safer for muscle memory.
o.rebind("CTRL + ALT + DELETE", "System menu", { menu = "system" })

-- Windows-style Alt+Tab: cycle windows in most-recently-used order.
-- Hold Alt, tap Tab to walk the history; Alt+Shift+Tab goes forward.
-- Replaces the defaults "Focus on next/previous window" and
-- "Reveal active window on top".
o.rebind("ALT + TAB", "Switch to previous app", "/home/vldslv/.local/bin/alt-tab next")
o.rebind("ALT + SHIFT + TAB", "Switch to next app", "/home/vldslv/.local/bin/alt-tab prev")

-- Win+Tab: Task View — every open window on every workspace.
-- Replaces the default "Next workspace" (still on Super+Shift+Tab and Super+1..0).
o.rebind("SUPER + TAB", "Task view", "/home/vldslv/.local/bin/task-view")

-- macOS habits pack -----------------------------------------------

-- Cmd+Q: quit the whole app (all its windows). Replaces "Close window",
-- which stays on Super+W. Replaces default: Close window.
o.rebind("SUPER + Q", "Quit app", "/home/vldslv/.local/bin/mac-quit")

-- Cmd+H: hide (minimize) the focused app.
o.bind("SUPER + H", "Hide app", "omarchy-hyprland-window-minimize")

-- Cmd+Ctrl+Q: lock the screen, like macOS.
o.bind("SUPER + CTRL + Q", "Lock system", "omarchy-system-lock")

-- Show WIN instead of SUPER in the keybindings menu.
o.rebind("SUPER + K", "Keybindings", "/home/vldslv/.local/bin/omarchy-menu-keybindings-win")
o.rebind("SUPER + SHIFT + SPACE", "Browser", { launch = "microsoft-edge-stable" })
