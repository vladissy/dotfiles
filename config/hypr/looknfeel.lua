-- Change the default Omarchy look'n'feel.
-- Optimized for smoothness on AMD iGPU (Cezanne/Vega) @ 144Hz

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

    -- Allow tearing for lower latency (works great with VRR)
    allow_tearing = true,
    resize_on_border = true,
    extend_border_grab_area = 12,
    hover_icon_on_border = true,
    layout = "dwindle",
  },

  decoration = {
    -- Subtle rounding (6px instead of 10px) - cheaper with blur/shadows
    rounding = 6,

    -- Disable shadows entirely - biggest perf win on iGPU
    shadow = {
      enabled = false,
    },

    -- Disable blur - major perf cost on AMD iGPU
    -- If you really want some blur, use: enabled = true, size = 3, passes = 1
    blur = {
      enabled = false,
    },
  },

  animations = {
    enabled = true,
  },
})

-- Faster, snappier animations (lower speed = faster)
hl.curve("snappy", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("smooth", { type = "bezier", points = { { 0.25, 0.1 }, { 0.25, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 8, bezier = "snappy" })
hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "snappy" })
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "snappy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, bezier = "snappy", style = "popin 85%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "linear", style = "popin 85%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3, bezier = "smooth" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3, bezier = "smooth" })
hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "snappy" })
hl.animation({ leaf = "fadeSwitch", enabled = false })
hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "snappy" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 5, bezier = "snappy", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 3, bezier = "linear", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "snappy" })

-- Subtle translucency on the terminal (kept from your config)
o.transparent_window("foot", "0.94 0.94")

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

-- Force disable shadow and blur (in case any toggle re-enables them)
hl.config({
  decoration = {
    shadow = { enabled = false },
    blur = { enabled = false },
  },
})
