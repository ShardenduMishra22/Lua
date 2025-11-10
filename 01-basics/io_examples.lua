-- Lua Input/Output Examples

print("=== Basic Output ===\n")

-- Simple print
print("Hello, Lua!")

-- Multiple arguments
print("Name:", "Alice", "Age:", 25)

-- Numbers and strings together
print("The answer is", 42)

print("\n=== Formatted Output ===\n")

local name = "Bob"
local age = 30
local height = 5.9

-- Using string.format
print(string.format("Name: %s", name))
print(string.format("Age: %d", age))
print(string.format("Height: %.1f feet", height))
print(string.format("Name: %s, Age: %d, Height: %.2f", name, age, height))

-- Format specifiers:
-- %s - string
-- %d - integer
-- %f - float
-- %.2f - float with 2 decimal places
-- %x - hexadecimal
-- %o - octal

print("\n=== io.write (no newline) ===\n")

io.write("This ")
io.write("is ")
io.write("one ")
io.write("line\n")

print("\n=== Basic Input (Uncomment to test interactively) ===\n")

-- Uncomment these lines to test input:
--[[
print("Enter your name:")
local userName = io.read()
print("Hello, " .. userName .. "!")

print("Enter your age:")
local userAge = io.read("*n")
print("In 10 years, you'll be " .. (userAge + 10))
]]--

print("\n=== Read Modes ===\n")

--[[
-- "*n"  - reads a number
print("Enter a number:")
local num = io.read("*n")

-- "*l"  - reads a line (default)
print("Enter a line:")
local line = io.read("*l")

-- "*a"  - reads whole file (used with files)
-- number - reads that many characters
print("Enter 5 characters:")
io.read()  -- Clear buffer
local chars = io.read(5)
print("You entered:", chars)
]]--

print("\n=== Practical Example: Simple Calculator ===\n")

--[[
print("Enter first number:")
local num1 = io.read("*n")

print("Enter second number:")
local num2 = io.read("*n")

print("\nResults:")
print(string.format("%g + %g = %g", num1, num2, num1 + num2))
print(string.format("%g - %g = %g", num1, num2, num1 - num2))
print(string.format("%g * %g = %g", num1, num2, num1 * num2))
print(string.format("%g / %g = %g", num1, num2, num1 / num2))
]]--

print("\n=== Output to Strings ===\n")

-- Instead of printing, store in a variable
local formatted = string.format("Pi = %.5f", math.pi)
print("Stored:", formatted)

-- Build complex strings
local report = string.format([[
========== Report ==========
Name: %s
Score: %d/100
Grade: %s
Status: %s
============================
]], "Alice", 95, "A", "Passed")

print(report)
