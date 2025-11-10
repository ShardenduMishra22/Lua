# Module 8: Object-Oriented Programming

Learn how to implement OOP concepts in Lua using tables and metatables.

## Topics Covered

1. OOP Basics in Lua
2. Creating Classes
3. Constructors
4. Methods
5. Inheritance
6. Encapsulation
7. Polymorphism

## 1. OOP Basics in Lua

Lua doesn't have built-in classes, but we can implement OOP using tables and metatables.

## 2. Creating Classes

### Simple Class

```lua
-- Define the class
local Dog = {}
Dog.__index = Dog

-- Constructor
function Dog.new(name, breed)
    local self = setmetatable({}, Dog)
    self.name = name
    self.breed = breed
    return self
end

-- Methods
function Dog:bark()
    print(self.name .. " says: Woof!")
end

function Dog:info()
    print("Name: " .. self.name .. ", Breed: " .. self.breed)
end

-- Usage
local myDog = Dog.new("Buddy", "Golden Retriever")
myDog:bark()
myDog:info()
```

### Understanding self and colon syntax

```lua
-- These are equivalent:
dog:bark()
dog.bark(dog)

-- : automatically passes self as first parameter
function Dog:method()
    -- self is available here
end

-- Equivalent to:
function Dog.method(self)
    -- self must be passed explicitly
end
```

## 3. Constructors

### Basic Constructor

```lua
local Person = {}
Person.__index = Person

function Person.new(name, age)
    local self = setmetatable({}, Person)
    self.name = name
    self.age = age
    return self
end
```

### Constructor with Validation

```lua
function Person.new(name, age)
    assert(type(name) == "string", "Name must be a string")
    assert(type(age) == "number" and age >= 0, "Age must be a positive number")
    
    local self = setmetatable({}, Person)
    self.name = name
    self.age = age
    return self
end
```

### Constructor with Defaults

```lua
function Person.new(options)
    options = options or {}
    
    local self = setmetatable({}, Person)
    self.name = options.name or "Unknown"
    self.age = options.age or 0
    self.city = options.city or "Unknown"
    return self
end

-- Usage
local p1 = Person.new({name = "Alice", age = 30})
local p2 = Person.new({name = "Bob"})  -- age defaults to 0
```

## 4. Methods

### Instance Methods

```lua
function Person:greet()
    print("Hello, I'm " .. self.name)
end

function Person:birthday()
    self.age = self.age + 1
    print(self.name .. " is now " .. self.age)
end

function Person:canVote()
    return self.age >= 18
end
```

### Static Methods (Class Methods)

```lua
-- Static method (no self)
function Person.species()
    return "Homo sapiens"
end

-- Usage
print(Person.species())  -- No instance needed
```

## 5. Inheritance

### Basic Inheritance

```lua
-- Base class
local Animal = {}
Animal.__index = Animal

function Animal.new(name)
    local self = setmetatable({}, Animal)
    self.name = name
    return self
end

function Animal:speak()
    print(self.name .. " makes a sound")
end

-- Derived class
local Dog = setmetatable({}, Animal)
Dog.__index = Dog

function Dog.new(name, breed)
    local self = Animal.new(name)
    setmetatable(self, Dog)
    self.breed = breed
    return self
end

-- Override method
function Dog:speak()
    print(self.name .. " barks!")
end

-- Add new method
function Dog:fetch()
    print(self.name .. " fetches the ball")
end

-- Usage
local animal = Animal.new("Generic")
animal:speak()  -- Generic makes a sound

local dog = Dog.new("Buddy", "Labrador")
dog:speak()  -- Buddy barks!
dog:fetch()  -- Buddy fetches the ball
```

### Calling Parent Methods

```lua
function Dog:speak()
    -- Call parent method
    Animal.speak(self)
    print(self.name .. " also barks!")
end
```

### Multi-level Inheritance

