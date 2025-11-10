-- Lua Coroutines Examples

print("=== Basic Coroutine ===\n")

local co = coroutine.create(function()
    print("Hello from coroutine!")
    coroutine.yield()
    print("Coroutine resumed")
    coroutine.yield()
    print("Coroutine finished")
end)

print("Status:", coroutine.status(co))
coroutine.resume(co)
print("Status:", coroutine.status(co))
coroutine.resume(co)
print("Status:", coroutine.status(co))
coroutine.resume(co)
print("Status:", coroutine.status(co))

print("\n=== Coroutine with Values ===\n")

local co = coroutine.create(function(a, b)
    print("Received:", a, b)
    local x, y = coroutine.yield(a + b)
    print("Received after yield:", x, y)
    return x * y
end)

local status, result = coroutine.resume(co, 10, 20)
print("Result:", result)

status, result = coroutine.resume(co, 5, 6)
print("Final result:", result)

print("\n=== Producer-Consumer ===\n")

local function producer()
    return coroutine.create(function()
        for i = 1, 5 do
            print("Producing:", i)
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

print("Producer-Consumer pattern:")
consumer(producer())

print("\n=== Custom Iterator ===\n")

local function range(from, to, step)
    step = step or 1
    return coroutine.wrap(function()
        for i = from, to, step do
            coroutine.yield(i)
        end
    end)
end

print("Range 1 to 10 by 2:")
for num in range(1, 10, 2) do
    print(num)
end

print("\n=== Fibonacci Generator ===\n")

local function fibonacci()
    return coroutine.wrap(function()
        local a, b = 0, 1
        while true do
            coroutine.yield(a)
            a, b = b, a + b
        end
    end)
end

print("First 10 Fibonacci numbers:")
local fib = fibonacci()
for i = 1, 10 do
    io.write(fib() .. " ")
end
print()

print("\n=== Task Scheduler ===\n")

local tasks = {}

local function addTask(name, func)
    tasks[name] = {
        coroutine = coroutine.create(func),
        name = name
    }
end

local function runTasks()
    print("Running tasks cooperatively...\n")
    
    local allDone = false
    local iteration = 1
    
    while not allDone do
        allDone = true
        
        print("=== Iteration", iteration, "===")
        for name, task in pairs(tasks) do
            if coroutine.status(task.coroutine) ~= "dead" then
                allDone = false
                coroutine.resume(task.coroutine)
            end
        end
        iteration = iteration + 1
        print()
    end
    
    print("All tasks completed!")
end

-- Add some tasks
addTask("Counter", function()
    for i = 1, 3 do
        print("  Counter:", i)
        coroutine.yield()
    end
end)

addTask("Letters", function()
    for _, letter in ipairs({"A", "B", "C", "D", "E"}) do
        print("  Letter:", letter)
        coroutine.yield()
    end
end)

addTask("Timer", function()
    for i = 3, 1, -1 do
        print("  Timer:", i)
        coroutine.yield()
    end
    print("  Timer: Done!")
end)

runTasks()

print("\n=== Pipeline Pattern ===\n")

local function numbers(max)
    return coroutine.wrap(function()
        for i = 1, max do
            coroutine.yield(i)
        end
    end)
end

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

-- Build pipeline: numbers -> filter evens -> square
local source = numbers(20)
local evens = filter(function(x) return x % 2 == 0 end, source)
local squared = map(function(x) return x * x end, evens)

print("Even numbers (1-20) squared:")
for num in squared do
    io.write(num .. " ")
end
print()

print("\n=== Download Simulator ===\n")

local function download(filename, chunks)
    return coroutine.create(function()
        for i = 1, chunks do
            local progress = math.floor((i / chunks) * 100)
            print(string.format("%s: %d%% [%s%s]", 
                filename, 
                progress,
                string.rep("=", i),
                string.rep("-", chunks - i)))
            coroutine.yield()
        end
        print(filename .. ": Complete! ✓")
    end)
end

local downloads = {
    download("file1.txt", 5),
    download("file2.zip", 7),
    download("file3.mp4", 4)
}

print("Downloading files cooperatively:\n")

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

print("\nAll downloads complete!")
