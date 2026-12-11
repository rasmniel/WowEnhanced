--- Macro meta functions
---@module Macro

local _, addon = ...

local Macro = {}

-- TODO: Test
function Macro.ShowTooltipIfUsable(spell)
    if C_Spell.IsSpellUsable(spell) then
        SetMacroSpell(GetRunningMacro(), spell)
    end
end

addon.Macro = Macro
