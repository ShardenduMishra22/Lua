-- Exercise 1: FizzBuzz
-- Print numbers 1-100, but:
-- - Print "Fizz" for multiples of 3
-- - Print "Buzz" for multiples of 5
-- - Print "FizzBuzz" for multiples of both

print("=== FizzBuzz ===\n")

for i = 1, 100 do
    if i % 15 == 0 then
        print(i, "FizzBuzz")
    elseif i % 3 == 0 then
        print(i, "Fizz")
    elseif i % 5 == 0 then
        print(i, "Buzz")
    else
        print(i)
    end
end
