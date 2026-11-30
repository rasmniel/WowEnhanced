local _, addon = ...

local Mount = {}

--- This is the official way to mount by a random favorited mount.
function Mount.RandomFavorite()
    C_MountJournal.SummonByID(0)
end

addon.Mount = Mount
