local _, addon = ...

local Output = {}

local Colors = {
    white = { r = 1, g = 1, b = 1 },
    black = { r = 0, g = 0, b = 0 },
    red = { r = 1, g = 0, b = 0 },
    green = { r = 0, g = 1, b = 0 },
    blue = { r = 0, g = 0, b = 1 },
    orange = { r = 1, g = 0.5, b = 0 },
}

Output.Colors = Colors

--- Output an arbitrary string to the chat window.
---@param message string The message to output.
---@param color table The color of the text. Default: white.
function Output.Chat(message, color)
    local c = color or Colors.white
    DEFAULT_CHAT_FRAME:AddMessage(message, c.r, c.g, c.b)
end

--- Output an arbitrary string to the UI error frame.
---@param message string The message to output.
---@param color table The color of the text. Default: white.
function Output.Error(message, color)
    local c = color or Colors.red
    UIErrorsFrame:AddMessage(message, c.r, c.g, c.b)
end

--- Output an arbitrary string to the UI error frame.
---@param message string The message to output.
---@param color table The color of the text. Default: raid warning.
function Output.Raid(message, color)
    color = color or ChatTypeInfo['RAID_WARNING']
    RaidNotice_AddMessage(RaidWarningFrame, message, color)
end

--- Output a usage format to help the user with commands.
---@param command string The name of the command.
---@param table arguments An associative table with textual constraints for the command's arguments.
function Output.Usage(command, arguments)
    local usage = 'Usage: /' .. command
    for field, type in pairs(arguments) do
        usage = string.format('%s <%s:%s>', usage, field, type)
    end
    print(usage)
end

addon.Output = Output
