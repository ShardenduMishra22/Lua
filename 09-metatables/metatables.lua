-- Lua Metatables and Metamethods Examples

print("=== Basic Metatable ===\n")

local t = {value = 10}
local mt = {
    __index = function(table, key)
        return "Key '" .. key .. "' not found"
    end
}

setmetatable(t, mt)

print(t.value)     -- 10 (exists)
print(t.missing)   -- Key 'missing' not found

print("\n=== Vector Math with Metatables ===\n")

-- Vector class
local Vector = {}
Vector.__index = Vector

function Vector.new(x, y)
    local obj = {x = x, y = y}
    return setmetatable(obj, Vector)
end

-- Addition
function Vector.__add(a, b)
    return Vector.new(a.x + b.x, a.y + b.y)
end

-- Subtraction
function Vector.__sub(a, b)
    return Vector.new(a.x - b.x, a.y - b.y)
end

-- Scalar multiplication
function Vector.__mul(a, b)
    if type(a) == "number" then
        return Vector.new(b.x * a, b.y * a)
    else
        return Vector.new(a.x * b, a.y * b)
    end
end

-- String representation
function Vector.__tostring(v)
    return string.format("Vector(%g, %g)", v.x, v.y)
end

-- Equality
function Vector.__eq(a, b)
    return a.x == b.x and a.y == b.y
end

-- Usage
local v1 = Vector.new(1, 2)
local v2 = Vector.new(3, 4)

print("v1:", v1)
print("v2:", v2)
print("v1 + v2:", v1 + v2)
print("v2 - v1:", v2 - v1)
print("v1 * 3:", v1 * 3)
print("2 * v2:", 2 * v2)
print("v1 == v2:", v1 == v2)

print("\n=== Read-Only Table ===\n")

local function readOnly(t)
    local proxy = {}
    local mt = {
        __index = t,
        __newindex = function()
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

print("Version:", config.version)
print("Name:", config.name)

-- Uncommenting this would cause an error:
-- config.version = "2.0"

print("\n=== Default Values ===\n")

local function withDefaults(t, default)
    local mt = {
        __index = function(table, key)
            return default
        end
    }
    setmetatable(t, mt)
    return t
end

local scores = withDefaults({}, 0)
scores.math = 95
scores.physics = 88

print("Math:", scores.math)       -- 95
print("Physics:", scores.physics) -- 88
print("Chemistry:", scores.chemistry)  -- 0 (default)

print("\n=== Callable Tables ===\n")

local counter = {count = 0}

local mt = {
    __call = function(t)
        t.count = t.count + 1
        return t.count
    end
}

setmetatable(counter, mt)

print("Count:", counter())  -- 1
print("Count:", counter())  -- 2
print("Count:", counter())  -- 3

print("\n=== Simple Class System ===\n")

-- Animal base class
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

function Animal:info()
    print("Animal: " .. self.name)
end

-- Dog class (inherits from Animal)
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

function Dog:fetch()
    print(self.name .. " fetches the ball")
end

-- Cat class (inherits from Animal)
local Cat = setmetatable({}, Animal)
Cat.__index = Cat

function Cat:new(name, color)
    local obj = Animal.new(self, name)
    obj.color = color
    return obj
end

function Cat:speak()
    print(self.name .. " meows!")
end

-- Usage
local animal = Animal:new("Generic")
animal:speak()
animal:info()

print()

local dog = Dog:new("Buddy", "Golden Retriever")
dog:speak()
dog:fetch()
dog:info()

print()

local cat = Cat:new("Whiskers", "Orange")
cat:speak()
cat:info()

print("\n=== Custom Length Operator ===\n")

local customList = {
    items = {10, 20, 30, 40, 50}
}

local mt = {
    __len = function(t)
        return #t.items
    end
}

setmetatable(customList, mt)

print("Length:", #customList)  -- 5

print("\n=== Tracking Table Access ===\n")

local function tracked(t)
    local proxy = {}
    local mt = {
        __index = function(table, key)
            print("  [READ] " .. tostring(key))
            return t[key]
        end,
        __newindex = function(table, key, value)
            print("  [WRITE] " .. tostring(key) .. " = " .. tostring(value))
            t[key] = value
        end
    }
    setmetatable(proxy, mt)
    return proxy
end

local data = tracked({})
data.name = "Alice"
data.age = 30
print("Name is:", data.name)
print("Age is:", data.age)