```lua
local Animal = {}
Animal.__index = Animal

function Animal.new(name)
    local self = setmetatable({}, Animal)
    self.name = name
    return self
end

function Animal:eat()
    print(self.name .. " is eating")
end

-- Dog inherits from Animal
local Dog = setmetatable({}, Animal)
Dog.__index = Dog

function Dog.new(name, breed)
    local self = Animal.new(name)
    setmetatable(self, Dog)
    self.breed = breed
    return self
end

function Dog:bark()
    print("Woof!")
end

-- Puppy inherits from Dog
local Puppy = setmetatable({}, Dog)
Puppy.__index = Puppy

function Puppy.new(name, breed)
    local self = Dog.new(name, breed)
    setmetatable(self, Puppy)
    self.isPlayful = true
    return self
end

function Puppy:play()
    print(self.name .. " is playing!")
end

-- Usage
local puppy = Puppy.new("Max", "Beagle")
puppy:eat()   -- From Animal
puppy:bark()  -- From Dog
puppy:play()  -- From Puppy
```

## 6. Encapsulation

### Private Members

```lua
local BankAccount = {}
BankAccount.__index = BankAccount

function BankAccount.new(initialBalance)
    local balance = initialBalance or 0  -- Private variable
    
    local self = setmetatable({}, BankAccount)
    
    -- Getter
    function self:getBalance()
        return balance
    end
    
    -- Methods that access private data
    function self:deposit(amount)
        if amount > 0 then
            balance = balance + amount
            return true
        end
        return false
    end
    
    function self:withdraw(amount)
        if amount > 0 and amount <= balance then
            balance = balance - amount
            return true
        end
        return false
    end
    
    return self
end

-- Usage
local account = BankAccount.new(100)
print(account:getBalance())  -- 100
account:deposit(50)
print(account:getBalance())  -- 150
-- print(account.balance)  -- nil (private!)
```

### Using Prefixes for Privacy (Convention)

```lua
local Person = {}
Person.__index = Person

function Person.new(name)
    local self = setmetatable({}, Person)
    self._name = name  -- _ prefix indicates private
    return self
end

function Person:getName()
    return self._name
end
```

## 7. Polymorphism

### Method Overriding

```lua
local Shape = {}
Shape.__index = Shape

function Shape.new()
    return setmetatable({}, Shape)
end

function Shape:area()
    return 0
end

-- Circle
local Circle = setmetatable({}, Shape)
Circle.__index = Circle

function Circle.new(radius)
    local self = Shape.new()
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
    local self = Shape.new()
    setmetatable(self, Rectangle)
    self.width = width
    self.height = height
    return self
end

function Rectangle:area()
    return self.width * self.height
end

-- Usage (polymorphism)
local shapes = {
    Circle.new(5),
    Rectangle.new(4, 6),
    Circle.new(3)
}

for _, shape in ipairs(shapes) do
    print("Area:", shape:area())
end
```

## Complete Example: RPG Character System

```lua
-- Base Character class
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
    print(self.name .. " took " .. amount .. " damage! HP: " .. self.health)
end

function Character:heal(amount)
    self.health = math.min(self.maxHealth, self.health + amount)
    print(self.name .. " healed " .. amount .. "! HP: " .. self.health)
end

function Character:isAlive()
    return self.health > 0
end

-- Warrior class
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
    Character.takeDamage(self, reducedDamage)
end

function Warrior:slash(target)
    print(self.name .. " slashes " .. target.name .. "!")
    target:takeDamage(30)
end

-- Mage class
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
        print(self.name .. " casts Fireball at " .. target.name .. "!")
        target:takeDamage(50)
    else
        print(self.name .. " doesn't have enough mana!")
    end
end
```

## Key Takeaways

- ✅ Use tables and metatables for OOP
- ✅ `__index` enables method inheritance
- ✅ `:` syntax passes self automatically
- ✅ `setmetatable` creates instances
- ✅ Closures enable private members
- ✅ Inheritance via metatable chaining
- ✅ Polymorphism through method overriding

## Next Steps

You've completed the core modules! Continue to [Module 9: Metatables](../09-metatables/README.md) for advanced topics!
