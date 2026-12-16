--- Slash commands exposed by the addon.
---@module Slash

local _, addon = ...

-- Register a slash command using an indexed table argument instead of a single string.
local function register_slash(name, handler, alias)
    RegisterNewSlashCommand(function(arg_string)
        local arg_table = {}
        for arg in string.gmatch(arg_string, '%S+') do
            table.insert(arg_table, arg)
        end
        handler(arg_string, arg_table)
    end, name, alias or name)
end

-- Camera
-- ======

--- Set the zoom of the camera absolutely.
---@function setzoom
---@tparam table args
---@tparam number args.1 zoom level
---@usage /setzoom 10
register_slash('setzoom', function(_, args)
    local target = tonumber(args[1])
    if type(target) ~= 'number' then
        return addon.Output.Usage('setzoom', { target = 'number' })
    end
    addon.Camera.SetZoom(target)
end)

-- CVar toggles
-- ============

--- Toggle a console variable between two values.
---@function togglevar
---@tparam table args
---@tparam string args.1 The variable name to toggle.
---@tparam number args.2 The initial value.
---@tparam number args.3 The target value.
---@usage /togglevar Sound_MusicVolume 1 0
register_slash('togglevar', function(_, args)
    local var, from, to = unpack(args)
    if type(var) ~= 'string' and addon.CVar.ValidateRange(from, to) then
        return addon.Output.Usage('togglevar', { var = 'string', from = 'number', to = 'number' })
    end
    addon.CVar.Toggle(var, from, to)
end)

--- Toggle the music slider.
---@function togglemusic
---@tparam table args
---@tparam number args.1 Optional initial volume level. Defaults to 0
---@tparam number args.2 Optional target volume level. Defaults to 0.3
---@usage /togglemusic 0 0.3
register_slash('togglemusic', function(_, args)
    local from, to = unpack(args)
    if addon.CVar.ValidateRange(from, to) then
        return addon.Output.Usage('togglemusic', { from = 'number', to = 'number' })
    end
    addon.CVar.Toggle('Sound_MusicVolume', from or 0, to or 0.3)
end)

--- Toggle the ambience slider.
---@function toggleamb
---@tparam table args
---@tparam number args.1 Optional initial volume level. Defaults to 0
---@tparam number args.2 Optional target volume level. Defaults to 0.3
---@usage /toggleamb 0 0.3
register_slash('toggleamb', function(_, args)
    local from, to = unpack(args)
    if addon.CVar.ValidateRange(from, to) then
        return addon.Output.Usage('toggleamb', { from = 'number', to = 'number' })
    end
    addon.CVar.Toggle('Sound_AmbienceVolume', from or 0, to or 0.3)
end)

--- Toggle the sound effects slider.
---@function togglesfx
---@tparam table args
---@tparam number args.1 Optional initial volume level. Defaults to 0.2
---@tparam number args.2 Optional target volume level. Defaults to 1
---@usage /togglesfx 0.2 1
register_slash('togglesfx', function(_, args)
    local from, to = unpack(args)
    if addon.CVar.ValidateRange(from, to) then
        return addon.Output.Usage('togglesfx', { from = 'number', to = 'number' })
    end
    addon.CVar.Toggle('Sound_SFXVolume', from or 0.2, to or 1)
end)

--- Toggle mute of all sounds.
---@function togglemute
---@usage /togglemute
register_slash('togglemute', function()
    addon.CVar.Toggle('Sound_EnableAllSound', 0, 1)
end)

--- Toggle gamepad UI.
---@function togglegamepad
---@usage /togglegamepad
register_slash('togglegamepad', function()
    addon.Gamepad.ToggleUI()
end)

-- Crafting
-- ========

-- Craft one instance of the selected poison.
---@function craftpoison
---@tparam string arg The exact name of the poison to craft
---@usage /craftpoison Instant Poison V
register_slash('craftpoison', function(arg)
    addon.Crafting.CraftPoison(arg)
end)

-- Checklist
-- =========

--- Check and output the state of an item from the inventory.
--- This function is the baseline for all other check functions.
---@function check
---@tparam string arg The exact name of the item to check
---@tparam table args
---@tparam number args.... The target count if numeric. Defaults to 20
---@usage /check Dense Dynamite 20
register_slash('check', function(arg, args)
    local target = table.remove(args)
    target = tonumber(target)
    if not target then
        target = 20
    end
    local item = arg:gsub(' ' .. target, '')
    if not item then
        return
    end
    addon.Checklist.CheckItemCount(item, target)
end)

