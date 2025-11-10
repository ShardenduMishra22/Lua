# Module 2: Control Structures

Learn how to control the flow of your Lua programs with conditionals and loops.

## Topics Covered

1. If-Then-Else Statements
2. While Loops
3. Repeat-Until Loops
4. Numeric For Loops
5. Generic For Loops
6. Break and Goto
7. Nested Structures

## 1. If-Then-Else Statements

### Basic If
```lua
local age = 18

if age >= 18 then
    print("You are an adult")
end
```

### If-Else
```lua
local score = 75

if score >= 60 then
    print("Passed!")
else
    print("Failed!")
end
```

### If-Elseif-Else
```lua
local grade = 85

if grade >= 90 then
    print("A")
elseif grade >= 80 then
    print("B")
elseif grade >= 70 then
    print("C")
elseif grade >= 60 then
    print("D")
else
    print("F")
end
```

### Important: No Ternary Operator
Lua doesn't have `condition ? true_val : false_val`, but you can use:
```lua
local result = condition and true_val or false_val
-- Be careful: this fails if true_val is false or nil!

-- Safe alternative:
local result
if condition then
    result = true_val
else
    result = false_val
end
```

## 2. While Loops

Execute code while a condition is true.

```lua
local i = 1
while i <= 5 do
    print(i)
    i = i + 1
end
-- Output: 1 2 3 4 5
```

### Infinite Loop (use with caution!)
```lua
while true do
    -- This runs forever
    -- Use break to exit
    if some_condition then
        break
    end
end
```

## 3. Repeat-Until Loops

Similar to do-while in other languages. Executes at least once.

```lua
local i = 1
repeat
    print(i)
    i = i + 1
until i > 5
-- Output: 1 2 3 4 5
```

### While vs Repeat-Until
```lua
-- While: may not execute at all
local x = 10
while x < 5 do
    print(x)  -- Never prints
end

-- Repeat-Until: executes at least once
local y = 10
repeat
    print(y)  -- Prints 10
until y < 5
```

## 4. Numeric For Loops

For loops with a counter.

### Basic Syntax
```lua
for i = 1, 10 do
    print(i)
end
-- Output: 1 2 3 4 5 6 7 8 9 10
```

### With Step
```lua
-- Count by 2s
for i = 0, 10, 2 do
    print(i)
end
-- Output: 0 2 4 6 8 10

-- Count backwards
for i = 10, 1, -1 do
    print(i)
end
-- Output: 10 9 8 7 6 5 4 3 2 1
```

### Important Notes
```lua
-- Loop variable is local to the loop
for i = 1, 5 do
    print(i)
end
-- print(i)  -- Error! i doesn't exist here

-- Don't modify loop variable (it won't work as expected)
for i = 1, 5 do
    i = i + 1  -- This doesn't affect the loop!
    print(i)
end
```

## 5. Generic For Loops

Iterate over iterators (tables, strings, etc.)

### Iterating Over Arrays
```lua
local fruits = {"apple", "banana", "orange"}

-- ipairs for arrays (integer indices)
for index, value in ipairs(fruits) do
    print(index, value)
end
-- Output:
-- 1    apple
-- 2    banana
-- 3    orange
```

### Iterating Over Dictionaries
```lua
local person = {
    name = "Alice",
    age = 30,
    city = "New York"
}

-- pairs for all key-value pairs
for key, value in pairs(person) do
    print(key, value)
end
-- Output (order not guaranteed):
-- name    Alice
-- age     30
-- city    New York
```

### ipairs vs pairs
```lua
local mixed = {10, 20, 30, x = "hello", y = "world"}

print("Using ipairs (only numeric indices):")
for i, v in ipairs(mixed) do
    print(i, v)
end
-- Output: 1 10, 2 20, 3 30

print("\nUsing pairs (all keys):")
for k, v in pairs(mixed) do
    print(k, v)
end
-- Output: 1 10, 2 20, 3 30, x hello, y world
```

### String Iteration
```lua
local str = "Hello"

-- Iterate over characters
for i = 1, #str do
    print(str:sub(i, i))
end

-- Or using gmatch
for char in str:gmatch(".") do
    print(char)
end
```

## 6. Break and Goto

### Break Statement
Exit a loop early.

```lua
for i = 1, 10 do
    if i == 5 then
        break  -- Exit loop when i is 5
    end
    print(i)
end
-- Output: 1 2 3 4
```

