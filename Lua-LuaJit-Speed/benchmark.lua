-- Benchmark script to test Lua vs LuaJIT performance
-- This script performs various compute-intensive operations

local function fibonacci(n)
    if n <= 1 then
        return n
    end
    return fibonacci(n - 1) + fibonacci(n - 2)
end

local function iterative_fibonacci(n)
    if n <= 1 then
        return n
    end
    local a, b = 0, 1
    for i = 2, n do
        a, b = b, a + b
    end
    return b
end

local function matrix_multiplication(size)
    local a = {}
    local b = {}
    local c = {}
    
    -- Initialize matrices
    for i = 1, size do
        a[i] = {}
        b[i] = {}
        c[i] = {}
        for j = 1, size do
            a[i][j] = i + j
            b[i][j] = i * j
            c[i][j] = 0
        end
    end
    
    -- Multiply matrices
    for i = 1, size do
        for j = 1, size do
            for k = 1, size do
                c[i][j] = c[i][j] + a[i][k] * b[k][j]
            end
        end
    end
    
    return c[1][1]
end

local function prime_sieve(n)
    local is_prime = {}
    for i = 2, n do
        is_prime[i] = true
    end
    
    for i = 2, math.sqrt(n) do
        if is_prime[i] then
            for j = i * i, n, i do
                is_prime[j] = false
            end
        end
    end
    
    local count = 0
    for i = 2, n do
        if is_prime[i] then
            count = count + 1
        end
    end
    
    return count
end

local function numerical_integration(n)
    local sum = 0
    local dx = 1.0 / n
    
    for i = 0, n - 1 do
        local x = i * dx
        sum = sum + math.sin(x) * math.cos(x) * math.exp(-x)
    end
    
    return sum * dx
end

local function string_operations(iterations)
    local str = ""
    local result = 0
    
    for i = 1, iterations do
        str = "test" .. i
        result = result + #str
    end
    
    return result
end

local function table_operations(size)
    local t = {}
    
    -- Insert elements
    for i = 1, size do
        t[i] = i * 2
    end
    
    -- Sum all elements
    local sum = 0
    for i = 1, size do
        sum = sum + t[i]
    end
    
    -- Sort table
    table.sort(t, function(a, b) return a > b end)
    
    return sum
end

-- Benchmark function
local function benchmark(name, func, ...)
    local start_time = os.clock()
    local result = func(...)
    local end_time = os.clock()
    local elapsed = end_time - start_time
    
    print(string.format("%-30s: %.6f seconds (result: %s)", name, elapsed, tostring(result)))
    return elapsed
end

-- Main benchmark suite
print(string.rep("=", 70))
print("Lua Performance Benchmark")
print(string.rep("=", 70))
print("Lua Version: " .. (_VERSION or "Unknown"))
print("JIT Status: " .. (jit and "ENABLED (LuaJIT " .. jit.version .. ")" or "DISABLED (Standard Lua)"))
print(string.rep("=", 70))
print("")

local total_time = 0

print("1. Recursive Fibonacci (n=35)")
total_time = total_time + benchmark("Recursive Fibonacci", fibonacci, 35)
print("")

print("2. Iterative Fibonacci (n=1000000)")
total_time = total_time + benchmark("Iterative Fibonacci", iterative_fibonacci, 1000000)
print("")

print("3. Matrix Multiplication (200x200)")
total_time = total_time + benchmark("Matrix Multiplication", matrix_multiplication, 200)
print("")

print("4. Prime Sieve (n=1000000)")
total_time = total_time + benchmark("Prime Sieve", prime_sieve, 1000000)
print("")

print("5. Numerical Integration (n=10000000)")
total_time = total_time + benchmark("Numerical Integration", numerical_integration, 10000000)
print("")

print("6. String Operations (n=100000)")
total_time = total_time + benchmark("String Operations", string_operations, 100000)
print("")

print("7. Table Operations (n=1000000)")
total_time = total_time + benchmark("Table Operations", table_operations, 1000000)
print("")

print(string.rep("=", 70))
print(string.format("TOTAL TIME: %.6f seconds", total_time))
print(string.rep("=", 70))
