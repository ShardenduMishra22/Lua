-- Exercise 4: Pattern Printing
-- Print various patterns using nested loops

print("=== Pattern 1: Right Triangle ===\n")
for i = 1, 5 do
    for j = 1, i do
        io.write("* ")
    end
    print()
end

print("\n=== Pattern 2: Inverted Triangle ===\n")
for i = 5, 1, -1 do
    for j = 1, i do
        io.write("* ")
    end
    print()
end

print("\n=== Pattern 3: Number Pyramid ===\n")
for i = 1, 5 do
    for j = 1, i do
        io.write(j .. " ")
    end
    print()
end

print("\n=== Pattern 4: Multiplication Table ===\n")
io.write("   ")
for i = 1, 10 do
    io.write(string.format("%4d", i))
end
print("\n" .. string.rep("-", 44))

for i = 1, 10 do
    io.write(string.format("%2d |", i))
    for j = 1, 10 do
        io.write(string.format("%4d", i * j))
    end
    print()
end

print("\n=== Pattern 5: Diamond ===\n")
local n = 5

-- Upper half
for i = 1, n do
    -- Spaces
    for j = 1, n - i do
        io.write(" ")
    end
    -- Stars
    for j = 1, 2 * i - 1 do
        io.write("*")
    end
    print()
end

-- Lower half
for i = n - 1, 1, -1 do
    -- Spaces
    for j = 1, n - i do
        io.write(" ")
    end
    -- Stars
    for j = 1, 2 * i - 1 do
        io.write("*")
    end
    print()
end

print("\n=== Pattern 6: Checkerboard ===\n")
for i = 1, 8 do
    for j = 1, 8 do
        if (i + j) % 2 == 0 then
            io.write("# ")
        else
            io.write(". ")
        end
    end
    print()
end
