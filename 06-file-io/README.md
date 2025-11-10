# Module 6: File I/O

Learn how to read from and write to files in Lua.

## Topics Covered

1. Opening and Closing Files
2. Reading Files
3. Writing Files
4. File Modes
5. Error Handling
6. Working with Directories
7. Practical Examples

## 1. Opening and Closing Files

### Basic File Operations

```lua
-- Open a file
local file = io.open("filename.txt", "r")

-- Always check if file opened successfully
if file then
    -- Do something with file
    file:close()
else
    print("Error opening file")
end
```

### File Modes

- `"r"` - Read mode (default)
- `"w"` - Write mode (overwrites)
- `"a"` - Append mode
- `"r+"` - Read and write
- `"w+"` - Read and write (overwrites)
- `"a+"` - Read and append

## 2. Reading Files

### Read Entire File

```lua
local file = io.open("data.txt", "r")
if file then
    local content = file:read("*a")
    print(content)
    file:close()
end
```

### Read Line by Line

```lua
local file = io.open("data.txt", "r")
if file then
    for line in file:lines() do
        print(line)
    end
    file:close()
end
```

### Read Modes

```lua
-- "*n" - Read a number
-- "*a" - Read entire file
-- "*l" - Read a line (default)
-- "*L" - Read a line with newline
-- number - Read that many bytes

local file = io.open("numbers.txt", "r")
if file then
    local num = file:read("*n")  -- Read number
    local line = file:read("*l") -- Read line
    local chars = file:read(5)   -- Read 5 characters
    file:close()
end
```

### Using io.input()

```lua
-- Set default input file
io.input("data.txt")

-- Now read from it
local line1 = io.read()
local line2 = io.read()

io.close()
```

## 3. Writing Files

### Write to File

```lua
local file = io.open("output.txt", "w")
if file then
    file:write("Hello, World!\n")
    file:write("This is line 2\n")
    file:close()
end
```

### Append to File

```lua
local file = io.open("output.txt", "a")
if file then
    file:write("Appended line\n")
    file:close()
end
```

### Using io.output()

```lua
-- Set default output file
io.output("output.txt")

-- Write to it
io.write("Line 1\n")
io.write("Line 2\n")

io.close()
```

### Write Table to File

```lua
local data = {
    "Apple",
    "Banana",
    "Orange"
}

local file = io.open("fruits.txt", "w")
if file then
    for _, fruit in ipairs(data) do
        file:write(fruit .. "\n")
    end
    file:close()
end
```

## 4. File Modes in Detail

```lua
-- Read mode
local file = io.open("file.txt", "r")

-- Write mode (creates new or overwrites)
local file = io.open("file.txt", "w")

-- Append mode (adds to end)
local file = io.open("file.txt", "a")

-- Read/Write mode
local file = io.open("file.txt", "r+")

-- Binary mode (add 'b')
local file = io.open("file.bin", "rb")
local file = io.open("file.bin", "wb")
```

## 5. Error Handling

### Proper Error Handling

```lua
local file, err = io.open("file.txt", "r")

if not file then
    print("Error: " .. err)
    return
end

-- Use the file
local content = file:read("*a")
file:close()
```

### Using pcall for Safety

```lua
local function readFile(filename)
    local file = io.open(filename, "r")
    if not file then
        return nil, "Cannot open file"
    end
    
    local content = file:read("*a")
    file:close()
    
    return content
end

local content, err = readFile("data.txt")
if content then
    print(content)
else
    print("Error: " .. err)
end
```

## 6. Working with Files

### Check if File Exists

```lua
local function fileExists(filename)
    local file = io.open(filename, "r")
    if file then
        file:close()
        return true
    end
    return false
end

if fileExists("config.txt") then
    print("File exists!")
end
```

### Copy File

```lua
local function copyFile(source, dest)
    local inFile = io.open(source, "r")
    if not inFile then
        return false, "Cannot open source"
    end
    
    local content = inFile:read("*a")
    inFile:close()
    
    local outFile = io.open(dest, "w")
    if not outFile then
        return false, "Cannot open destination"
    end
    
    outFile:write(content)
    outFile:close()
    
    return true
end

copyFile("original.txt", "copy.txt")
```

### Count Lines in File

```lua
local function countLines(filename)
    local file = io.open(filename, "r")
    if not file then return 0 end
    
    local count = 0
    for _ in file:lines() do
        count = count + 1
    end
    
    file:close()
    return count
end

print("Lines:", countLines("data.txt"))
```

## 7. Practical Examples

### Save and Load Configuration

```lua
-- Save config
local function saveConfig(config, filename)
    local file = io.open(filename, "w")
    if not file then return false end
    
    for key, value in pairs(config) do
        file:write(key .. "=" .. tostring(value) .. "\n")
    end
    
    file:close()
    return true
end

-- Load config
local function loadConfig(filename)
    local config = {}
    local file = io.open(filename, "r")
    
    if not file then return config end
    
    for line in file:lines() do
        local key, value = line:match("([^=]+)=(.+)")
        if key then
            config[key] = value
        end
    end
    
    file:close()
    return config
end

-- Usage
local settings = {
    username = "alice",
    volume = 80,
    theme = "dark"
}

saveConfig(settings, "config.txt")
local loaded = loadConfig("config.txt")
```

### CSV Reader

```lua
local function readCSV(filename)
    local data = {}
    local file = io.open(filename, "r")
    
    if not file then return data end
    
    for line in file:lines() do
        local row = {}
        for value in string.gmatch(line, "[^,]+") do
            table.insert(row, value)
        end
        table.insert(data, row)
    end
    
    file:close()
    return data
end
```

### Log File Writer

```lua
local function log(message, filename)
    filename = filename or "app.log"
    
    local file = io.open(filename, "a")
    if not file then return false end
    
    local timestamp = os.date("%Y-%m-%d %H:%M:%S")
    file:write(string.format("[%s] %s\n", timestamp, message))
    file:close()
    
    return true
end

-- Usage
log("Application started")
log("User logged in")
log("Error: File not found")
```

## Common Patterns

### Read File into Table

```lua
local function readLines(filename)
    local lines = {}
    local file = io.open(filename, "r")
    
    if not file then return lines end
    
    for line in file:lines() do
        table.insert(lines, line)
    end
    
    file:close()
    return lines
end
```

### Search in File

```lua
local function searchInFile(filename, pattern)
    local file = io.open(filename, "r")
    if not file then return {} end
    
    local results = {}
    local lineNum = 1
    
    for line in file:lines() do
        if string.find(line, pattern) then
            table.insert(results, {
                line = lineNum,
                content = line
            })
        end
        lineNum = lineNum + 1
    end
    
    file:close()
    return results
end
```

## Practice Exercises

### Exercise 1: Word Counter
Count words in a text file.

### Exercise 2: File Merger
Merge multiple text files into one.

### Exercise 3: Contact Manager
Save/load contacts to/from a file.

### Exercise 4: Simple Database
Create a simple text-based database.

## Key Takeaways

- ✅ Always check if file opened successfully
- ✅ Always close files when done
- ✅ Use appropriate file modes
- ✅ Handle errors gracefully
- ✅ `io.open()` for file operations
- ✅ `file:read()` and `file:write()` for I/O
- ✅ `file:lines()` for iterating lines

## Next Steps

Move on to [Module 7: Modules](../07-modules/README.md) to learn code organization!
