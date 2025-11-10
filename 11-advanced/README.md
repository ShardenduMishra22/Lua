# Module 11: Advanced Topics

Explore advanced Lua concepts and best practices.

## Topics Covered

1. Garbage Collection
2. Weak Tables
3. Environment and _ENV
4. Debug Library
5. Error Handling
6. Performance Tips
7. Best Practices

## 1. Garbage Collection

Lua uses automatic garbage collection to manage memory.

### Manual GC Control

```lua
-- Get memory usage (KB)
local mem = collectgarbage("count")
print("Memory:", mem, "KB")

-- Force full GC
collectgarbage("collect")

-- Stop automatic GC
collectgarbage("stop")

-- Restart automatic GC
collectgarbage("restart")

-- Step through GC
collectgarbage("step", 100)
```

### GC Modes (Lua 5.4+)

```lua
-- Set to incremental mode
collectgarbage("incremental")

-- Set to generational mode
collectgarbage("generational")
```

### Understanding GC

```lua
-- Create lots of data
local data = {}
for i = 1, 1000000 do
    data[i] = {value = i}
end

print("Before GC:", collectgarbage("count"), "KB")
data = nil  -- Remove reference
collectgarbage("collect")
print("After GC:", collectgarbage("count"), "KB")
```

## 2. Weak Tables

Weak references allow garbage collection of table entries.

### Weak Keys

```lua
local cache = {}
setmetatable(cache, {__mode = "k"})  -- Weak keys

local key = {}
cache[key] = "value"

print(cache[key])  -- "value"

key = nil
collectgarbage()
-- Entry is removed because key was collected
```

### Weak Values

```lua
local cache = {}
setmetatable(cache, {__mode = "v"})  -- Weak values

local value = {data = "important"}
cache.myKey = value

print(cache.myKey.data)  -- "important"

value = nil
collectgarbage()
print(cache.myKey)  -- nil (value was collected)
```

### Weak Keys and Values

```lua
local cache = {}
setmetatable(cache, {__mode = "kv"})  -- Both weak
```

### Use Case: Memoization

```lua
local cache = {}
setmetatable(cache, {__mode = "k"})

local function memoize(func)
    return function(...)
        local key = table.concat({...}, ",")
        
        if not cache[key] then
            cache[key] = func(...)
        end
        
        return cache[key]
    end
end

local function fibonacci(n)
    if n <= 2 then return 1 end
    return fibonacci(n - 1) + fibonacci(n - 2)
end

local fastFib = memoize(fibonacci)
```

## 3. Environment and _ENV

### Understanding _ENV

```lua
-- _ENV is a table holding global variables
print(_ENV.print)  -- Same as print

-- Create new environment
local myEnv = {
    print = function(msg)
        io.write("MY PRINT: " .. msg .. "\n")
    end
}

-- Use in function
local function test()
    _ENV = myEnv
    print("Hello")  -- Uses myEnv.print
end
```

### Sandboxing

```lua
local function runSandboxed(code)
    local sandbox = {
        print = print,
        math = math,
        string = string,
        table = table
    }
    
    local func, err = load(code, "sandbox", "t", sandbox)
    if not func then
        return nil, err
    end
    
    return pcall(func)
end

-- Safe execution
local status, result = runSandboxed([[
    print("Hello from sandbox")
    return 42
]])
```

## 4. Debug Library

### Stack Traces

```lua
debug.traceback()  -- Get stack trace

-- Custom error with trace
error("Something went wrong\n" .. debug.traceback())
```

### Function Info

```lua
local function myFunc(a, b)
    local info = debug.getinfo(1)
    print("Function:", info.name)
    print("Line:", info.currentline)
    print("Source:", info.source)
end

myFunc(1, 2)
```

### Local Variables

```lua
local function test()
    local x = 10
    local y = 20
    
    -- Get local variable
    for i = 1, 10 do
        local name, value = debug.getlocal(1, i)
        if not name then break end
        print(name, "=", value)
    end
end

test()
```

### Hooks for Profiling

