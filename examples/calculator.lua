-- Simple Calculator in Lua
-- A practical example demonstrating basic Lua concepts

print("=================================")
print("    Simple Lua Calculator")
print("=================================\n")

-- Function to display menu
local function showMenu()
    print("\nOperations:")
    print("1. Addition (+)")
    print("2. Subtraction (-)")
    print("3. Multiplication (*)")
    print("4. Division (/)")
    print("5. Modulo (%)")
    print("6. Power (^)")
    print("7. Exit")
    print()
end

-- Function to get number input
local function getNumber(prompt)
    io.write(prompt)
    local num = io.read("*n")
    io.read()  -- Clear buffer
    return num
end

-- Function to perform calculation
local function calculate(num1, num2, operation)
    if operation == 1 then
        return num1 + num2, "+"
    elseif operation == 2 then
        return num1 - num2, "-"
    elseif operation == 3 then
        return num1 * num2, "*"
    elseif operation == 4 then
        if num2 == 0 then
            return nil, "Error: Division by zero"
        end
        return num1 / num2, "/"
    elseif operation == 5 then
        if num2 == 0 then
            return nil, "Error: Modulo by zero"
        end
        return num1 % num2, "%"
    elseif operation == 6 then
        return num1 ^ num2, "^"
    else
        return nil, "Invalid operation"
    end
end

-- Main program loop
while true do
    showMenu()
    
    io.write("Choose operation (1-7): ")
    local choice = io.read("*n")
    io.read()  -- Clear buffer
    
    if choice == 7 then
        print("\nThank you for using the calculator!")
        break
    end
    
    if choice and choice >= 1 and choice <= 6 then
        local num1 = getNumber("Enter first number: ")
        local num2 = getNumber("Enter second number: ")
        
        if num1 and num2 then
            local result, operator = calculate(num1, num2, choice)
            
            if result then
                print(string.format("\nResult: %.2f %s %.2f = %.2f", num1, operator, num2, result))
            else
                print("\n" .. operator)  -- Error message
            end
        else
            print("\nInvalid input! Please enter valid numbers.")
        end
    else
        print("\nInvalid choice! Please choose 1-7.")
    end
    
    print("\n" .. string.rep("-", 35))
end
