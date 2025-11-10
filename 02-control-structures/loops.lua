-- Lua Loops Examples

print("=== While Loop ===\n")

local i = 1
while i <= 5 do
    print("Count:", i)
    i = i + 1
end

print("\n=== Repeat-Until Loop ===\n")

local j = 1
repeat
    print("Count:", j)
    j = j + 1
until j > 5

print("\n=== Numeric For Loop ===\n")

-- Basic for loop
for k = 1, 5 do
    print("Number:", k)
end

print("\n=== For Loop with Step ===\n")

-- Count by 2s
for k = 0, 10, 2 do
    print(k)
end

-- Count backwards
print("\nCountdown:")
for k = 10, 1, -1 do
    print(k)
end
print("Blastoff!")

print("\n=== Generic For Loop - ipairs ===\n")

local fruits = {"apple", "banana", "orange", "mango"}

for index, fruit in ipairs(fruits) do
    print(index, fruit)
end

print("\n=== Generic For Loop - pairs ===\n")

local person = {
    name = "Alice",
    age = 30,
    city = "New York",
    country = "USA"
}

for key, value in pairs(person) do
    print(key .. ":", value)
end

print("\n=== Nested Loops - Multiplication Table ===\n")

for i = 1, 5 do
    for j = 1, 5 do
        io.write(string.format("%4d", i * j))
    end
    print()  -- New line
end

print("\n=== Break Statement ===\n")

for i = 1, 10 do
    if i == 6 then
        print("Breaking at", i)
        break
    end
    print(i)
end

print("\n=== Simulating Continue ===\n")

-- Print only odd numbers
for i = 1, 10 do
    if i % 2 == 0 then
        goto continue
    end
    print(i)
    ::continue::
end

print("\n=== Finding in Array with Break ===\n")

local numbers = {10, 20, 30, 40, 50}
local target = 30

for i, num in ipairs(numbers) do
    if num == target then
        print("Found", target, "at index", i)
        break
    end
end

print("\n=== Sum of Array ===\n")

local values = {5, 10, 15, 20, 25}
local sum = 0

for _, value in ipairs(values) do
    sum = sum + value
end

print("Sum:", sum)
print("Average:", sum / #values)

print("\n=== Iterating Over String Characters ===\n")

local text = "Lua"

for i = 1, #text do
    print(i, text:sub(i, i))
end
