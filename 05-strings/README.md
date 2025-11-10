# Module 5: Strings

Master string manipulation in Lua - from basic operations to pattern matching.

## Topics Covered

1. String Basics
2. String Operations
3. String Library Functions
4. Pattern Matching
5. String Formatting
6. String Conversion

## 1. String Basics

```lua
-- Creating strings
local single = 'Single quotes'
local double = "Double quotes"
local multiline = [[
    Multiple
    lines
]]

-- Escape sequences
local escaped = "Line 1\nLine 2\tTabbed"
local quote = "He said, \"Hello!\""

-- String length
print(#"Hello")  -- 5
```

## 2. String Operations

### Concatenation

```lua
local first = "Hello"
local last = "World"
local full = first .. " " .. last  -- "Hello World"

-- With numbers (automatic conversion)
local message = "Count: " .. 42
```

### Repetition

```lua
local repeated = string.rep("Ha", 3)  -- "HaHaHa"
local line = string.rep("-", 20)     -- "--------------------"
```

### Case Conversion

```lua
local text = "Hello World"
print(string.upper(text))  -- "HELLO WORLD"
print(string.lower(text))  -- "hello world"
```

### Substring

```lua
local str = "Hello, Lua!"

-- Extract substring (inclusive, 1-indexed)
print(string.sub(str, 1, 5))    -- "Hello"
print(string.sub(str, 8))       -- "Lua!"
print(string.sub(str, -4))      -- "Lua!"
print(string.sub(str, -4, -2))  -- "Lua"

-- Method syntax
print(str:sub(1, 5))  -- Same as string.sub(str, 1, 5)
```

## 3. String Library Functions

### Finding Substrings

```lua
local text = "Hello, World!"

-- Find position
local start, finish = string.find(text, "World")
print(start, finish)  -- 8 13

-- Find returns nil if not found
local pos = string.find(text, "Lua")
print(pos)  -- nil

-- Case-insensitive find
local lower = string.lower(text)
local found = string.find(lower, "world")
```

### Replacing

```lua
local text = "Hello, World!"

-- Replace (plain text)
local newText = string.gsub(text, "World", "Lua")
print(newText)  -- "Hello, Lua!"

-- Count replacements
local result, count = string.gsub("aaa", "a", "b")
print(result, count)  -- "bbb" 3

-- Limit replacements
local limited = string.gsub("aaa", "a", "b", 2)
print(limited)  -- "bba"
```

### Reverse

```lua
local text = "Hello"
print(string.reverse(text))  -- "olleH"
```

### Character and Byte

```lua
-- Get character code
print(string.byte("A"))      -- 65
print(string.byte("Hello", 2))  -- 101 (e)

-- Create string from codes
print(string.char(72, 101, 108, 108, 111))  -- "Hello"
```

## 4. Pattern Matching

Lua uses patterns (not full regex, but powerful).

### Basic Patterns

```lua
local text = "The number is 42"

-- Find number
local num = string.match(text, "%d+")
print(num)  -- "42"

-- Find word
local word = string.match(text, "%a+")
print(word)  -- "The"
```

### Pattern Classes

- `%a` - letters
- `%d` - digits
- `%s` - whitespace
- `%w` - alphanumeric
- `%p` - punctuation
- `.` - any character
- `+` - 1 or more
- `*` - 0 or more
- `-` - 0 or more (non-greedy)
- `?` - 0 or 1

```lua
-- Extract all numbers
for num in string.gmatch("10 cats and 20 dogs", "%d+") do
    print(num)
end
-- Output: 10, 20

-- Extract all words
for word in string.gmatch("Hello Lua World", "%a+") do
    print(word)
end
-- Output: Hello, Lua, World
```

### Captures

```lua
local text = "Name: Alice, Age: 30"

-- Capture groups with ()
local name, age = string.match(text, "Name: (%a+), Age: (%d+)")
print(name, age)  -- "Alice" "30"
```

### Pattern Substitution

```lua
-- Replace digits with X
local masked = string.gsub("My PIN is 1234", "%d", "X")
print(masked)  -- "My PIN is XXXX"

-- Replace with function
local capitalized = string.gsub("hello world", "%a+", function(word)
    return string.upper(string.sub(word, 1, 1)) .. string.sub(word, 2)
end)
print(capitalized)  -- "Hello World"
```

## 5. String Formatting

```lua
-- string.format (like C's printf)
local name = "Alice"
local age = 30
local height = 5.7

-- %s - string, %d - integer, %f - float
local msg = string.format("Name: %s, Age: %d, Height: %.1f", name, age, height)
print(msg)

-- Padding
print(string.format("%10s", "Hi"))       -- "        Hi"
print(string.format("%-10s", "Hi"))      -- "Hi        "
print(string.format("%05d", 42))         -- "00042"

-- Hexadecimal, octal
print(string.format("0x%X", 255))        -- "0xFF"
print(string.format("%o", 8))            -- "10"
```

## 6. String Conversion

```lua
-- Number to string
local num = 42
local str = tostring(num)

-- String to number
local str = "123.45"
local num = tonumber(str)
print(num + 10)  -- 133.45

-- Invalid conversion
local invalid = tonumber("abc")
print(invalid)  -- nil

-- With base
local hex = tonumber("FF", 16)
print(hex)  -- 255
```

## Common Patterns

### Split String

```lua
local function split(str, delimiter)
    local result = {}
    local pattern = string.format("([^%s]+)", delimiter)
    for match in string.gmatch(str, pattern) do
        table.insert(result, match)
    end
    return result
end

local parts = split("apple,banana,orange", ",")
-- {"apple", "banana", "orange"}
```

### Trim Whitespace

```lua
local function trim(str)
    return string.match(str, "^%s*(.-)%s*$")
end

print("'" .. trim("  Hello  ") .. "'")  -- "'Hello'"
```

### Check if String Starts/Ends With

```lua
local function startsWith(str, prefix)
    return string.sub(str, 1, #prefix) == prefix
end

local function endsWith(str, suffix)
    return string.sub(str, -#suffix) == suffix
end

print(startsWith("Hello", "Hel"))  -- true
print(endsWith("Hello", "lo"))     -- true
```

### Validate Email

```lua
local function isValidEmail(email)
    local pattern = "^[%w.]+@[%w]+%.%a+$"
    return string.match(email, pattern) ~= nil
end

print(isValidEmail("user@example.com"))  -- true
print(isValidEmail("invalid.email"))     -- false
```

## Practice Exercises

### Exercise 1: Word Counter
Count words in a string.

### Exercise 2: Caesar Cipher
Implement encryption/decryption.

### Exercise 3: URL Parser
Extract protocol, domain, and path from URL.

### Exercise 4: Template Engine
Simple string template with variable substitution.

## Key Takeaways

- ✅ Strings are immutable
- ✅ Use `..` for concatenation
- ✅ Strings are 1-indexed
- ✅ Pattern matching is powerful (not full regex)
- ✅ `string.format` for formatted output
- ✅ Method syntax: `str:sub()` vs `string.sub(str)`
- ✅ `%` starts pattern classes

## Next Steps

Move on to [Module 6: File I/O](../06-file-io/README.md) to learn file operations!