### Goto Statement (Lua 5.2+)
Jump to a label.

```lua
local i = 1
::start::
print(i)
i = i + 1
if i <= 5 then
    goto start
end
-- Output: 1 2 3 4 5
```

### Continue Pattern
Lua doesn't have `continue`, but you can simulate it:

```lua
-- Using goto
for i = 1, 10 do
    if i % 2 == 0 then
        goto continue  -- Skip even numbers
    end
    print(i)
    ::continue::
end

-- Using if-else (preferred)
for i = 1, 10 do
    if i % 2 ~= 0 then
        print(i)
    end
end
```

## 7. Nested Structures

### Nested Loops
```lua
-- Multiplication table
for i = 1, 5 do
    for j = 1, 5 do
        io.write(string.format("%4d", i * j))
    end
    print()  -- New line
end
```

### Nested If Statements
```lua
local age = 25
local hasLicense = true

if age >= 18 then
    if hasLicense then
        print("You can drive")
    else
        print("Get a license first")
    end
else
    print("Too young to drive")
end
```

### Combined Conditions (Better)
```lua
local age = 25
local hasLicense = true

if age >= 18 and hasLicense then
    print("You can drive")
elseif age >= 18 then
    print("Get a license first")
else
    print("Too young to drive")
end
```

## Common Patterns

### Input Validation
```lua
local function getPositiveNumber()
    local num
    repeat
        print("Enter a positive number:")
        num = io.read("*n")
    until num and num > 0
    return num
end
```

### Menu Loop
```lua
while true do
    print("\n1. Option 1")
    print("2. Option 2")
    print("3. Exit")
    print("Choose: ")
    
    local choice = io.read("*n")
    
    if choice == 1 then
        print("Option 1 selected")
    elseif choice == 2 then
        print("Option 2 selected")
    elseif choice == 3 then
        print("Goodbye!")
        break
    else
        print("Invalid choice")
    end
end
```

### Finding in Arrays
```lua
local numbers = {10, 20, 30, 40, 50}
local target = 30
local found = false

for i, v in ipairs(numbers) do
    if v == target then
        print("Found at index", i)
        found = true
        break
    end
end

if not found then
    print("Not found")
end
```

## Practice Exercises

### Exercise 1: FizzBuzz
Print numbers 1-100, but:
- Print "Fizz" for multiples of 3
- Print "Buzz" for multiples of 5
- Print "FizzBuzz" for multiples of both

```lua
-- Solution in exercises/01_fizzbuzz.lua
```

### Exercise 2: Prime Number Checker
Check if a number is prime.

```lua
-- Solution in exercises/02_prime_checker.lua
```

### Exercise 3: Guess the Number
Create a number guessing game.

```lua
-- Solution in exercises/03_guess_number.lua
```

### Exercise 4: Pattern Printing
Print various patterns using nested loops.

```lua
-- Solution in exercises/04_patterns.lua
```

## Common Pitfalls

1. **Forgetting `then` and `do`**
```lua
-- Wrong
if x > 5
    print(x)
end

-- Correct
if x > 5 then
    print(x)
end
```

2. **Using = instead of ==**
```lua
-- Wrong (assignment, not comparison)
if x = 5 then  -- Error!

-- Correct
if x == 5 then
```

3. **Modifying loop variables**
```lua
-- This doesn't work as you might expect
for i = 1, 10 do
    i = i + 1  -- Has no effect on the loop
end
```

4. **Off-by-one errors**
```lua
-- Arrays start at 1, not 0!
local arr = {10, 20, 30}
print(arr[0])  -- nil
print(arr[1])  -- 10
```

## Key Takeaways

- ✅ Use `if-then-else` for conditionals
- ✅ `while` and `repeat-until` for condition-based loops
- ✅ Numeric `for` loops: `for i = start, end, step`
- ✅ Generic `for` with `ipairs` (arrays) and `pairs` (tables)
- ✅ `break` to exit loops early
- ✅ Lua has no `continue` or ternary operator
- ✅ Don't forget `then` and `do` keywords

## Next Steps

Move on to [Module 3: Functions](../03-functions/README.md) to learn about creating reusable code blocks!

## Files in This Module

- `conditionals.lua` - If-else examples
- `loops.lua` - All loop types
- `patterns.lua` - Common patterns
- `exercises/` - Practice problems
