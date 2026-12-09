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
-- Your own gestures replace Omarchy's defaults.
omarchy_default_gestures = false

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

-- Re-apply volatile Eco 8-12W compositor limits on Hyprland reload if active.
-- /run/omarchy-eco-12w.active lives on tmpfs and disappears automatically on reboot.
local eco_flag = io.open("/run/omarchy-eco-12w.active", "r")
if eco_flag then
  eco_flag:close()
  hl.monitor({ output = "eDP-1", mode = "1920x1080@60.03", position = "auto", scale = 1, vrr = 0 })
  hl.config({
    animations = { enabled = false },
    decoration = {
      rounding = 0,
      shadow = { enabled = false },
      blur = { enabled = false },
    },
    misc = { vrr = 0 },
  })
end
