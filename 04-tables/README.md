# Module 4: Tables

Tables are Lua's only data structure - but they're incredibly versatile! Learn arrays, dictionaries, sets, and more.

## Topics Covered

1. Table Basics
2. Arrays (Lists)
3. Dictionaries (Hash Maps)
4. Mixed Tables
5. Table Operations
6. Table Library
7. Metatables (Introduction)
8. Common Patterns

## 1. Table Basics

### Creating Tables

```lua
-- Empty table
local emptyTable = {}

-- Array-style
local fruits = {"apple", "banana", "orange"}

-- Dictionary-style
local person = {
    name = "Alice",
    age = 30,
    city = "NYC"
}

-- Mixed
local mixed = {
    "first",
    "second",
    key = "value",
    10,
    anotherKey = 42
}
```

### Accessing Elements

```lua
local person = {name = "Bob", age = 25}

-- Dot notation
print(person.name)

-- Bracket notation
print(person["age"])

-- Bracket notation with variable
local key = "name"
print(person[key])
```

## 2. Arrays (Lists)

Arrays in Lua start at index 1!

```lua
local numbers = {10, 20, 30, 40, 50}

-- Access by index (starts at 1!)
print(numbers[1])  -- 10
print(numbers[5])  -- 50

-- Length operator
print(#numbers)  -- 5

-- Iterate
for i, value in ipairs(numbers) do
    print(i, value)
end
```

### Adding Elements

```lua
local list = {}

-- Append
table.insert(list, "first")
table.insert(list, "second")
table.insert(list, "third")

-- Insert at position
table.insert(list, 2, "inserted")
-- list = {"first", "inserted", "second", "third"}

-- Direct assignment
list[5] = "fifth"
```

### Removing Elements

```lua
local list = {10, 20, 30, 40, 50}

-- Remove last
local last = table.remove(list)  -- Returns 50

-- Remove at position
local second = table.remove(list, 2)  -- Returns 20
```

## 3. Dictionaries (Hash Maps)

```lua
local user = {
    username = "alice123",
    email = "alice@example.com",
    age = 28
}

-- Add/modify
user.location = "Boston"
user.age = 29

-- Remove (set to nil)
user.email = nil

-- Check existence
if user.username then
    print("Username exists")
end

-- Iterate
for key, value in pairs(user) do
    print(key, "=", value)
end
```

### Keys Can Be Any Type

```lua
local strangeTable = {}

-- Number keys
strangeTable[42] = "answer"

-- String keys
strangeTable["hello"] = "world"

-- Table as key!
local keyTable = {}
strangeTable[keyTable] = "table key"

-- Function as key!
local function myFunc() end
strangeTable[myFunc] = "function key"
```

## 4. Mixed Tables

Tables can mix array and dictionary parts.

```lua
local config = {
    "item1",  -- [1]
    "item2",  -- [2]
    "item3",  -- [3]
    name = "My Config",
    version = 1.0
}

print(config[1])        -- "item1"
print(config.name)      -- "My Config"
print(#config)          -- 3 (only counts array part)
```

## 5. Table Operations

### Copying Tables

```lua
-- Shallow copy
local original = {1, 2, 3}
local copy = {}
for i, v in ipairs(original) do
    copy[i] = v
end

-- Or using table.move (Lua 5.3+)
local copy2 = {}
table.move(original, 1, #original, 1, copy2)
```

### Comparing Tables

```lua
local t1 = {1, 2, 3}
local t2 = {1, 2, 3}

print(t1 == t2)  -- false! (different references)

-- Must compare elements manually
local function tablesEqual(a, b)
    if #a ~= #b then return false end
    for i = 1, #a do
        if a[i] ~= b[i] then return false end
    end
    return true
end

print(tablesEqual(t1, t2))  -- true
```

### Nested Tables

