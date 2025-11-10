# Module 3: Functions

Master functions in Lua - from basics to advanced concepts like closures and recursion.

## Topics Covered

1. Function Basics
2. Function Parameters
3. Return Values
4. Variadic Functions
5. Anonymous Functions
6. Closures
7. Higher-Order Functions
8. Recursion
9. Tail Calls

## 1. Function Basics

### Defining Functions

```lua
-- Standard syntax
function greet()
    print("Hello, World!")
end

greet()  -- Call the function

-- Function as variable
local sayHi = function()
    print("Hi there!")
end

sayHi()
```

### Local vs Global Functions

```lua
-- Global function (avoid)
function globalFunc()
    print("I'm global")
end

-- Local function (preferred)
local function localFunc()
    print("I'm local")
end
```

## 2. Function Parameters

### Basic Parameters

```lua
local function greet(name)
    print("Hello, " .. name)
end

greet("Alice")  -- Hello, Alice
```

### Multiple Parameters

```lua
local function add(a, b)
    return a + b
end

print(add(5, 3))  -- 8
```

### Default Parameters (Lua 5.4+)

```lua
-- Using or for defaults
local function greet(name)
    name = name or "Guest"
    print("Hello, " .. name)
end

greet()         -- Hello, Guest
greet("Bob")    -- Hello, Bob
```

### Optional Parameters

```lua
local function printInfo(name, age, city)
    print("Name:", name or "Unknown")
    print("Age:", age or "Unknown")
    print("City:", city or "Unknown")
end

printInfo("Alice")
printInfo("Bob", 25)
printInfo("Charlie", 30, "NYC")
```

## 3. Return Values

### Single Return

```lua
local function square(x)
    return x * x
end

local result = square(5)
print(result)  -- 25
```

### Multiple Returns (Unique to Lua!)

```lua
local function getMinMax(a, b, c)
    local min = math.min(a, b, c)
    local max = math.max(a, b, c)
    return min, max
end

local minimum, maximum = getMinMax(10, 5, 20)
print("Min:", minimum)  -- 5
print("Max:", maximum)  -- 20
```

### Discarding Returns

```lua
local min, _ = getMinMax(10, 5, 20)  -- Only keep first value
local _, max = getMinMax(10, 5, 20)  -- Only keep second value
```

### Early Return

```lua
local function divide(a, b)
    if b == 0 then
        return nil, "Cannot divide by zero"
    end
    return a / b
end

local result, error = divide(10, 0)
if error then
    print("Error:", error)
else
    print("Result:", result)
end
```

## 4. Variadic Functions

Functions that accept any number of arguments.

```lua
local function sum(...)
    local args = {...}  -- Pack into table
    local total = 0
    for _, v in ipairs(args) do
        total = total + v
    end
    return total
end

print(sum(1, 2, 3))        -- 6
print(sum(1, 2, 3, 4, 5))  -- 15
```

### Using select

```lua
local function printArgs(...)
    print("Number of args:", select("#", ...))
    print("First arg:", select(1, ...))
    print("Second arg:", select(2, ...))
end

printArgs("a", "b", "c")
```

### Mixing Regular and Variadic

```lua
local function greetAll(greeting, ...)
    for _, name in ipairs({...}) do
        print(greeting .. ", " .. name)
    end
end

greetAll("Hello", "Alice", "Bob", "Charlie")
```

## 5. Anonymous Functions

Functions without names.

```lua
-- As variable
local double = function(x)
    return x * 2
end

-- As argument
local numbers = {1, 2, 3, 4, 5}
table.sort(numbers, function(a, b)
    return a > b  -- Sort descending
end)

-- Immediate invocation
local result = (function(x, y)
    return x + y
end)(5, 3)

print(result)  -- 8
```

## 6. Closures

Functions that capture variables from their enclosing scope.

```lua
local function makeCounter()
    local count = 0  -- Captured variable
    
    return function()
        count = count + 1
        return count
    end
end

local counter1 = makeCounter()
print(counter1())  -- 1
print(counter1())  -- 2
print(counter1())  -- 3

local counter2 = makeCounter()  -- New independent counter
print(counter2())  -- 1
```

