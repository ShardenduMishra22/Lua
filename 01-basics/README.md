# Module 1: Lua Basics

Learn the fundamental building blocks of Lua programming.

## Topics Covered

1. Hello World
2. Comments
3. Variables and Data Types
4. Operators
5. Type Conversion
6. Input/Output

## 1. Hello World

Your first Lua program!

```lua
print("Hello, World!")
```

Run it:
```bash
lua hello.lua
```

## 2. Comments

```lua
-- This is a single-line comment

--[[
    This is a
    multi-line
    comment
--]]

--[=[
    This is a
    nested multi-line comment
    --[[ can contain other comments ]]
]=]
```

## 3. Variables and Data Types

### Variable Declaration

```lua
-- Global variable (avoid when possible)
globalVar = "I'm global"

-- Local variable (preferred)
local localVar = "I'm local"
```

### Data Types

Lua has 8 basic types:

#### 1. **nil** - Represents absence of value
```lua
local x = nil
print(type(x))  -- nil
```

#### 2. **boolean** - true or false
```lua
local isLuaAwesome = true
local isPythonBetter = false
print(type(isLuaAwesome))  -- boolean
```

#### 3. **number** - All numbers (integers and floats)
```lua
local integer = 42
local float = 3.14159
local scientific = 1.5e10
local hex = 0xFF
print(type(integer))  -- number
```

#### 4. **string** - Text data
```lua
local single = 'Single quotes'
local double = "Double quotes"
local multiline = [[
    Multiple
    lines
]]
print(type(single))  -- string
```

#### 5. **function** - First-class functions
```lua
local myFunc = function(x)
    return x * 2
end
print(type(myFunc))  -- function
```

#### 6. **table** - The only data structure
```lua
local myTable = {1, 2, 3, name = "Lua"}
print(type(myTable))  -- table
```

#### 7. **userdata** - C data
```lua
-- Used for C integration (advanced topic)
```

#### 8. **thread** - Coroutines
```lua
local co = coroutine.create(function() end)
print(type(co))  -- thread
```

## 4. Operators

### Arithmetic Operators
```lua
local a = 10
local b = 3

print(a + b)   -- Addition: 13
print(a - b)   -- Subtraction: 7
print(a * b)   -- Multiplication: 30
print(a / b)   -- Division: 3.333...
print(a % b)   -- Modulo: 1
print(a ^ b)   -- Exponentiation: 1000
print(-a)      -- Negation: -10
print(a // b)  -- Floor division: 3 (Lua 5.3+)
```

### Relational Operators
```lua
print(10 == 10)  -- Equal: true
print(10 ~= 5)   -- Not equal: true
print(10 > 5)    -- Greater than: true
print(10 < 5)    -- Less than: false
print(10 >= 10)  -- Greater or equal: true
print(10 <= 5)   -- Less or equal: false
```

### Logical Operators
```lua
print(true and false)  -- AND: false
print(true or false)   -- OR: true
print(not true)        -- NOT: false

-- Short-circuit evaluation
local x = nil
print(x or "default")  -- "default"
print(x and "value")   -- nil
```

### String Concatenation
```lua
local firstName = "John"
local lastName = "Doe"
local fullName = firstName .. " " .. lastName
print(fullName)  -- John Doe
```

### Length Operator
```lua
local str = "Hello"
local tbl = {1, 2, 3, 4, 5}
print(#str)  -- 5
print(#tbl)  -- 5
```

## 5. Type Conversion

### Number to String
```lua
local num = 42
local str = tostring(num)
print(type(str))  -- string
```

### String to Number
```lua
local str = "123"
local num = tonumber(str)
print(type(num))  -- number

-- Invalid conversion returns nil
local invalid = tonumber("abc")
print(invalid)  -- nil
```

### Automatic Conversion
```lua
-- String to number in arithmetic
print("10" + 5)  -- 15

-- Number to string in concatenation
print("Value: " .. 42)  -- Value: 42
```

## 6. Input/Output

### Output
```lua
-- Simple print
print("Hello")

-- Multiple arguments
print("Name:", "John", "Age:", 30)

-- Formatted output
local name = "Alice"
local age = 25
print(string.format("Name: %s, Age: %d", name, age))

-- Write without newline
io.write("Hello ")
io.write("World\n")
```

### Input
```lua
-- Read a line
print("Enter your name:")
local name = io.read()
print("Hello, " .. name)

-- Read a number
print("Enter a number:")
local num = io.read("*n")
print("Double: " .. (num * 2))

-- Read modes:
-- "*n"  - reads a number
-- "*a"  - reads whole file
-- "*l"  - reads a line (default)
-- "*L"  - reads a line keeping newline
-- num   - reads num characters
```

## Practice Exercises

### Exercise 1: Variable Practice
Create variables of different types and print their types.

```lua
-- Solution in exercises/01_variables.lua
```

### Exercise 2: Calculator
Write a simple calculator that takes two numbers and performs all arithmetic operations.

```lua
-- Solution in exercises/02_calculator.lua
```

### Exercise 3: User Greeting
Ask the user for their name and age, then print a personalized greeting.

```lua
-- Solution in exercises/03_greeting.lua
```

### Exercise 4: Type Detective
Write a function that takes a value and prints detailed information about its type.

```lua
-- Solution in exercises/04_type_detective.lua
```

## Common Pitfalls

1. **Global vs Local**: Always use `local` unless you need a global variable
```lua
-- Bad
x = 10

-- Good
local x = 10
```

2. **Nil vs False**: Only `false` and `nil` are false; everything else is true
```lua
if 0 then print("0 is true!") end  -- Prints!
if "" then print("Empty string is true!") end  -- Prints!
```

3. **Array Indexing**: Lua arrays start at index 1, not 0
```lua
local arr = {10, 20, 30}
print(arr[1])  -- 10 (not arr[0])
```

4. **String Concatenation**: Use `..` not `+`
```lua
local result = "Hello" .. " " .. "World"  -- Correct
-- local result = "Hello" + "World"  -- Error!
```

## Key Takeaways

- ✅ Lua has 8 basic types
- ✅ Use `local` for all variables
- ✅ `nil` and `false` are falsy; everything else is truthy
- ✅ Arrays start at index 1
- ✅ `..` for string concatenation
- ✅ `type()` to check types
- ✅ `tonumber()` and `tostring()` for conversion

## Next Steps

Move on to [Module 2: Control Structures](../02-control-structures/README.md) to learn about conditions and loops!

## Files in This Module

- `hello.lua` - Hello World example
- `variables.lua` - Variable and type examples
- `operators.lua` - All operator examples
- `io_examples.lua` - Input/output examples
- `exercises/` - Practice problems with solutions
