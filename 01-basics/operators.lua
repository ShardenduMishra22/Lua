-- Lua Operators Examples

print("=== Arithmetic Operators ===\n")

local a = 10
local b = 3

print("a =", a, ", b =", b)
print("a + b =", a + b)   -- Addition
print("a - b =", a - b)   -- Subtraction
print("a * b =", a * b)   -- Multiplication
print("a / b =", a / b)   -- Division
print("a % b =", a % b)   -- Modulo (remainder)
print("a ^ b =", a ^ b)   -- Exponentiation
print("-a =", -a)         -- Negation
print("a // b =", a // b) -- Floor division (Lua 5.3+)

print("\n=== Relational Operators ===\n")

print("10 == 10:", 10 == 10)  -- Equal
print("10 ~= 5:", 10 ~= 5)    -- Not equal
print("10 > 5:", 10 > 5)      -- Greater than
print("10 < 5:", 10 < 5)      -- Less than
print("10 >= 10:", 10 >= 10)  -- Greater or equal
print("10 <= 5:", 10 <= 5)    -- Less or equal

print("\n=== Logical Operators ===\n")

print("true and false:", true and false)
print("true or false:", true or false)
print("not true:", not true)
print("not false:", not false)

-- Short-circuit evaluation
print("\nShort-circuit evaluation:")
local x = nil
print("nil or 'default':", x or "default")
print("nil and 'value':", x and "value")

local y = 5
print("5 or 'default':", y or "default")  -- Returns 5
print("5 and 'value':", y and "value")    -- Returns 'value'

print("\n=== String Concatenation ===\n")

local firstName = "John"
local lastName = "Doe"
local fullName = firstName .. " " .. lastName
print("Full Name:", fullName)

-- Number concatenation (automatic conversion)
local age = 30
local message = "Age: " .. age
print(message)

print("\n=== Length Operator ===\n")

local str = "Hello, Lua!"
local tbl = {10, 20, 30, 40, 50}
print("String length:", #str)
print("Table length:", #tbl)

print("\n=== Operator Precedence ===\n")

-- Precedence (highest to lowest):
-- ^
-- not, -, # (unary)
-- *, /, //, %
-- +, -
-- ..
-- <, >, <=, >=, ~=, ==
-- and
-- or

local result = 2 + 3 * 4
print("2 + 3 * 4 =", result)  -- 14, not 20

result = (2 + 3) * 4
print("(2 + 3) * 4 =", result)  -- 20

result = 2 ^ 3 ^ 2
print("2 ^ 3 ^ 2 =", result)  -- 512 (right-associative)

result = (2 ^ 3) ^ 2
print("(2 ^ 3) ^ 2 =", result)  -- 64

print("\n=== Truthiness ===\n")

-- Only false and nil are falsy
-- Everything else (including 0 and "") is truthy!

if 0 then print("0 is truthy!") end
if "" then print("Empty string is truthy!") end
if false then print("This won't print") end
if nil then print("This won't print") end

-- Useful pattern: default values
local function greet(name)
    name = name or "Guest"
    print("Hello, " .. name)
end

greet("Alice")
greet()  -- Uses default
