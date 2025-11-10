-- Lua File I/O Examples

print("=== Writing to a File ===\n")

-- Write to file
local file = io.open("example.txt", "w")
if file then
    file:write("Hello, File!\n")
    file:write("This is line 2\n")
    file:write("This is line 3\n")
    file:close()
    print("✓ File written successfully")
else
    print("✗ Error opening file for writing")
end

print("\n=== Reading Entire File ===\n")

local file = io.open("example.txt", "r")
if file then
    local content = file:read("*a")
    print("File content:")
    print(content)
    file:close()
else
    print("✗ Error opening file for reading")
end

print("\n=== Reading Line by Line ===\n")

local file = io.open("example.txt", "r")
if file then
    local lineNum = 1
    for line in file:lines() do
        print(string.format("Line %d: %s", lineNum, line))
        lineNum = lineNum + 1
    end
    file:close()
end

print("\n=== Appending to File ===\n")

local file = io.open("example.txt", "a")
if file then
    file:write("Appended line 4\n")
    file:close()
    print("✓ Line appended")
end

-- Read again to verify
local file = io.open("example.txt", "r")
if file then
    print("\nFile content after append:")
    print(file:read("*a"))
    file:close()
end

print("\n=== Error Handling ===\n")

local file, err = io.open("nonexistent.txt", "r")
if not file then
    print("Error: " .. err)
else
    file:close()
end

print("\n=== Utility Functions ===\n")

-- Check if file exists
local function fileExists(filename)
    local file = io.open(filename, "r")
    if file then
        file:close()
        return true
    end
    return false
end

print("example.txt exists:", fileExists("example.txt"))
print("missing.txt exists:", fileExists("missing.txt"))

-- Count lines in file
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

print("Lines in example.txt:", countLines("example.txt"))

-- Read file into table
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

local lines = readLines("example.txt")
print("\nLines as table:")
for i, line in ipairs(lines) do
    print(i, line)
end

print("\n=== Writing Table to File ===\n")

local fruits = {"Apple", "Banana", "Orange", "Mango"}

local file = io.open("fruits.txt", "w")
if file then
    for _, fruit in ipairs(fruits) do
        file:write(fruit .. "\n")
    end
    file:close()
    print("✓ Fruits written to file")
end

-- Read back
print("\nFruits from file:")
local file = io.open("fruits.txt", "r")
if file then
    for line in file:lines() do
        print("- " .. line)
    end
    file:close()
end

print("\n=== Simple Logging ===\n")

local function log(message, filename)
    filename = filename or "app.log"
    
    local file = io.open(filename, "a")
    if not file then return false end
    
    local timestamp = os.date("%Y-%m-%d %H:%M:%S")
    file:write(string.format("[%s] %s\n", timestamp, message))
    file:close()
    
    return true
end

log("Application started")
log("User logged in")
log("Processing data...")
log("Application closed")

print("✓ Log entries written to app.log")

-- Cleanup
print("\n=== Cleaning Up ===\n")
os.remove("example.txt")
os.remove("fruits.txt")
print("✓ Example files cleaned up")
