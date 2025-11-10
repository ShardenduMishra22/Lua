-- Lua Variables and Data Types Examples

print("=== Data Types in Lua ===\n")

-- 1. NIL
local nothing = nil
print("nil type:", type(nothing), "->", nothing)

-- 2. BOOLEAN
local isTrue = true
local isFalse = false
print("boolean type:", type(isTrue), "->", isTrue)

-- 3. NUMBER
local integer = 42
local float = 3.14159
local negative = -100
local scientific = 1.5e10
local hex = 0xFF
print("number type:", type(integer), "->", integer)
print("float:", float)
print("scientific:", scientific)
print("hexadecimal:", hex)

-- 4. STRING
local singleQuote = 'Hello'
local doubleQuote = "World"
local multiline = [[
This is a
multi-line
string
]]
print("string type:", type(singleQuote), "->", singleQuote)
print("multiline:" .. multiline)

-- 5. TABLE
local simpleTable = {1, 2, 3, 4, 5}
local namedTable = {name = "Lua", year = 1993}
print("table type:", type(simpleTable))

-- 6. FUNCTION
local myFunction = function(x)
    return x * 2
end
print("function type:", type(myFunction))
print("function result:", myFunction(5))

-- 7. THREAD (Coroutine)
local co = coroutine.create(function()
    print("Coroutine running")
end)
print("thread type:", type(co))

print("\n=== Variable Scope ===\n")

-- Global variable (not recommended)
globalVariable = "I'm accessible everywhere"

-- Local variable (recommended)
local localVariable = "I'm only in this scope"

-- Demonstrating scope
do
    local blockLocal = "I only exist in this block"
    print("Inside block:", blockLocal)
end
-- print(blockLocal)  -- This would error!

print("\n=== Type Checking ===\n")
local value = 42
print("Value:", value, "Type:", type(value))

value = "Now I'm a string"
print("Value:", value, "Type:", type(value))

value = {1, 2, 3}
print("Value is table, Type:", type(value))
