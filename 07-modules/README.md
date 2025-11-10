# Module 7: Modules and Packages

Learn how to organize your code into reusable modules and libraries.

## Topics Covered

1. What are Modules?
2. Creating Modules
3. Loading Modules (require)
4. Module Patterns
5. Package Path
6. Best Practices

## 1. What are Modules?

Modules are separate Lua files that can be loaded and used in other files. They help organize code and promote reusability.

## 2. Creating Modules

### Basic Module Pattern

```lua
-- mymodule.lua
local M = {}

function M.sayHello(name)
    print("Hello, " .. name)
end

function M.add(a, b)
    return a + b
end

return M
```

### Using the Module

```lua
-- main.lua
local mymodule = require("mymodule")

mymodule.sayHello("Alice")
local result = mymodule.add(5, 3)
print(result)
```

### Module with Local Functions

```lua
-- calculator.lua
local M = {}

-- Private function (not exported)
local function validate(a, b)
    return type(a) == "number" and type(b) == "number"
end

-- Public functions
function M.add(a, b)
    if not validate(a, b) then
        return nil, "Invalid input"
    end
    return a + b
end

function M.multiply(a, b)
    if not validate(a, b) then
        return nil, "Invalid input"
    end
    return a * b
end

return M
```

## 3. Loading Modules (require)

### Basic require

```lua
local module = require("modulename")
```

### How require Works

1. Checks if module is already loaded (in `package.loaded`)
2. Searches for file using `package.path`
3. Loads and executes the file
4. Caches result in `package.loaded`
5. Returns the module

### require vs dofile

```lua
-- require (recommended)
local mod = require("module")  -- Cached

-- dofile (executes every time)
dofile("module.lua")  -- Not cached

-- loadfile (loads but doesn't execute)
local chunk = loadfile("module.lua")
chunk()  -- Execute it
```

## 4. Module Patterns

### Pattern 1: Return Table

```lua
-- math_utils.lua
local M = {}

function M.square(x)
    return x * x
end

function M.cube(x)
    return x * x * x
end

return M
```

### Pattern 2: Return Functions Directly

```lua
-- greeter.lua
return function(name)
    return "Hello, " .. name
end

-- Usage
local greet = require("greeter")
print(greet("Alice"))
```

### Pattern 3: Constructor Pattern

```lua
-- person.lua
local Person = {}
Person.__index = Person

function Person.new(name, age)
    local self = setmetatable({}, Person)
    self.name = name
    self.age = age
    return self
end

function Person:greet()
    print("Hi, I'm " .. self.name)
end

return Person

-- Usage
local Person = require("person")
local alice = Person.new("Alice", 30)
alice:greet()
```

### Pattern 4: Functional Module

```lua
-- utils.lua
local function map(func, array)
    local result = {}
    for i, v in ipairs(array) do
        result[i] = func(v)
    end
    return result
end

local function filter(predicate, array)
    local result = {}
    for _, v in ipairs(array) do
        if predicate(v) then
            table.insert(result, v)
        end
    end
    return result
end

return {
    map = map,
    filter = filter
}
```

## 5. Package Path

### Understanding package.path

```lua
-- View current search path
print(package.path)

-- Typical output:
-- ./?.lua;/usr/share/lua/5.4/?.lua;...
```

### Adding to package.path

```lua
-- Add custom directory
package.path = package.path .. ";/my/custom/path/?.lua"

-- Add relative path
package.path = package.path .. ";./libs/?.lua"
```

### Module Search Example

```lua
-- If you do: require("mymodule")
-- Lua searches:
-- 1. ./mymodule.lua
-- 2. /usr/share/lua/5.4/mymodule.lua
-- 3. ... (other paths)
```

## 6. Best Practices

### Good Module Structure

```lua
-- stringutils.lua
local M = {}

-- Module version
M._VERSION = "1.0.0"

-- Private helper
local function trim(str)
    return str:match("^%s*(.-)%s*$")
end

-- Public functions
function M.split(str, delimiter)
    local result = {}
    local pattern = string.format("([^%s]+)", delimiter)
    for match in string.gmatch(str, pattern) do
        table.insert(result, match)
    end
    return result
end

function M.capitalize(str)
    return str:sub(1, 1):upper() .. str:sub(2):lower()
end

-- Can also add to table directly
M.trim = trim  -- Export private function if needed

return M
```

### Organizing Larger Projects

```
myproject/
├── main.lua
├── config.lua
└── modules/
    ├── database.lua
    ├── utils.lua
    └── ui/
        ├── menu.lua
        └── dialog.lua
```

### Loading Nested Modules

```lua
-- Add to path
package.path = package.path .. ";./modules/?.lua;./modules/?/init.lua"

-- Load modules
local database = require("database")
local menu = require("ui.menu")
```

## Practical Examples

### Logger Module

```lua
-- logger.lua
local M = {}

M.levels = {
    DEBUG = 1,
    INFO = 2,
    WARN = 3,
    ERROR = 4
}

M.currentLevel = M.levels.INFO

function M.log(level, message)
    if level >= M.currentLevel then
        local levelName = ""
        for name, value in pairs(M.levels) do
            if value == level then
                levelName = name
                break
            end
        end
        
        local timestamp = os.date("%H:%M:%S")
        print(string.format("[%s] %s: %s", timestamp, levelName, message))
    end
end

function M.debug(msg)
    M.log(M.levels.DEBUG, msg)
end

function M.info(msg)
    M.log(M.levels.INFO, msg)
end

function M.error(msg)
    M.log(M.levels.ERROR, msg)
end

return M
```

### Configuration Module

```lua
-- config.lua
local M = {
    -- Default values
    debug = false,
    maxConnections = 100,
    timeout = 30,
    database = {
        host = "localhost",
        port = 5432,
        name = "mydb"
    }
}

function M.load(filename)
    -- Load from file and merge with defaults
    local file = io.open(filename, "r")
    if file then
        -- Parse and load config
        file:close()
    end
end

return M
```

## Key Takeaways

- ✅ Modules organize code into reusable units
- ✅ Use `return` to export module interface
- ✅ `require()` loads and caches modules
- ✅ Keep private functions local
- ✅ Use clear naming conventions
- ✅ Document your module's API
- ✅ Version your modules

## Next Steps

Move on to [Module 8: OOP](../08-oop/README.md) to learn object-oriented programming!
