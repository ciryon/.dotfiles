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

require("hypr.oma-cast")

-- World of Warcraft: slower key repeat and a live touchpad while it has focus.
require("hypr.wow")

-- Basecamp webapp: pseudotiled (stays in layout, not on top), taller than wide
local secrets = require("hypr.secrets")
o.window("chrome-3.basecamp.com__" .. secrets.basecamp_account .. "-Default", {
  pseudo = true,
  size = { "(monitor_h*0.5)", "(monitor_h*0.8)" },
})

-- Scratchpad: seed ghostty + tmux-dashboard first time Super+S opens it.
local SCRATCH = "special:scratchpad"
hl.on("workspace.created", function(ws)
  if ws and ws.name == SCRATCH and ws.is_empty then
    hl.exec_cmd(
      o.launch("ghostty --class=com.ciryon.scratchpad --window-decoration=none --font-size=16 -e tmux-dashboard --session 'Puls *' --remote pulsserver"),
      { workspace = SCRATCH .. " silent" }
    )
  end
end)
-- No titlebar: Omarchy gives every floating window one.
o.window("com.ciryon.scratchpad", {
  float = true,
  center = true,
  size = { "(monitor_w*0.6)", "(monitor_h*0.4)" },
  ["hyprbars:no_bar"] = true,
})

-- Home Assistant dashboard (Super+Shift+H, see bindings.lua).
o.window("com.ciryon.hadash", {
  float = true,
  center = true,
  size = { "(monitor_w*0.5)", "(monitor_h*0.7)" },
  ["hyprbars:no_bar"] = true,
})
