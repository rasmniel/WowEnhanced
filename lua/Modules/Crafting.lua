--- Crafting shortcuts
---@module Crafting

local _, addon = ...

local Crafting = {}

--- Craft the specified poison.
---@param poison string Name of the poison to craft
function Crafting.CraftPoison(poison)
    if not C_TradeSkillUI.IsTradeSkillReady() then
        C_TradeSkillUI.OpenTradeSkill(40)
    end
    for _, id in ipairs(C_TradeSkillUI.GetAllRecipeIDs()) do
        local info = C_TradeSkillUI.GetRecipeInfo(id)
        if info then
            if info.name == poison then
                C_TradeSkillUI.CraftRecipe(id, 1)
                C_TradeSkillUI.CloseTradeSkill()
                return
            end
        end
    end
end

addon.Crafting = Crafting
