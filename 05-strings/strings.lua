-- Lua Strings Examples

print("=== String Basics ===\n")

local single = 'Single quotes'
local double = "Double quotes"
local multiline = [[
This is a
multi-line
string
]]

print(single)
print(double)
print(multiline)

-- String length
print("Length of 'Hello':", #"Hello")

print("\n=== String Concatenation ===\n")

local first = "Hello"
local last = "World"
local full = first .. " " .. last
print(full)

-- With numbers
local message = "Count: " .. 42
print(message)

print("\n=== String Library Functions ===\n")

local text = "Hello, Lua!"

-- Uppercase/Lowercase
print("Upper:", string.upper(text))
print("Lower:", string.lower(text))

-- Substring
print("Sub (1,5):", string.sub(text, 1, 5))
print("Sub (8):", string.sub(text, 8))
print("Sub (-4):", string.sub(text, -4))

-- Method syntax
print("Method syntax:", text:sub(1, 5))

-- Repeat
print("Repeat:", string.rep("Ha", 3))

-- Reverse
print("Reverse:", string.reverse("Hello"))

print("\n=== Finding and Replacing ===\n")

local sentence = "The quick brown fox"

-- Find
local start, finish = string.find(sentence, "quick")
print("Found 'quick' at:", start, finish)

-- Replace
local newSentence = string.gsub(sentence, "fox", "cat")
print("Replaced:", newSentence)

-- Count replacements
local result, count = string.gsub("aaa", "a", "b")
print("Result:", result, "Count:", count)

print("\n=== Pattern Matching ===\n")

local data = "Age: 30, Score: 95"

-- Extract numbers
for num in string.gmatch(data, "%d+") do
    print("Found number:", num)
end

-- Extract words
local words = "Hello Lua World"
for word in string.gmatch(words, "%a+") do
    print("Word:", word)
end

-- Match and capture
local name, age = string.match("Name: Bob, Age: 25", "Name: (%a+), Age: (%d+)")
print("Name:", name, "Age:", age)

print("\n=== String Formatting ===\n")

local name = "Alice"
local age = 30
local height = 5.7

-- Format string
local info = string.format("Name: %s, Age: %d, Height: %.1f", name, age, height)
print(info)

-- Padding
print(string.format("|%10s|", "Hi"))      -- Right-aligned
print(string.format("|%-10s|", "Hi"))     -- Left-aligned
print(string.format("%05d", 42))          -- Zero-padded

print("\n=== Character and Byte ===\n")

-- Get character code
print("Byte of 'A':", string.byte("A"))
print("Byte of 'a':", string.byte("a"))

-- Create string from codes
local greeting = string.char(72, 101, 108, 108, 111)
print("From bytes:", greeting)

print("\n=== Common String Operations ===\n")

-- Split string
local function split(str, delimiter)
    local result = {}
    local pattern = string.format("([^%s]+)", delimiter)
    for match in string.gmatch(str, pattern) do
        table.insert(result, match)
    end
    return result
end

local fruits = split("apple,banana,orange", ",")
print("Split result:")
for i, fruit in ipairs(fruits) do
    print(i, fruit)
end

-- Trim whitespace
local function trim(str)
    return string.match(str, "^%s*(.-)%s*$")
end

print("Trimmed: '" .. trim("  Hello World  ") .. "'")

-- Starts with / ends with
local function startsWith(str, prefix)
    return string.sub(str, 1, #prefix) == prefix
end

local function endsWith(str, suffix)
    return string.sub(str, -#suffix) == suffix
end

print("Starts with 'Hel':", startsWith("Hello", "Hel"))
print("Ends with 'lo':", endsWith("Hello", "lo"))

print("\n=== Pattern Classes ===\n")

local test = "Hello123 World456"

-- %a - letters
-- %d - digits
-- %s - whitespace
-- %w - alphanumeric

print("Letters only:", string.match(test, "%a+"))
print("Digits only:", string.match(test, "%d+"))

-- Remove all digits
local noDigits = string.gsub(test, "%d", "")
print("No digits:", noDigits)

-- Capitalize first letter of each word
local function capitalize(str)
    return string.gsub(str, "%a+", function(word)
        return string.upper(string.sub(word, 1, 1)) .. string.sub(word, 2)
    end)
end

print("Capitalized:", capitalize("hello lua world"))
