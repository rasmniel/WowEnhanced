local _, addon = ...

local Equipment = {}

function Equipment.SaveSet(name)
    local id = C_EquipmentSet.GetEquipmentSetID(name)
    if not id then
        C_EquipmentSet.CreateEquipmentSet(name)
        id = C_EquipmentSet.GetEquipmentSetID(name)
    end

    if not id then
        addon.Output.Error('Could not create equipment set ' .. name)
        return
    end

    C_EquipmentSet.ClearIgnoredSlotsForSave()
    addon.Items.ForEffectiveEquipment(function(slot)
        if not GetInventoryItemID('player', slot) then
            C_EquipmentSet.IgnoreSlotForSave(slot)
        end
    end)

    C_EquipmentSet.SaveEquipmentSet(id)
    C_EquipmentSet.ClearIgnoredSlotsForSave()
end

addon.Equipment = Equipment
