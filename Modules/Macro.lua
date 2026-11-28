local _, addon = ...

local Macro = {}

function Macro.ShowTooltipIfUsable(spell)
    if C_Spell.IsSpellUsable(spell) then
        SetMacroSpell(GetRunningMacro(), spell)
    end
end

addon.Macro = Macro