```lua
local function hook(event)
    local info = debug.getinfo(2)
    if info then
        print(event, info.name or "?", info.currentline)
    end
end

-- Set hook
debug.sethook(hook, "l")  -- Line hook

-- Your code here
for i = 1, 3 do
    print(i)
end

-- Remove hook
debug.sethook()
```

## 5. Error Handling

### pcall (Protected Call)

```lua
local function riskyFunction()
    error("Something went wrong!")
end

local status, err = pcall(riskyFunction)
if not status then
    print("Error caught:", err)
end
```

### xpcall (Extended Protected Call)

```lua
local function errorHandler(err)
    print("Error:", err)
    print(debug.traceback())
end

local function riskyFunction()
    error("Oops!")
end

xpcall(riskyFunction, errorHandler)
```

### Custom Error Objects

```lua
local MyError = {}
MyError.__index = MyError

function MyError.new(message, code)
    return setmetatable({
        message = message,
        code = code,
        timestamp = os.time()
    }, MyError)
end

function MyError:__tostring()
    return string.format("[%d] %s (code: %d)", 
        self.timestamp, self.message, self.code)
end

-- Usage
local function doSomething()
    error(MyError.new("File not found", 404))
end

local status, err = pcall(doSomething)
if not status then
    if getmetatable(err) == MyError then
        print("Custom error:", err)
    else
        print("Standard error:", err)
    end
end
```

## 6. Performance Tips

### Use Local Variables

```lua
-- Slow
for i = 1, 1000000 do
    math.sqrt(i)  -- Global lookup
end

-- Fast
local sqrt = math.sqrt
for i = 1, 1000000 do
    sqrt(i)  -- Local access
end
```

### Table Pre-allocation

```lua
-- Slower
local t = {}
for i = 1, 1000 do
    t[i] = i
end

-- Faster (if you know size)
local t = {}
for i = 1, 1000 do
    t[i] = i
end
```

### String Concatenation

```lua
-- Slow
local s = ""
for i = 1, 1000 do
    s = s .. i  -- Creates new string each time
end

-- Fast
local t = {}
for i = 1, 1000 do
    t[i] = i
end
local s = table.concat(t)
```

### Avoid Global Variables

```lua
-- Slow
count = 0
for i = 1, 1000000 do
    count = count + 1
end

-- Fast
local count = 0
for i = 1, 1000000 do
    count = count + 1
end
```

## 7. Best Practices

### Code Organization

```lua
-- Good structure
local M = {}  -- Module table

-- Constants at top
local MAX_SIZE = 100
local DEFAULT_VALUE = 0

-- Private functions
local function helper()
    -- ...
end

-- Public functions
function M.publicFunction()
    -- ...
end

return M
```

### Error Messages

```lua
-- Good error messages
local function divide(a, b)
    assert(type(a) == "number", "divide: arg 1 must be number")
    assert(type(b) == "number", "divide: arg 2 must be number")
    assert(b ~= 0, "divide: division by zero")
    return a / b
end
```

### Documentation

```lua
--- Calculate factorial of a number
-- @param n number The input number
-- @return number The factorial
-- @usage factorial(5) --> 120
local function factorial(n)
    if n <= 1 then return 1 end
    return n * factorial(n - 1)
end
```

### Testing Pattern

```lua
-- Simple test framework
local function test(name, func)
    local status, err = pcall(func)
    if status then
        print("✓", name)
    else
        print("✗", name, "-", err)
    end
end

test("addition works", function()
    assert(1 + 1 == 2)
end)

test("division by zero fails", function()
    assert(pcall(function() return 1/0 end))
end)
```

## Key Takeaways

- ✅ Lua has automatic garbage collection
- ✅ Weak tables allow GC of referenced objects
- ✅ `_ENV` controls variable environment
- ✅ Debug library for introspection
- ✅ Use `pcall`/`xpcall` for error handling
- ✅ Local variables are faster than globals
- ✅ Document and test your code

## Congratulations!

You've completed all 11 modules! You now have a solid foundation in Lua programming. Keep practicing and building projects!

### Next Steps

- Build real projects
- Explore LuaRocks packages
- Read other people's code
- Contribute to open source
- Learn domain-specific Lua uses (game dev, embedded, etc.)
