-- Exercise 3: Number Guessing Game
-- Computer picks a random number, user guesses

math.randomseed(os.time())

print("=== Number Guessing Game ===\n")
print("I'm thinking of a number between 1 and 100")

local target = math.random(1, 100)
local guesses = 0
local maxGuesses = 10

repeat
    io.write("\nEnter your guess: ")
    local input = io.read("*n")
    
    if not input then
        print("Invalid input! Please enter a number.")
        io.read()  -- Clear buffer
    else
        guesses = guesses + 1
        
        if input == target then
            print("Congratulations! You found it in " .. guesses .. " guesses!")
            break
        elseif input < target then
            print("Too low!")
        else
            print("Too high!")
        end
        
        if guesses >= maxGuesses then
            print("\nGame Over! The number was " .. target)
            break
        end
        
        print("Guesses remaining: " .. (maxGuesses - guesses))
    end
until false
