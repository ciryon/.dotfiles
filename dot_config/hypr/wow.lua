-- World of Warcraft: two input settings change while the game window has
-- focus, and go back to whatever the config set once it loses focus.
--
-- Key repeat: WoW runs at roughly 35-40 fps on this laptop. A held movement
-- key repeating faster than the game draws frames queues up events, so the
-- key release (and any Q/E strafe press) arrives late. Repeat is capped below
-- the frame rate while WoW is focused.
--
-- Touchpad: holding W counts as typing, which pauses the touchpad and freezes
-- the cursor while running. Disable-while-typing is turned off in WoW.
--
-- Omarchy has the same pattern for windows tagged "game" (default/hypr/apps/
-- games.lua), but Battle.net windows are not tagged, so WoW is handled here.
local WOW_CLASS = "steam_app_battlenet"
local WOW_TITLE = "World of Warcraft"
local WOW_REPEAT_RATE = 25

local saved = nil

local function is_wow(window)
  return window ~= nil and window.class == WOW_CLASS and window.title == WOW_TITLE
end

local function follow_focus(window)
  local in_wow = is_wow(window)

  if in_wow and saved == nil then
    saved = {
      repeat_rate = hl.get_config("input.repeat_rate"),
      disable_while_typing = hl.get_config("input.touchpad.disable_while_typing"),
    }
    hl.config({
      input = {
        repeat_rate = math.min(saved.repeat_rate, WOW_REPEAT_RATE),
        touchpad = { disable_while_typing = false },
      },
    })
  elseif not in_wow and saved ~= nil then
    hl.config({
      input = {
        repeat_rate = saved.repeat_rate,
        touchpad = { disable_while_typing = saved.disable_while_typing },
      },
    })
    saved = nil
  end
end

hl.on("window.active", follow_focus)

-- A reload applies the configured values again, even with WoW focused.
hl.on("config.reloaded", function()
  saved = nil
  follow_focus(hl.get_active_window())
end)
