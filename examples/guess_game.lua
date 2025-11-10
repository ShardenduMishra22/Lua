-- Guess the Number Game
-- Fun game demonstrating loops, conditionals, and user input

math.randomseed(os.time())

print("=================================")
print("    GUESS THE NUMBER GAME")
print("=================================\n")

local function playGame(min, max, maxAttempts)
    local target = math.random(min, max)
    local attempts = 0
    
    print(string.format("I'm thinking of a number between %d and %d", min, max))
    print(string.format("You have %d attempts to guess it!\n", maxAttempts))
    
    repeat
        io.write("Your guess: ")
        local guess = io.read("*n")
        io.read()  -- Clear buffer
        
        if not guess then
            print("Invalid input! Please enter a number.")
        else
            attempts = attempts + 1
            
            if guess == target then
                print(string.format("\n🎉 Congratulations! You found it in %d attempts!", attempts))
                return true
            elseif guess < target then
                print("📈 Too low!")
            else
                print("📉 Too high!")
            end
            
            if attempts >= maxAttempts then
                print(string.format("\n💥 Game Over! The number was %d", target))
                return false
            else
                print(string.format("Attempts remaining: %d\n", maxAttempts - attempts))
            end
        end
    until false
end

-- Game statistics
local stats = {
    gamesPlayed = 0,
    gamesWon = 0,
    totalAttempts = 0
}

-- Main game loop
while true do
    print("\n" .. string.rep("-", 50))
    print("DIFFICULTY:")
    print("1. Easy (1-50, 10 attempts)")
    print("2. Medium (1-100, 7 attempts)")
    print("3. Hard (1-200, 5 attempts)")
    print("4. View Statistics")
    print("5. Exit")
    print(string.rep("-", 50))
    
    io.write("\nChoose: ")
    local choice = io.read("*n")
    io.read()
    
    if choice == 1 then
        stats.gamesPlayed = stats.gamesPlayed + 1
        if playGame(1, 50, 10) then
            stats.gamesWon = stats.gamesWon + 1
        end
        
    elseif choice == 2 then
        stats.gamesPlayed = stats.gamesPlayed + 1
        if playGame(1, 100, 7) then
            stats.gamesWon = stats.gamesWon + 1
        end
        
    elseif choice == 3 then
        stats.gamesPlayed = stats.gamesPlayed + 1
        if playGame(1, 200, 5) then
            stats.gamesWon = stats.gamesWon + 1
        end
        
    elseif choice == 4 then
        print("\n" .. string.rep("=", 50))
        print("STATISTICS")
        print(string.rep("=", 50))
        print("Games Played:", stats.gamesPlayed)
        print("Games Won:", stats.gamesWon)
        if stats.gamesPlayed > 0 then
            local winRate = (stats.gamesWon / stats.gamesPlayed) * 100
            print(string.format("Win Rate: %.1f%%", winRate))
        end
        print(string.rep("=", 50))
        
    elseif choice == 5 then
        print("\nThanks for playing! Goodbye! 👋")
        break
        
    else
        print("Invalid choice! Please choose 1-5.")
    end
end