```lua
local matrix = {
    {1, 2, 3},
    {4, 5, 6},
    {7, 8, 9}
}

print(matrix[2][3])  -- 6

-- Iterate nested
for i, row in ipairs(matrix) do
    for j, value in ipairs(row) do
        io.write(value .. " ")
    end
    print()
end
```

## 6. Table Library

Lua provides useful table functions.

```lua
local t = {30, 10, 50, 20, 40}

-- Sort
table.sort(t)
-- t = {10, 20, 30, 40, 50}

-- Custom sort
table.sort(t, function(a, b) return a > b end)
-- t = {50, 40, 30, 20, 10}

-- Concatenate
local fruits = {"apple", "banana", "orange"}
print(table.concat(fruits))          -- "applebananaorange"
print(table.concat(fruits, ", "))    -- "apple, banana, orange"
print(table.concat(fruits, " | "))   -- "apple | banana | orange"

-- Pack (Lua 5.2+)
local packed = table.pack(10, 20, 30)
-- packed = {10, 20, 30, n = 3}

-- Unpack
local a, b, c = table.unpack({10, 20, 30})
print(a, b, c)  -- 10 20 30
```

## 7. Metatables (Introduction)

Metatables let you change table behavior.

```lua
local t = {10, 20, 30}

-- Get/set metatable
local mt = {
    __index = function(table, key)
        return "Key not found: " .. key
    end
}

setmetatable(t, mt)

print(t[1])      -- 10
print(t.missing) -- "Key not found: missing"
```

More on metatables in Module 9!

## 8. Common Patterns

### Set Implementation

```lua
local set = {}

local function addToSet(s, value)
    s[value] = true
end

local function removeFromSet(s, value)
    s[value] = nil
end

local function inSet(s, value)
    return s[value] == true
end

addToSet(set, "apple")
addToSet(set, "banana")

print(inSet(set, "apple"))   -- true
print(inSet(set, "orange"))  -- false
```

### Array as Stack

```lua
local stack = {}

-- Push
table.insert(stack, "first")
table.insert(stack, "second")
table.insert(stack, "third")

-- Pop
local top = table.remove(stack)  -- "third"
```

### Array as Queue

```lua
local queue = {}

-- Enqueue
table.insert(queue, "first")
table.insert(queue, "second")

-- Dequeue
local front = table.remove(queue, 1)  -- "first"
```

### Default Values

```lua
local function makeTableWithDefaults(default)
    local t = {}
    local mt = {
        __index = function(table, key)
            return default
        end
    }
    setmetatable(t, mt)
    return t
end

local scores = makeTableWithDefaults(0)
print(scores.math)     -- 0 (default)
scores.math = 95
print(scores.math)     -- 95
print(scores.science)  -- 0 (default)
```

### Counting Occurrences

```lua
local function countOccurrences(array)
    local counts = {}
    for _, value in ipairs(array) do
        counts[value] = (counts[value] or 0) + 1
    end
    return counts
end

local numbers = {1, 2, 2, 3, 3, 3, 4, 4, 4, 4}
local counts = countOccurrences(numbers)

for num, count in pairs(counts) do
    print(num, "appears", count, "times")
end
```

## Practice Exercises

### Exercise 1: Array Utilities
Implement `map`, `filter`, and `reduce` for arrays.

### Exercise 2: Deep Copy
Write a function to deep copy a table (including nested tables).

### Exercise 3: Table Merge
Merge two tables into one.

### Exercise 4: Inventory System
Create an inventory system using tables.

## Key Takeaways

- ✅ Tables are the only data structure in Lua
- ✅ Arrays start at index 1
- ✅ Tables can mix array and hash parts
- ✅ `ipairs` for arrays, `pairs` for all keys
- ✅ Tables are passed by reference
- ✅ `#` operator for array length
- ✅ `table` library provides useful functions
- ✅ Metatables enable powerful customization

## Next Steps

Move on to [Module 5: Strings](../05-strings/README.md) to master string manipulation!
