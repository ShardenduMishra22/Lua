-- Exercise 2: Prime Number Checker
-- Check if a number is prime

local function isPrime(n)
    if n < 2 then
        return false
    end
    
    if n == 2 then
        return true
    end
    
    if n % 2 == 0 then
        return false
    end
    
    -- Check odd divisors up to sqrt(n)
    for i = 3, math.sqrt(n), 2 do
        if n % i == 0 then
            return false
        end
    end
    
    return true
end

-- Test the function
print("=== Prime Number Checker ===\n")

local testNumbers = {2, 3, 4, 5, 10, 11, 17, 20, 23, 29, 30, 97, 100}

for _, num in ipairs(testNumbers) do
    if isPrime(num) then
        print(num, "is prime")
    else
        print(num, "is not prime")
    end
end

-- Find all primes under 50
print("\n=== Primes under 50 ===\n")
for i = 2, 50 do
    if isPrime(i) then
        io.write(i .. " ")
    end
end
print()
