-- Lua Advanced Topics Examples

print("=== Garbage Collection ===\n")

print("Memory before:", collectgarbage("count"), "KB")

-- Create some data
local bigTable = {}
for i = 1, 100000 do
    bigTable[i] = {data = string.rep("x", 100)}
end

print("Memory with data:", collectgarbage("count"), "KB")

-- Remove reference
bigTable = nil

-- Force garbage collection
collectgarbage("collect")

print("Memory after GC:", collectgarbage("count"), "KB")

print("\n=== Weak Tables ===\n")

-- Weak values example
local cache = {}
setmetatable(cache, {__mode = "v"})

local obj1 = {name = "Object 1"}
local obj2 = {name = "Object 2"}

cache.first = obj1
cache.second = obj2

print("Before GC:")
print("cache.first:", cache.first and cache.first.name or "nil")
print("cache.second:", cache.second and cache.second.name or "nil")

-- Remove strong references
obj2 = nil

-- Force GC
collectgarbage("collect")

print("\nAfter GC (obj2 was collected):")
print("cache.first:", cache.first and cache.first.name or "nil")
print("cache.second:", cache.second and cache.second.name or "nil")

print("\n=== Error Handling with pcall ===\n")

local function riskyOperation(x)
    if x < 0 then
        error("Negative numbers not allowed!")
    end
    return math.sqrt(x)
end

-- Safe call
local status, result = pcall(riskyOperation, 16)
if status then
    print("Success:", result)
else
    print("Error:", result)
end

-- Will fail
status, result = pcall(riskyOperation, -5)
if status then
    print("Success:", result)
else
    print("Error:", result)
end

print("\n=== xpcall with Error Handler ===\n")

local function errorHandler(err)
    return "Caught error: " .. tostring(err) .. "\n" .. debug.traceback()
end

local function faultyFunction()
    error("Something went wrong!")
end

local status, result = xpcall(faultyFunction, errorHandler)
print(result)

print("\n=== Debug Library ===\n")

local function deepFunction(x)
    local y = x * 2
    
    -- Get function info
    local info = debug.getinfo(1)
    print("Function name:", info.name or "anonymous")
    print("Current line:", info.currentline)
    print("Defined at line:", info.linedefined)
    
    -- Get local variables
    print("\nLocal variables:")
    for i = 1, 10 do
        local name, value = debug.getlocal(1, i)
        if not name then break end
        print("  " .. name .. " =", value)
    end
    
    return y
end

deepFunction(21)

print("\n=== Performance: Local vs Global ===\n")

-- Measure time
local function benchmark(name, func, iterations)
    local start = os.clock()
    func(iterations)
    local elapsed = os.clock() - start
    print(string.format("%s: %.4f seconds", name, elapsed))
end

-- Global access
_G.myGlobal = math.sqrt
local function testGlobal(n)
    for i = 1, n do
        myGlobal(i)
    end
end

-- Local access
local function testLocal(n)
    local sqrt = math.sqrt
    for i = 1, n do
        sqrt(i)
    end
end

local iterations = 1000000

benchmark("Global access", testGlobal, iterations)
benchmark("Local access", testLocal, iterations)

print("\n=== String Concatenation Performance ===\n")

-- Slow way
local function concatSlow(n)
    local s = ""
    for i = 1, n do
        s = s .. i
    end
    return s
end

-- Fast way
local function concatFast(n)
    local t = {}
    for i = 1, n do
        t[i] = i
    end
    return table.concat(t)
end

local n = 5000

benchmark("Slow concat", function() concatSlow(n) end, 1)
benchmark("Fast concat", function() concatFast(n) end, 1)

print("\n=== Custom Error Objects ===\n")

local ValidationError = {}
ValidationError.__index = ValidationError

function ValidationError.new(field, message)
    return setmetatable({
        type = "ValidationError",
        field = field,
        message = message,
        timestamp = os.date("%Y-%m-%d %H:%M:%S")
    }, ValidationError)
end

function ValidationError:__tostring()
    return string.format("[%s] Validation error in '%s': %s", 
        self.timestamp, self.field, self.message)
end

local function validateAge(age)
    if type(age) ~= "number" then
        error(ValidationError.new("age", "must be a number"))
    end
    if age < 0 or age > 150 then
        error(ValidationError.new("age", "must be between 0 and 150"))
    end
    return true
end

-- Test
local status, err = pcall(validateAge, "invalid")
if not status then
    print(tostring(err))
end

status, err = pcall(validateAge, 200)
if not status then
    print(tostring(err))
end

print("\n=== Simple Test Framework ===\n")

local tests = {
    passed = 0,
    failed = 0
}

local function test(name, func)
    local status, err = pcall(func)
    if status then
        print("✓", name)
        tests.passed = tests.passed + 1
    else
        print("✗", name, "-", err)
        tests.failed = tests.failed + 1
    end
end

local function assertEquals(actual, expected, message)
    if actual ~= expected then
        error(string.format("%s: expected %s, got %s", 
            message or "Assertion failed", 
            tostring(expected), 
            tostring(actual)))
    end
end

-- Run tests
test("Math: 2 + 2 = 4", function()
    assertEquals(2 + 2, 4, "Addition")
end)

test("String: concatenation", function()
    assertEquals("Hello" .. " " .. "World", "Hello World")
end)

test("Table: length", function()
    local t = {1, 2, 3}
    assertEquals(#t, 3, "Table length")
end)

test("This test will fail", function()
    assertEquals(1, 2, "Obviously wrong")
end)

print(string.format("\n%d passed, %d failed", tests.passed, tests.failed))

print("\n=== Memoization Pattern ===\n")

local function memoize(func)
    local cache = {}
    return function(...)
        local key = table.concat({...}, ",")
        
        if cache[key] == nil then
            cache[key] = func(...)
        end
        
        return cache[key]
    end
end

-- Expensive function
local function fibonacci(n)
    if n <= 2 then return 1 end
    return fibonacci(n - 1) + fibonacci(n - 2)
end

local fastFib = memoize(fibonacci)

print("Computing fibonacci(35) with memoization...")
local start = os.clock()
print("Result:", fastFib(35))
print("Time:", os.clock() - start, "seconds")
