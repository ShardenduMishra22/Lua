function factorial(n)
	if n <= 1 then
		return 1
	else
		return n * factorial(n - 1)
	end
end

local num = 7
print("Factorial of " .. num .. " is: " .. factorial(num))

local fruits = {"apple", "banana", "cherry", "date"}
print("\nFruits in the basket:")
for i, fruit in ipairs(fruits) do
	print(i .. ". " .. fruit)
end

Person = {}
Person.__index = Person

function Person:new(name, age)
	local instance = setmetatable({}, Person)
	instance.name = name
	instance.age = age
	return instance
end

function Person:introduce()
	print("\nHello! My name is " .. self.name .. " and I am " .. self.age .. " years old.")
end

function Person:haveBirthday()
	self.age = self.age + 1
	print(self.name .. " is now " .. self.age .. " years old!")
end

local john = Person:new("John Doe", 25)
john:introduce()
john:haveBirthday()

print("\nCalling Go function from Lua:")
greet("Lua")

return {
	message = "Lua execution completed successfully!",
	factorial_result = factorial(num),
	person_name = john.name,
	person_age = john.age
}
