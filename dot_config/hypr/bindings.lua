local secrets = require("hypr.secrets")
-- Personal keybindings.
--
-- Omarchy's defaults are loaded before this file, so any key that Omarchy
-- already binds must be released with hl.unbind before it can be reused.
-- Bindings that merely repeated an Omarchy default were dropped during the
-- 4.0 port; only genuine differences live here.

local home = os.getenv("HOME")

-- Terminal ------------------------------------------------------------------

-- Omarchy default is `tmux attach || tmux new -s Work`, which reattaches to an
-- existing session. tmux-session-start instead always creates a new one, named
-- "Puls <weekday>" for the first of the day and "Personal", "Personal 2", ...
-- after that. It also renames a work session left running overnight to today's
-- weekday.
hl.unbind("SUPER + ALT + RETURN")
o.bind("SUPER + ALT + RETURN", "Tmux", "omarchy-launch-terminal tmux-session-start")


hl.unbind("SUPER + CTRL + RETURN")
o.bind("SUPER + CTRL + RETURN", "Tmux", "omarchy-launch-terminal ssh -t pulsserver tmux new-session -A -s Work")
-- Applications --------------------------------------------------------------

-- Was: Docker (lazydocker)
hl.unbind("SUPER + SHIFT + D")
o.bind(
  "SUPER + SHIFT + D",
  "Discord",
  { webapp = "https://discord.com/channels/" .. secrets.discord_channel }
)

-- Was: Nautilus file manager. Now replaced by Strata
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "Strata file manager", "strata")

-- Was: New email
hl.unbind("SUPER + SHIFT + ALT + E")
o.bind("SUPER + SHIFT + ALT + E", "Gmail", { webapp = "https://gmail.com" })

-- Was: Calendar (HEY calendar, unused)
hl.unbind("SUPER + SHIFT + C")
o.bind("SUPER + SHIFT + C", "Basecamp", { webapp = "https://3.basecamp.com/" .. secrets.basecamp_account })

-- Was: Calendar (HEY email, unused)
hl.unbind("SUPER + SHIFT + E")
o.bind("SUPER + SHIFT + E", "Email", "omarchy-launch-terminal aerc")
--
-- Was: Signal
hl.unbind("SUPER + SHIFT + G")
o.bind("SUPER + SHIFT + G", "GitHub", {
  webapp = "https://github.com/pulls?q=is%3Aopen+is%3Apr+archived%3Afalse+org%3Apulssolutions",
})

-- Was: Google Maps
hl.unbind("SUPER + SHIFT + S")
o.bind("SUPER + SHIFT + S", "Sprint Backlog", {
  webapp = "https://github.com/orgs/pulssolutions/projects/1",
})

-- Was: YouTube as an Omarchy webapp. Use the separate personal Chromium
-- profile so it runs signed in to the personal Google account.
hl.unbind("SUPER + SHIFT + Y")
o.bind(
  "SUPER + SHIFT + Y",
  "YouTube",
  'uwsm-app -- /usr/bin/chromium --user-data-dir="'
  .. home
  .. '/.config/chromium-personal" --new-window "https://youtube.com/"'
)

-- Home Assistant dashboard TUI (hadash) in a floating Ghostty window, sized by
-- the com.ciryon.hadash rule in hyprland.lua. HA_URL and HA_TOKEN come from the
-- HomeAssistant repo's .secrets file.
o.bind(
  "SUPER + SHIFT + H",
  "Home Assistant",
  "uwsm-app -- ghostty --class=com.ciryon.hadash --window-decoration=none -e sh -c '. "
  .. home
  .. "/Coding/Personal/HomeAssistant/.secrets; HA_URL=$HOST HA_TOKEN=$TOKEN exec "
  .. home
  .. "/Coding/Personal/hadash/target/release/hadash'"
)

-- Tiling --------------------------------------------------------------------

-- Dropped from Omarchy's defaults: keeps the window tiled but at its own size.
o.bind("SUPER + P", "Pseudo window", hl.dsp.window.pseudo())

-- Mouse ---------------------------------------------------------------------

-- MX Master 3S thumb buttons, SUPER-guarded so browser back/forward still
-- works unmodified.
o.bind("SUPER + mouse:275", "Previous workspace", hl.dsp.focus({ workspace = "e-1" }))
o.bind("SUPER + mouse:276", "Next workspace", hl.dsp.focus({ workspace = "e+1" }))

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)",
    "omarchy-dictation stop")
end
