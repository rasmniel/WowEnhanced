--- Mount actions
---@module Mount

local _, addon = ...

local Mount = {}

--- This is the official way to mount by a random favorited mount.
function Mount.RandomFavorite()
    if IsMounted() then
        Dismount()
    else
        C_MountJournal.SummonByID(0)
    end
end

addon.Mount = Mount
