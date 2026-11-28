local _, addon = ...

local Items = {}

-- Equipment slots that support durability.
local durability_slots = {
    INVSLOT_HEAD,
    INVSLOT_SHOULDER,
    INVSLOT_CHEST,
    INVSLOT_WAIST,
    INVSLOT_LEGS,
    INVSLOT_FEET,
    INVSLOT_WRIST,
    INVSLOT_HAND,
    INVSLOT_MAINHAND,
    INVSLOT_OFFHAND,
    INVSLOT_RANGED,
}

function Items.ForDurabilityEquipment(callback)
    for _, slot in ipairs(durability_slots) do
        callback(slot)
    end
end

-- Equipment that carries some effective value.
local effective_slots = {
    INVSLOT_AMMO,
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
    INVSLOT_TRINKET1,
    INVSLOT_TRINKET2,
    INVSLOT_BACK,
    INVSLOT_MAINHAND,
    INVSLOT_OFFHAND,
    INVSLOT_RANGED,
}

function Items.ForEffectiveEquipment(callback)
    for _, slot in ipairs(effective_slots) do
        callback(slot)
    end
end

addon.Items = Items
