# Module 10: Coroutines

Learn cooperative multitasking with Lua coroutines.

## Topics Covered

1. What are Coroutines?
2. Creating Coroutines
3. Yield and Resume
4. Coroutine Status
5. Passing Values
6. Practical Examples
7. Common Patterns

## 1. What are Coroutines?

Coroutines allow you to pause and resume function execution. They enable cooperative multitasking without threads.

**Key Concepts:**
- **Cooperative**: Coroutines voluntarily yield control
- **Not parallel**: Only one coroutine runs at a time
- **Lightweight**: Much cheaper than OS threads

## 2. Creating Coroutines

### Basic Creation

```lua
-- Create a coroutine
local co = coroutine.create(function()
    print("Hello from coroutine!")
end)

-- Check type
print(type(co))  -- thread

-- Run it
coroutine.resume(co)  -- Hello from coroutine!
```

### Using coroutine.wrap

```lua
-- Alternative: coroutine.wrap
local co = coroutine.wrap(function()
    print("Hello!")
end)

co()  -- Simpler syntax, no need for resume
```

## 3. Yield and Resume

### Basic Yield

```lua
local co = coroutine.create(function()
    print("Coroutine started")
    coroutine.yield()
    print("Coroutine resumed")
    coroutine.yield()
    print("Coroutine finished")
end)

coroutine.resume(co)  -- Coroutine started
coroutine.resume(co)  -- Coroutine resumed
coroutine.resume(co)  -- Coroutine finished
```

### Yield in Loop

```lua
local co = coroutine.create(function()
    for i = 1, 5 do
        print("Count:", i)
        coroutine.yield()
    end
end)

-- Resume multiple times
for i = 1, 5 do
    coroutine.resume(co)
end
```

## 4. Coroutine Status

```lua
local co = coroutine.create(function()
    coroutine.yield()
end)

print(coroutine.status(co))  -- suspended

coroutine.resume(co)
print(coroutine.status(co))  -- suspended

coroutine.resume(co)
print(coroutine.status(co))  -- dead
```

**Status Values:**
- `"suspended"` - Created or yielded
- `"running"` - Currently executing
- `"normal"` - Resumed another coroutine
- `"dead"` - Finished or error

## 5. Passing Values

### Resume to Coroutine

```lua
local co = coroutine.create(function(a, b)
    print("Received:", a, b)
    local c, d = coroutine.yield()
    print("Received after yield:", c, d)
end)

coroutine.resume(co, 10, 20)      -- Received: 10 20
coroutine.resume(co, 30, 40)      -- Received after yield: 30 40
```

### Yield to Caller

```lua
local co = coroutine.create(function()
    coroutine.yield("hello")
    coroutine.yield("world")
    return "done"
end)

local status, value = coroutine.resume(co)
print(value)  -- hello

status, value = coroutine.resume(co)
print(value)  -- world

status, value = coroutine.resume(co)
print(value)  -- done
```

## 6. Practical Examples

### Producer-Consumer Pattern

```lua
local function producer()
    return coroutine.create(function()
        for i = 1, 10 do
            coroutine.yield(i * i)
        end
    end)
end

local function consumer(prod)
    while true do
        local status, value = coroutine.resume(prod)
        if not status or not value then break end
        print("Consumed:", value)
    end
end

consumer(producer())
```

### Iterator Using Coroutine

```lua
local function range(from, to)
    return coroutine.wrap(function()
        for i = from, to do
            coroutine.yield(i)
        end
    end)
end

-- Usage
for num in range(1, 5) do
    print(num)
end
```

### Task Scheduler

```lua
local tasks = {}

local function addTask(name, func)
    tasks[name] = coroutine.create(func)
end

local function runTasks()
    local allDone = false
    
    while not allDone do
        allDone = true
        
        for name, task in pairs(tasks) do
            if coroutine.status(task) ~= "dead" then
                allDone = false
                local status, err = coroutine.resume(task)
                if not status then
                    print("Error in task " .. name .. ":", err)
                end
            end
        end
    end
end

-- Add tasks
addTask("task1", function()
    for i = 1, 3 do
        print("Task 1 - Step", i)
        coroutine.yield()
    end
end)

addTask("task2", function()
    for i = 1, 5 do
        print("Task 2 - Step", i)
        coroutine.yield()
    end
end)

runTasks()
```

### File Reader (Lazy Loading)

```lua
local function fileLines(filename)
    return coroutine.wrap(function()
        local file = io.open(filename, "r")
        if not file then return end
        
        for line in file:lines() do
            coroutine.yield(line)
        end
        
        file:close()
    end)
end

-- Usage (reads one line at a time)
for line in fileLines("data.txt") do
    print(line)
end
```

### Pipeline Pattern

```lua
local function filter(pred, source)
    return coroutine.wrap(function()
        for value in source do
            if pred(value) then
                coroutine.yield(value)
            end
        end
    end)
end

local function map(func, source)
    return coroutine.wrap(function()
        for value in source do
            coroutine.yield(func(value))
        end
    end)
end

-- Example: Process numbers
local function numbers()
    return coroutine.wrap(function()
        for i = 1, 10 do
            coroutine.yield(i)
        end
    end)
end

-- Pipeline: numbers -> filter evens -> double
local evens = filter(function(x) return x % 2 == 0 end, numbers())
local doubled = map(function(x) return x * 2 end, evens)

for num in doubled do
    print(num)  -- 4, 8, 12, 16, 20
end
```

## 7. Common Patterns

### Generator Pattern

```lua
local function fibonacci()
    return coroutine.wrap(function()
        local a, b = 0, 1
        while true do
            coroutine.yield(a)
            a, b = b, a + b
        end
    end)
end

local fib = fibonacci()
for i = 1, 10 do
    print(fib())
end
```

### Cooperative Download Simulator

```lua
local function download(filename, size)
    return coroutine.create(function()
        print("Starting download:", filename)
        
        for i = 1, size do
            print(string.format("%s: %d%%", filename, (i/size)*100))
            coroutine.yield()
        end
        
        print("Completed:", filename)
    end)
end

local downloads = {
    download("file1.txt", 5),
    download("file2.txt", 3),
    download("file3.txt", 4)
}

-- Run all downloads cooperatively
local active = #downloads
while active > 0 do
    active = 0
    for _, dl in ipairs(downloads) do
        if coroutine.status(dl) ~= "dead" then
            active = active + 1
            coroutine.resume(dl)
        end
    end
end
```

## Coroutine vs Thread

| Feature | Coroutine | Thread |
|---------|-----------|--------|
| Concurrency | Cooperative | Preemptive |
| Overhead | Very low | Higher |
| Switching | Manual (yield) | Automatic |
| Parallelism | No | Yes |
| Data sharing | Easy | Needs synchronization |

## Key Takeaways

- ✅ Coroutines enable cooperative multitasking
- ✅ `coroutine.create()` creates a coroutine
- ✅ `coroutine.resume()` runs/continues execution
- ✅ `coroutine.yield()` pauses execution
- ✅ `coroutine.wrap()` for simpler syntax
- ✅ Great for iterators and producers
- ✅ Not true parallelism

## Next Steps

Move on to [Module 11: Advanced Topics](../11-advanced/README.md) for final advanced concepts!
