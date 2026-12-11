--- Checklist output
---@module Checklist

local _, addon = ...

local Checklist = {}

local colors = addon.Output.Colors

local function get_item_count_by_name(name)
    local id = C_Item.GetItemInfoInstant(name)
    if not id then
        return -1
    end
    return C_Item.GetItemCount(id, false, false, false)
end

local function find_affixed_item(affixes, apply_affix)
    for _, affix in ipairs(affixes) do
        local item = apply_affix(affix)
        local count = get_item_count_by_name(item)
        if count > 0 then
            return item
        end
    end
end

local function find_suffixed_item(base, suffixes)
    return find_affixed_item(suffixes, function(suffix)
        return base .. ' ' .. suffix
    end) or base
end

local function find_prefixed_item(base, prefixes)
    return find_affixed_item(prefixes, function(prefix)
        return prefix .. ' ' .. base
    end) or base
end

local function get_severity_color(value, target)
    if value >= target then
        return colors.white
    elseif value == 0 or value == 1 or value == 2 then
        return colors.red
    elseif value <= target / 2 then
        return colors.orange
    elseif value < target then
        return colors.green
    else -- This case should never occur.
        return colors.white
    end
end

--- Output a count status for the given item compared to the target count.
---@param item string Name of the item to check.
---@param target number The target item count.
---@param not_found_message string Optional message to display when item was not found.
function Checklist.CheckItemCount(item, target, not_found_message)
    local count = get_item_count_by_name(item)
    if count <= 0 and not_found_message then
        addon.Output.Chat(not_found_message, colors.red)
    elseif count < target then
        local message = string.format('%s: %d / %d', item, count, target)
        local color = get_severity_color(count, target)
        addon.Output.Chat(message, color)
    end
    return count
end

--- Output a count status for the given potion of the detected size.
---@param target number The target potion count.
---@param mana boolean Whether the check is for mana potions.
function Checklist.CheckPot(target, mana)
    local type = mana and 'Mana' or 'Healing'
    local potion = find_prefixed_item(type .. ' Potion', { 'Major', 'Superior', 'Greater', '', 'Lesser', 'Minor' })

    local not_found = 'No ' .. type .. ' Potions found!'
    Checklist.CheckItemCount(potion, target, not_found)
end

--- Output a count status for the bandage of the detected type.
---@param target number The target bandage count.
function Checklist.CheckBandage(target)
    local bandage = find_prefixed_item(
        'Bandage',
        { 'Heavy Runecloth', 'Runecloth', 'Heavy Mageweave', 'Mageweave', 'Heavy Silk', 'Silk', 'Heavy Wool', 'Wool', 'Heavy Linen', 'Linen' }
    )

    Checklist.CheckItemCount(bandage, target, 'No bandages found!')
end

--- Output a count status for the given rogue poison key of the detected rank.
---@param type string The type key of poison to check.
---@param target number The target poison count.
function Checklist.CheckPoison(type, target)
    local poison = nil
    local label = nil
    type = string.lower(type)
    if type == 'instant' then
        label = 'Instant'
        poison = find_suffixed_item('Instant Poison', { 'VI', 'V', 'IV', 'III', 'II', '' })
    elseif type == 'deadly' then
        label = 'Deadly'
        poison = find_suffixed_item('Deadly Poison', { 'V', 'IV', 'III', 'II', '' })
    elseif type == 'wound' then
        label = 'Wound'
        poison = find_suffixed_item('Wound Poison', { 'IV', 'III', 'II', '' })
    elseif type == 'mind' then
        label = 'Mind-numbing'
        poison = find_suffixed_item('Mind-numbing Poison', { 'III', 'II', '' })
    elseif type == 'crippling' then
        label = 'Crippling'
        poison = find_suffixed_item('Crippling Poison', { 'II', '' })
    else
        addon.Output.Usage('poison', { type = 'Instant|Deadly|Wound|Mind|Crippling' })
        return
    end

    local not_found = 'No ' .. label .. ' Poison found!'
    Checklist.CheckItemCount(poison, target, not_found)
end

--- Output the average amount of durability left on equipped items.
function Checklist.CheckDurability()
    local durability = 0
    local total = 0

    addon.Items.ForDurabilityEquipment(function(slot)
        local current, maximum = GetInventoryItemDurability(slot)

        if current and maximum and maximum > 0 then
            durability = durability + current
            total = total + maximum
        end
    end)

    if total == 0 or durability == total then
        return
    end

    local percentage = math.floor((durability / total) * 100)
    local message = string.format('Repair: %d / %d%%', percentage, 100)
    local color = get_severity_color(percentage, 100)

    addon.Output.Chat(message, color)
end

function Checklist.CraftPoison(poison)
    if not C_TradeSkillUI.IsTradeSkillReady() then
        C_TradeSkillUI.OpenTradeSkill(40)
    end
    local id = C_Item.GetItemInfoInstant(name)
    for _, id in ipairs(C_TradeSkillUI.GetAllRecipeIDs()) do
        local name = C_TradeSkillUI.GetRecipeInfo(id)
        if name == poison then
            C_TradeSkillUI.CraftRecipe(id, 1)
            return
        end
    end
end

addon.Checklist = Checklist
