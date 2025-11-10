-- Lua Object-Oriented Programming Examples

print("=== Simple Class Example ===\n")

-- Define Dog class
local Dog = {}
Dog.__index = Dog

function Dog.new(name, breed)
    local self = setmetatable({}, Dog)
    self.name = name
    self.breed = breed
    return self
end

function Dog:bark()
    print(self.name .. " says: Woof!")
end

function Dog:info()
    print(string.format("%s is a %s", self.name, self.breed))
end

-- Create instances
local dog1 = Dog.new("Buddy", "Golden Retriever")
local dog2 = Dog.new("Max", "Beagle")

dog1:bark()
dog1:info()
dog2:bark()
dog2:info()

print("\n=== Inheritance Example ===\n")

-- Base class: Animal
local Animal = {}
Animal.__index = Animal

function Animal.new(name, species)
    local self = setmetatable({}, Animal)
    self.name = name
    self.species = species
    return self
end

function Animal:speak()
    print(self.name .. " the " .. self.species .. " makes a sound")
end

function Animal:info()
    print("Name: " .. self.name .. ", Species: " .. self.species)
end

-- Derived class: Cat
local Cat = setmetatable({}, Animal)
Cat.__index = Cat

function Cat.new(name, color)
    local self = Animal.new(name, "Cat")
    setmetatable(self, Cat)
    self.color = color
    return self
end

function Cat:speak()
    print(self.name .. " says: Meow!")
end

function Cat:purr()
    print(self.name .. " is purring...")
end

-- Usage
local animal = Animal.new("Generic", "Unknown")
animal:speak()

local cat = Cat.new("Whiskers", "Orange")
cat:speak()
cat:purr()
cat:info()  -- Inherited from Animal

print("\n=== Encapsulation Example ===\n")

-- Bank Account with private balance
local BankAccount = {}
BankAccount.__index = BankAccount

function BankAccount.new(owner, initialBalance)
    local balance = initialBalance or 0  -- Private variable
    
    local self = setmetatable({}, BankAccount)
    self.owner = owner
    
    function self:getBalance()
        return balance
    end
    
    function self:deposit(amount)
        if amount > 0 then
            balance = balance + amount
            print(string.format("%s deposited $%.2f. New balance: $%.2f", 
                self.owner, amount, balance))
            return true
        end
        return false
    end
    
    function self:withdraw(amount)
        if amount > 0 and amount <= balance then
            balance = balance - amount
            print(string.format("%s withdrew $%.2f. New balance: $%.2f", 
                self.owner, amount, balance))
            return true
        else
            print("Insufficient funds!")
            return false
        end
    end
    
    return self
end

local account = BankAccount.new("Alice", 1000)
print("Balance:", account:getBalance())
account:deposit(500)
account:withdraw(200)
account:withdraw(2000)  -- Will fail

print("\n=== Polymorphism Example ===\n")

-- Shape base class
local Shape = {}
Shape.__index = Shape

function Shape.new(name)
    local self = setmetatable({}, Shape)
    self.name = name
    return self
end

function Shape:area()
    return 0
end

function Shape:describe()
    print(self.name .. " - Area: " .. self:area())
end

-- Circle
local Circle = setmetatable({}, Shape)
Circle.__index = Circle

function Circle.new(radius)
    local self = Shape.new("Circle")
    setmetatable(self, Circle)
    self.radius = radius
    return self
end

function Circle:area()
    return math.pi * self.radius * self.radius
end

-- Rectangle
local Rectangle = setmetatable({}, Shape)
Rectangle.__index = Rectangle

function Rectangle.new(width, height)
    local self = Shape.new("Rectangle")
    setmetatable(self, Rectangle)
    self.width = width
    self.height = height
    return self
end

function Rectangle:area()
    return self.width * self.height
end

-- Triangle
local Triangle = setmetatable({}, Shape)
Triangle.__index = Triangle

function Triangle.new(base, height)
    local self = Shape.new("Triangle")
    setmetatable(self, Triangle)
    self.base = base
    self.height = height
    return self
end

function Triangle:area()
    return 0.5 * self.base * self.height
end

-- Polymorphism in action
local shapes = {
    Circle.new(5),
    Rectangle.new(4, 6),
    Triangle.new(3, 8),
    Circle.new(3)
}

print("All shapes:")
for _, shape in ipairs(shapes) do
    shape:describe()
end

print("\n=== Complete RPG Example ===\n")

-- Character base class
local Character = {}
Character.__index = Character

function Character.new(name, health)
    local self = setmetatable({}, Character)
    self.name = name
    self.health = health
    self.maxHealth = health
    return self
end

function Character:takeDamage(amount)
    self.health = math.max(0, self.health - amount)
    print(string.format("%s took %d damage! HP: %d/%d", 
        self.name, amount, self.health, self.maxHealth))
end

function Character:heal(amount)
    self.health = math.min(self.maxHealth, self.health + amount)
    print(string.format("%s healed %d HP! HP: %d/%d", 
        self.name, amount, self.health, self.maxHealth))
end

function Character:isAlive()
    return self.health > 0
end

-- Warrior
local Warrior = setmetatable({}, Character)
Warrior.__index = Warrior

function Warrior.new(name)
    local self = Character.new(name, 150)
    setmetatable(self, Warrior)
    self.armor = 10
    return self
end

function Warrior:takeDamage(amount)
    local reducedDamage = math.max(0, amount - self.armor)
    print(string.format("%s's armor reduces damage by %d!", 
        self.name, self.armor))
    Character.takeDamage(self, reducedDamage)
end

function Warrior:slash(target)
    print(self.name .. " slashes " .. target.name .. "!")
    target:takeDamage(30)
end

-- Mage
local Mage = setmetatable({}, Character)
Mage.__index = Mage

function Mage.new(name)
    local self = Character.new(name, 80)
    setmetatable(self, Mage)
    self.mana = 100
    return self
end

function Mage:fireball(target)
    if self.mana >= 20 then
        self.mana = self.mana - 20
        print(string.format("%s casts Fireball! (Mana: %d)", 
            self.name, self.mana))
        target:takeDamage(50)
    else
        print(self.name .. " doesn't have enough mana!")
    end
end

-- Battle simulation
local warrior = Warrior.new("Conan")
local mage = Mage.new("Gandalf")

print("=== Battle Start ===")
warrior:slash(mage)
mage:fireball(warrior)
mage:fireball(warrior)
warrior:slash(mage)
mage:heal(20)
