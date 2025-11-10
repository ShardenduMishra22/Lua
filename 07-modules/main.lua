-- Example of using modules

print("=== Using Calculator Module ===\n")

local calc = require("calculator")

print("Calculator version:", calc._VERSION)

-- Test calculator functions
print("10 + 5 =", calc.add(10, 5))
print("10 - 5 =", calc.subtract(10, 5))
print("10 * 5 =", calc.multiply(10, 5))
print("10 / 5 =", calc.divide(10, 5))

-- Test error handling
local result, err = calc.divide(10, 0)
if not result then
    print("Error:", err)
end

print("\n=== Using String Utils Module ===\n")

local strutils = require("stringutils")

print("String utils version:", strutils._VERSION)

-- Test string functions
local text = "hello,world,lua,programming"
local parts = strutils.split(text, ",")
print("Split result:")
for i, part in ipairs(parts) do
    print(i, part)
end

print("\nTrim: '" .. strutils.trim("  hello  ") .. "'")
print("Capitalize:", strutils.capitalize("hello"))
print("Title case:", strutils.titleCase("hello lua world"))
print("Starts with 'hel':", strutils.startsWith("hello", "hel"))
print("Ends with 'lo':", strutils.endsWith("hello", "lo"))
print("Reverse:", strutils.reverse("hello"))
print("Count 'l' in 'hello':", strutils.count("hello", "l"))