### Practical Closure Example

```lua
local function makeAdder(x)
    return function(y)
        return x + y
    end
end

local add5 = makeAdder(5)
print(add5(10))  -- 15
print(add5(20))  -- 25

local add10 = makeAdder(10)
print(add10(10))  -- 20
```

## 7. Higher-Order Functions

Functions that take or return other functions.

```lua
-- Function that takes a function
local function applyTwice(f, x)
    return f(f(x))
end

local function double(x)
    return x * 2
end

print(applyTwice(double, 5))  -- 20 (5 * 2 * 2)

-- Map function
local function map(func, array)
    local result = {}
    for i, v in ipairs(array) do
        result[i] = func(v)
    end
    return result
end

local numbers = {1, 2, 3, 4, 5}
local squared = map(function(x) return x * x end, numbers)
-- squared = {1, 4, 9, 16, 25}

-- Filter function
local function filter(predicate, array)
    local result = {}
    for _, v in ipairs(array) do
        if predicate(v) then
            table.insert(result, v)
        end
    end
    return result
end

local evens = filter(function(x) return x % 2 == 0 end, numbers)
-- evens = {2, 4}
```

## 8. Recursion

Functions that call themselves.

```lua
-- Factorial
local function factorial(n)
    if n <= 1 then
        return 1
    else
        return n * factorial(n - 1)
    end
end

print(factorial(5))  -- 120

-- Fibonacci
local function fibonacci(n)
    if n <= 2 then
        return 1
    else
        return fibonacci(n - 1) + fibonacci(n - 2)
    end
end

print(fibonacci(10))  -- 55

-- Sum of array (recursive)
local function sumArray(arr, index)
    index = index or 1
    if index > #arr then
        return 0
    end
    return arr[index] + sumArray(arr, index + 1)
end

print(sumArray({1, 2, 3, 4, 5}))  -- 15
```

## 9. Tail Calls

Lua optimizes tail calls to avoid stack overflow.

```lua
-- NOT tail call (has operation after call)
local function factorial(n)
    if n <= 1 then
        return 1
    end
    return n * factorial(n - 1)  -- Not tail call
end

-- Tail call version
local function factorialTail(n, acc)
    acc = acc or 1
    if n <= 1 then
        return acc
    end
    return factorialTail(n - 1, n * acc)  -- Tail call!
end

print(factorialTail(5))  -- 120
```

## Common Patterns

### Callback Pattern

```lua
local function processArray(arr, callback)
    for i, v in ipairs(arr) do
        callback(i, v)
    end
end

local numbers = {10, 20, 30}
processArray(numbers, function(index, value)
    print(index, ":", value)
end)
```

### Method Pattern

```lua
local Calculator = {}

function Calculator:new()
    local obj = {value = 0}
    setmetatable(obj, {__index = self})
    return obj
end

function Calculator:add(n)
    self.value = self.value + n
    return self  -- Enable chaining
end

function Calculator:multiply(n)
    self.value = self.value * n
    return self
end

local calc = Calculator:new()
calc:add(5):multiply(3)  -- Method chaining
print(calc.value)  -- 15
```

## Practice Exercises

Create these in the exercises folder!

### Exercise 1: isPrime(n)
Check if a number is prime.

### Exercise 2: reverseString(str)
Reverse a string recursively.

### Exercise 3: makeMultiplier(factor)
Create a closure that multiplies by factor.

### Exercise 4: compose(f, g)
Create function composition: compose(f, g)(x) = f(g(x))

## Key Takeaways

- ✅ Functions are first-class values
- ✅ Multiple return values are powerful
- ✅ Use `...` for variadic functions
- ✅ Closures capture outer variables
- ✅ Higher-order functions enable functional programming
- ✅ Recursion needs base case
- ✅ Tail calls are optimized

## Next Steps

Move on to [Module 4: Tables](../04-tables/README.md) to learn Lua's only data structure!
