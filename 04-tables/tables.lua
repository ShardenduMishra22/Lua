-- Lua Tables Examples

print("=== Creating Tables ===\n")

-- Empty table
local empty = {}

-- Array-style
local fruits = {"apple", "banana", "orange"}

-- Dictionary-style
local person = {
    name = "Alice",
    age = 30,
    city = "New York"
}

-- Mixed
local mixed = {
    "first",
    "second",
    key = "value",
    123
}

print("\n=== Arrays (Start at 1!) ===\n")

local numbers = {10, 20, 30, 40, 50}

print("First element:", numbers[1])   -- 10, not numbers[0]!
print("Last element:", numbers[5])
print("Length:", #numbers)

-- Iterate with ipairs
print("\nIterating array:")
for i, value in ipairs(numbers) do
    print(i, value)
end

print("\n=== Adding/Removing Array Elements ===\n")

local list = {"a", "b", "c"}

-- Append
table.insert(list, "d")
print("After insert:", table.concat(list, ", "))

-- Insert at position
table.insert(list, 2, "X")
print("After insert at 2:", table.concat(list, ", "))

-- Remove last
local last = table.remove(list)
print("Removed:", last)
print("After remove:", table.concat(list, ", "))

-- Remove at position
local second = table.remove(list, 2)
print("Removed at 2:", second)
print("After remove at 2:", table.concat(list, ", "))

print("\n=== Dictionaries ===\n")

local user = {
    username = "alice123",
    email = "alice@example.com",
    age = 28
}

-- Access
print("Username:", user.username)
print("Email:", user["email"])

-- Add/modify
user.location = "Boston"
user.age = 29

-- Remove (set to nil)
user.email = nil

-- Iterate with pairs
print("\nUser data:")
for key, value in pairs(user) do
    print(key, "=", value)
end

print("\n=== Nested Tables ===\n")

local matrix = {
    {1, 2, 3},
    {4, 5, 6},
    {7, 8, 9}
}

print("Element [2][3]:", matrix[2][3])

print("\nMatrix:")
for i, row in ipairs(matrix) do
    for j, value in ipairs(row) do
        io.write(value .. " ")
    end
    print()
end

print("\n=== Table Library Functions ===\n")

-- Sort
local nums = {30, 10, 50, 20, 40}
print("Original:", table.concat(nums, ", "))

table.sort(nums)
print("Sorted:", table.concat(nums, ", "))

table.sort(nums, function(a, b) return a > b end)
print("Descending:", table.concat(nums, ", "))

-- Concat
local words = {"Hello", "Lua", "World"}
print("Concat:", table.concat(words))
print("With separator:", table.concat(words, " "))

-- Unpack
local a, b, c = table.unpack({10, 20, 30})
print("Unpacked:", a, b, c)

print("\n=== Common Patterns ===\n")

-- Set implementation
local set = {}
set["apple"] = true
set["banana"] = true
set["orange"] = true

print("Has apple:", set["apple"] == true)
print("Has grape:", set["grape"] == true)

-- Stack (LIFO)
local stack = {}
table.insert(stack, 1)
table.insert(stack, 2)
table.insert(stack, 3)
print("Pop:", table.remove(stack))  -- 3
print("Pop:", table.remove(stack))  -- 2

-- Queue (FIFO)
local queue = {}
table.insert(queue, "first")
table.insert(queue, "second")
table.insert(queue, "third")
print("Dequeue:", table.remove(queue, 1))  -- "first"
print("Dequeue:", table.remove(queue, 1))  -- "second"

-- Counting occurrences
local items = {1, 2, 2, 3, 3, 3}
local counts = {}
for _, item in ipairs(items) do
    counts[item] = (counts[item] or 0) + 1
end

print("\nOccurrence counts:")
for item, count in pairs(counts) do
    print(item, "appears", count, "times")
end

print("\n=== Table Copying ===\n")

local original = {1, 2, 3, 4, 5}
local copy = {}

-- Shallow copy
for i, v in ipairs(original) do
    copy[i] = v
end

print("Original:", table.concat(original, ", "))
print("Copy:", table.concat(copy, ", "))

-- They're independent
table.insert(copy, 6)
print("After modifying copy:")
print("Original:", table.concat(original, ", "))
print("Copy:", table.concat(copy, ", "))

print("\n=== ipairs vs pairs ===\n")

local mixedTable = {
    10,  -- [1]
    20,  -- [2]
    30,  -- [3]
    name = "Test",
    value = 100
}

print("Using ipairs (array part only):")
for i, v in ipairs(mixedTable) do
    print(i, v)
end

print("\nUsing pairs (all keys):")
for k, v in pairs(mixedTable) do
    print(k, v)
end