--- Check the existence of a healing potion in the inventory.
--- Checks only the largest potion type available.
---@function checkpot
---@tparam table args
---@tparam number args.1 The target count if numeric. Defaults to 5
---@usage /checkpot 10
register_slash('checkpot', function(_, args)
    local target = args[1]
    if target then
        target = tonumber(target)
    else
        target = 5
    end
    addon.Checklist.CheckPot(target)
end)

--- Check the existence of a mana potion in the inventory.
--- Checks only the largest potion type available.
---@function checkmanapot
---@tparam table args
---@tparam number args.1 The target count if numeric. Defaults to 5
---@usage /checkmanapot 10
register_slash('checkmanapot', function(_, args)
    local target = args[1]
    if target then
        target = tonumber(target)
    else
        target = 5
    end
    addon.Checklist.CheckPot(target, true)
end)

--- Check the existence of a bandages in the inventory.
--- Checks only the largest bandage type available.
---@function checkbandage
---@tparam table args
---@tparam number args.1 The target count if numeric. Defaults to 20
---@usage /checkbandage 40
register_slash('checkbandage', function(_, args)
    local target = args[1]
    if target then
        target = tonumber(target)
    else
        target = 20
    end
    addon.Checklist.CheckBandage(target)
end)

--- Check the existence of a rogue poison type in the inventory.
--- Checks only the highest rank available of the given type.
---@function checkpoison
---@tparam table args
---@tparam Instant|Deadly|Crippling|Mind|Wound args.1 The exact poison type to check.
---@tparam number args.2 The target count if numeric. Defaults to 20
---@usage /checkpoison Instant 40
register_slash('checkpoison', function(_, args)
    local type, target = unpack(args)
    if not type then
        addon.Output.Usage('checkpoison', { poison = 'string' })
        return
    end
    if target then
        target = tonumber(target)
    else
        target = 20
    end
    addon.Checklist.CheckPoison(type, target)
end)

--- Check durability of all equipped items with durability.
---@function checkrepair
---@usage /checkrepair
register_slash('checkrepair', function()
    addon.Checklist.CheckDurability()
end)

-- Mount
-- =====

--- Mount up on a random favorited mount or dismount if already mounted.
---@function mountrandom
---@usage /mountrandom
register_slash('mountrandom', function()
    addon.Mount.RandomFavorite()
end)

-- Timer
-- =====

--- Start a combat timer using the built-in stopwatch.
--- Include an optional output text when combat starts and ends, if a label is provded.
---@function startcombat
---@tparam string arg The label to use when posting the time in the raid warning frame.
---@usage /startcombat Stealth
register_slash('startcombat', function(arg)
    addon.Timer.CombatTime(arg)
end)

-- Macro
-- =====

-- TODO: Test
register_slash('showtooltipifusable', function(arg)
    addon.Macro.ShowTooltipIfUsable(arg)
end)

-- Equipment
-- =========
-- TODO: Decomission Equipment namespace when native equipment manager is fixed.

register_slash('saveset', function(arg_string)
    addon.Equipment.SaveSet(arg_string)
end)

register_slash('removeset', function(arg_string)
    addon.Equipment.RemoveSet(arg_string)
end)

register_slash('selectslots', function(_, arg_table)
    local slots = unpack(arg_table)
    addon.Equipment.SelectsSlots(slots)
end)

register_slash('selectweapons', function()
    addon.Equipment.SelectWeaponSlots()
end)

register_slash('selectarmor', function()
    addon.Equipment.SelectArmorSlots()
end)

register_slash('resetslots', function()
    addon.Equipment.ResetSlots()
end)

register_slash('listsets', function()
    addon.Equipment.ListSets()
end)
-- Equipment
-- =========

register_slash('saveset', function(arg)
    addon.Equipment.SaveSet(arg)
end)

register_slash('removeset', function(arg)
    addon.Equipment.RemoveSet(arg)
end)

register_slash('selectslots', function(_, args)
    local slots = unpack(args)
    addon.Equipment.SelectsSlots(slots)
end)

register_slash('selectweapons', function()
    addon.Equipment.SelectWeaponSlots()
end)

register_slash('selectarmor', function()
    addon.Equipment.SelectArmorSlots()
end)

register_slash('resetslots', function()
    addon.Equipment.ResetSlots()
end)

register_slash('listsets', function()
    addon.Equipment.ListSets()
end)
