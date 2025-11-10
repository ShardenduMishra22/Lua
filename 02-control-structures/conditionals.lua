-- Lua Conditional Statements Examples

print("=== Basic If Statement ===\n")

local age = 20

if age >= 18 then
    print("You are an adult")
end

print("\n=== If-Else Statement ===\n")

local score = 75

if score >= 60 then
    print("Passed!")
else
    print("Failed!")
end

print("\n=== If-Elseif-Else Chain ===\n")

local grade = 85

if grade >= 90 then
    print("Grade: A")
elseif grade >= 80 then
    print("Grade: B")
elseif grade >= 70 then
    print("Grade: C")
elseif grade >= 60 then
    print("Grade: D")
else
    print("Grade: F")
end

print("\n=== Nested If Statements ===\n")

local hasCar = true
local hasGas = true

if hasCar then
    if hasGas then
        print("You can drive!")
    else
        print("Need gas first")
    end
else
    print("Need a car first")
end

print("\n=== Combined Conditions ===\n")

-- Using AND
if hasCar and hasGas then
    print("Ready to drive")
end

-- Using OR
local isWeekend = false
local isHoliday = true

if isWeekend or isHoliday then
    print("No work today!")
end

-- Complex conditions
local temperature = 25
local isSunny = true

if temperature > 20 and temperature < 30 and isSunny then
    print("Perfect weather for a walk!")
end

print("\n=== Simulating Ternary Operator ===\n")

local x = 10
-- In other languages: result = (x > 5) ? "big" : "small"

-- Lua way (be careful with false/nil values)
local result = x > 5 and "big" or "small"
print("x is", result)

-- Safe alternative
local result2
if x > 5 then
    result2 = "big"
else
    result2 = "small"
end
print("x is", result2)

print("\n=== Truthiness in Lua ===\n")

-- Only false and nil are falsy
if 0 then print("0 is truthy") end
if "" then print("Empty string is truthy") end
if {} then print("Empty table is truthy") end

if not false then print("false is falsy") end
if not nil then print("nil is falsy") end
