-- Simple calculator module example
local M = {}

M._VERSION = "1.0.0"

-- Private helper function
local function validate(a, b)
    return type(a) == "number" and type(b) == "number"
end

-- Public functions
function M.add(a, b)
    if not validate(a, b) then
        return nil, "Invalid input: numbers expected"
    end
    return a + b
end

function M.subtract(a, b)
    if not validate(a, b) then
        return nil, "Invalid input: numbers expected"
    end
    return a - b
end

function M.multiply(a, b)
    if not validate(a, b) then
        return nil, "Invalid input: numbers expected"
    end
    return a * b
end

function M.divide(a, b)
    if not validate(a, b) then
        return nil, "Invalid input: numbers expected"
    end
    if b == 0 then
        return nil, "Division by zero"
    end
    return a / b
end

return M
