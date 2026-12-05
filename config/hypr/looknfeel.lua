-- Change the default Omarchy look'n'feel.

-- macOS look: windows sit edge to edge with no borders, rounded corners and a
-- soft shadow carrying the focus indication. A 1px transparent border stays so
-- resize-on-border keeps working.
local transparent = "rgba(00000000)"

hl.config({
  general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 1,

    col = {
      active_border = transparent,
      inactive_border = transparent,
    },

    resize_on_border = true,
    extend_border_grab_area = 12,
    hover_icon_on_border = true,
  },

  decoration = {
    -- Rounded corners, like macOS windows.
    rounding = 10,

    shadow = {
      enabled = true,
      range = 22,
      render_power = 3,
      sharp = false,
      color = "rgba(00000066)",
      color_inactive = "rgba(00000033)",
    },

    -- macOS vibrancy: blur behind translucent windows.
    blur = {
      enabled = true,
      size = 6,
      passes = 3,
      noise = 0.01,
      contrast = 1.1,
      brightness = 1.0,
    },
  },
})

-- Subtle translucency on the terminal, like a macOS terminal with vibrancy.
o.transparent_window("foot", "0.94 0.94")

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.
