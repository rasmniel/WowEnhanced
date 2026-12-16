--- Macro meta functions
---@module Gamepad

local _, addon = ...

local Gamepad = {}

function Gamepad.ToggleUI()
    local s = Settings.GetSetting('GAMEPAD_INTERFACE_TOGGLE')
    s.SetValue(not s.GetValue())
end

addon.Macro = Gamepad
