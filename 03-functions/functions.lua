-- Lua Functions Examples

print("=== Basic Functions ===\n")

-- Simple function
local function greet()
    print("Hello, World!")
end

greet()

-- Function with parameters
local function greetPerson(name)
    print("Hello, " .. name .. "!")
end

greetPerson("Alice")

-- Function with return value
local function square(x)
    return x * x
end

print("Square of 5:", square(5))

print("\n=== Multiple Return Values ===\n")

local function getMinMax(a, b, c)
    local min = math.min(a, b, c)
    local max = math.max(a, b, c)
    return min, max
end

local minimum, maximum = getMinMax(10, 5, 20)
print("Min:", minimum, "Max:", maximum)

-- Return with error handling
local function divide(a, b)
    if b == 0 then
        return nil, "Cannot divide by zero"
    end
    return a / b
end

local result, err = divide(10, 2)
if err then
    print("Error:", err)
else
    print("Result:", result)
end

print("\n=== Variadic Functions ===\n")

local function sum(...)
    local total = 0
    for _, v in ipairs({...}) do
        total = total + v
    end
    return total
end

print("Sum:", sum(1, 2, 3, 4, 5))

local function printAll(...)
    local args = {...}
    print("Number of arguments:", #args)
    for i, v in ipairs(args) do
        print(i, v)
    end
end

printAll("apple", "banana", "orange")

print("\n=== Anonymous Functions ===\n")

local double = function(x)
    return x * 2
end

print("Double of 7:", double(7))

-- Function as argument
local numbers = {5, 2, 8, 1, 9}
table.sort(numbers, function(a, b)
    return a > b  -- Descending order
end)

print("Sorted descending:")
for _, v in ipairs(numbers) do
    io.write(v .. " ")
end
print()

print("\n=== Closures ===\n")

local function makeCounter()
    local count = 0
    return function()
        count = count + 1
        return count
    end
end

local counter = makeCounter()
print(counter())  -- 1
print(counter())  -- 2
print(counter())  -- 3

local function makeAdder(x)
    return function(y)
        return x + y
    end
end

local add5 = makeAdder(5)
local add10 = makeAdder(10)

print("5 + 3 =", add5(3))
print("10 + 3 =", add10(3))

print("\n=== Higher-Order Functions ===\n")

-- Map function
local function map(func, array)
    local result = {}
    for i, v in ipairs(array) do
        result[i] = func(v)
    end
    return result
end

local nums = {1, 2, 3, 4, 5}
local squared = map(function(x) return x * x end, nums)

print("Original:", table.concat(nums, ", "))
print("Squared:", table.concat(squared, ", "))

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

local evens = filter(function(x) return x % 2 == 0 end, nums)
print("Even numbers:", table.concat(evens, ", "))

print("\n=== Recursion ===\n")

-- Factorial
local function factorial(n)
    if n <= 1 then
        return 1
    else
        return n * factorial(n - 1)
    end
end

print("5! =", factorial(5))

-- Fibonacci
local function fibonacci(n)
    if n <= 2 then
        return 1
    else
        return fibonacci(n - 1) + fibonacci(n - 2)
    end
end

print("Fibonacci sequence:")
for i = 1, 10 do
    io.write(fibonacci(i) .. " ")
end
print()

-- Tail-recursive factorial
local function factorialTail(n, acc)
    acc = acc or 1
    if n <= 1 then
        return acc
    end
    return factorialTail(n - 1, n * acc)
end

print("5! (tail recursive) =", factorialTail(5))

print("\n=== Function Composition ===\n")

local function compose(f, g)
    return function(x)
        return f(g(x))
    end
end

local function addOne(x)
    return x + 1
end

local addTwo = compose(addOne, addOne)
print("5 + 1 + 1 =", addTwo(5))
