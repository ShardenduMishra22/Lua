# Module 9: Metatables and Metamethods

Unlock Lua's true power! Learn how to change table behavior and create custom operators.

## What are Metatables?

Metatables allow you to change the behavior of tables by defining how they respond to certain operations.

## Basic Metatable Concepts

```lua
-- Every table can have a metatable
local t = {}
local mt = {}

setmetatable(t, mt)

-- Get a table's metatable
local meta = getmetatable(t)
```

## Common Metamethods

### `__index` - Reading Missing Keys

```lua
local defaults = {x = 10, y = 20}

local mt = {
    __index = defaults
}

local t = {}
setmetatable(t, mt)

print(t.x)  -- 10 (from defaults)
print(t.y)  -- 20 (from defaults)

t.x = 100
print(t.x)  -- 100 (own value)
```

### `__newindex` - Writing to Missing Keys

```lua
local mt = {
    __newindex = function(table, key, value)
        print("Setting " .. key .. " to " .. tostring(value))
        rawset(table, key, value)  -- Actually set the value
    end
}

local t = {}
setmetatable(t, mt)

t.name = "Alice"  -- Prints: Setting name to Alice
```

### Arithmetic Metamethods

```lua
local Vector = {}
Vector.__index = Vector

function Vector.new(x, y)
    return setmetatable({x = x, y = y}, Vector)
end

-- Addition
function Vector.__add(a, b)
    return Vector.new(a.x + b.x, a.y + b.y)
end

-- Subtraction
function Vector.__sub(a, b)
    return Vector.new(a.x - b.x, a.y - b.y)
end

-- Multiplication (scalar)
function Vector.__mul(a, scalar)
    if type(a) == "number" then
        a, scalar = scalar, a
    end
    return Vector.new(a.x * scalar, a.y * scalar)
end

-- String representation
function Vector.__tostring(v)
    return string.format("(%g, %g)", v.x, v.y)
end

-- Usage
local v1 = Vector.new(1, 2)
local v2 = Vector.new(3, 4)

print(v1 + v2)     -- (4, 6)
print(v2 - v1)     -- (2, 2)
print(v1 * 3)      -- (3, 6)
print(2 * v2)      -- (6, 8)
```

### Comparison Metamethods

```lua
Vector.__eq = function(a, b)
    return a.x == b.x and a.y == b.y
end

Vector.__lt = function(a, b)
    -- Less than: compare magnitude
    return a.x*a.x + a.y*a.y < b.x*b.x + b.y*b.y
end

local v1 = Vector.new(1, 2)
local v2 = Vector.new(1, 2)
local v3 = Vector.new(3, 4)

print(v1 == v2)  -- true
print(v1 < v3)   -- true
```

### `__call` - Making Tables Callable

```lua
local mt = {
    __call = function(table, ...)
        print("Called with:", ...)
        return "Result"
    end
}

local t = {}
setmetatable(t, mt)

t(1, 2, 3)  -- Called with: 1 2 3
```

## All Metamethods

| Metamethod | Operation |
|------------|-----------|
| `__add` | `a + b` |
| `__sub` | `a - b` |
| `__mul` | `a * b` |
| `__div` | `a / b` |
| `__mod` | `a % b` |
| `__pow` | `a ^ b` |
| `__unm` | `-a` |
| `__concat` | `a .. b` |
| `__eq` | `a == b` |
| `__lt` | `a < b` |
| `__le` | `a <= b` |
| `__index` | `a.key` or `a[key]` |
| `__newindex` | `a.key = value` |
| `__call` | `a(...)` |
| `__tostring` | `tostring(a)` |
| `__len` | `#a` |
| `__pairs` | `pairs(a)` |
| `__ipairs` | `ipairs(a)` |
| `__gc` | Garbage collection |

## Practical Examples

### Read-Only Tables

```lua
local function readOnly(t)
    local proxy = {}
    local mt = {
        __index = t,
        __newindex = function(table, key, value)
            error("Attempt to modify read-only table")
        end
    }
    setmetatable(proxy, mt)
    return proxy
end

local config = readOnly({
    version = "1.0",
    name = "MyApp"
})

print(config.version)  -- OK
-- config.version = "2.0"  -- Error!
```

### Default Values

```lua
local function setDefault(t, default)
    local mt = {
        __index = function(table, key)
            return default
        end
    }
    setmetatable(t, mt)
    return t
end

local scores = setDefault({}, 0)
scores.math = 95

print(scores.math)     -- 95
print(scores.science)  -- 0 (default)
```

### Tracking Table Access

```lua
local function tracked(t)
    local proxy = {}
    local mt = {
        __index = function(table, key)
            print("Reading:", key)
            return t[key]
        end,
        __newindex = function(table, key, value)
            print("Writing:", key, "=", value)
            t[key] = value
        end
    }
    setmetatable(proxy, mt)
    return proxy
end

local data = tracked({})
data.name = "Alice"  -- Prints: Writing: name = Alice
print(data.name)     -- Prints: Reading: name, then: Alice
```

## Class System Example

```lua
-- Base class
local Animal = {}
Animal.__index = Animal

function Animal:new(name)
    local obj = {name = name}
    setmetatable(obj, self)
    return obj
end

function Animal:speak()
    print(self.name .. " makes a sound")
end

-- Derived class
local Dog = setmetatable({}, Animal)
Dog.__index = Dog

function Dog:new(name, breed)
    local obj = Animal.new(self, name)
    obj.breed = breed
    return obj
end

function Dog:speak()
    print(self.name .. " barks!")
end

-- Usage
local animal = Animal:new("Generic")
animal:speak()  -- Generic makes a sound

local dog = Dog:new("Buddy", "Golden Retriever")
dog:speak()  -- Buddy barks!
```

## Key Takeaways

- ✅ Metatables customize table behavior
- ✅ `__index` handles missing reads
- ✅ `__newindex` handles missing writes
- ✅ Arithmetic operators can be overloaded
- ✅ `__tostring` for custom string conversion
- ✅ `__call` makes tables callable
- ✅ Use `rawget/rawset` to bypass metamethods

## Next Steps

Explore [Module 10: Coroutines](../10-coroutines/README.md) for cooperative multitasking!
