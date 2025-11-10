-- String utilities module
local M = {}

M._VERSION = "1.0.0"

-- Split string by delimiter
function M.split(str, delimiter)
    delimiter = delimiter or ","
    local result = {}
    local pattern = string.format("([^%s]+)", delimiter)
    for match in string.gmatch(str, pattern) do
        table.insert(result, match)
    end
    return result
end

-- Trim whitespace
function M.trim(str)
    return str:match("^%s*(.-)%s*$")
end

-- Capitalize first letter
function M.capitalize(str)
    if #str == 0 then return str end
    return str:sub(1, 1):upper() .. str:sub(2):lower()
end

-- Title case (capitalize each word)
function M.titleCase(str)
    return string.gsub(str, "%a+", function(word)
        return M.capitalize(word)
    end)
end

-- Check if starts with
function M.startsWith(str, prefix)
    return str:sub(1, #prefix) == prefix
end

-- Check if ends with
function M.endsWith(str, suffix)
    return str:sub(-#suffix) == suffix
end

-- Reverse string
function M.reverse(str)
    return string.reverse(str)
end

-- Count occurrences
function M.count(str, pattern)
    local count = 0
    for _ in string.gmatch(str, pattern) do
        count = count + 1
    end
    return count
end

return M
