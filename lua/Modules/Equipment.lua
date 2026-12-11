--- Equipment manager replacement.
---@module Equipment

local _, addon = ...

local C = C_EquipmentSet

local Equipment = {}

local function select_slots_for_save(selected_slots)
    C.ClearIgnoredSlotsForSave()
    addon.Items.ForAllEquipment(function(slot)
        local selected = false
        for _, selected_slot in ipairs(selected_slots) do
            if selected_slot == slot then
                selected = true
                break
            end
        end
        if not selected then
            C.IgnoreSlotForSave(slot)
        end
    end)
end

function Equipment.SaveSet(name)
    local id = C.GetEquipmentSetID(name)
    if not id then
        C.CreateEquipmentSet(name)
        id = C.GetEquipmentSetID(name)
    end

    addon.Items.ForEffectiveEquipment(function(slot)
        if not GetInventoryItemID('player', slot) then
            C.IgnoreSlotForSave(slot)
        end
    end)

    C.SaveEquipmentSet(id)
    C.ClearIgnoredSlotsForSave()
    addon.Output.Chat('Created equipment set: ' .. name)
end

function Equipment.RemoveSet(name)
    local id = C.GetEquipmentSetID(name)
    C.DeleteEquipmentSet(id)
    addon.Output.Chat('Deleted equipment set: ' .. name)
end

function Equipment.SelectSlots(slots)
    for _, slot in ipairs(slots) do
        if not tonumber(slot) then
            return
        end
    end
    select_slots_for_save(slots)
end

function Equipment.SelectWeaponSlots()
    select_slots_for_save({
        INVSLOT_MAINHAND,
        INVSLOT_OFFHAND,
        INVSLOT_RANGED,
        INVSLOT_AMMO,
    })
end

function Equipment.SelectArmorSlots()
    select_slots_for_save({
        INVSLOT_HEAD,
        INVSLOT_NECK,
        INVSLOT_SHOULDER,
        INVSLOT_CHEST,
        INVSLOT_WAIST,
        INVSLOT_LEGS,
        INVSLOT_FEET,
        INVSLOT_WRIST,
        INVSLOT_HAND,
        INVSLOT_FINGER1,
        INVSLOT_FINGER2,
        INVSLOT_BACK,
    })
end

function Equipment.ResetSlots()
    select_slots_for_save({})
end

function Equipment.ListSets()
    local ids = C.GetEquipmentSetIDs()
    for _, id in ipairs(ids) do
        local name = C.GetEquipmentSetInfo(id)
        addon.Output.Chat(name)
    end
end

addon.Equipment = Equipment
