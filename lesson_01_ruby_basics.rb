# ============================================
# LESSON 1: Ruby Basics for JS Developers
# ============================================

# Ruby uses .rb file extension (like .js)
# Run this file: ruby lesson_01_ruby_basics.rb

puts "=== 1. PRINTING OUTPUT ==="
# JavaScript: console.log("Hello")
# Ruby: puts or print or p

puts "Hello, Ruby!"      # Adds newline (like console.log)
print "No newline"       # No newline
p "Debug output"         # Shows quotes, great for debugging

puts "\n=== 2. VARIABLES ==="
# NO var, let, or const - Ruby figures it out!
# Snake_case is the convention (not camelCase)

name = "Nafis"              # String (no const/let needed)
age = 25                    # Integer
price = 19.99               # Float
is_learning = true          # Boolean (true/false, not True/False)

puts "Name: #{name}"        # String interpolation (like JS template literals)
puts "Age: #{age}"
puts "Price: $#{price}"
puts "Learning Ruby: #{is_learning}"

# JavaScript: `Name: ${name}, Age: ${age}`
# Ruby:       "Name: #{name}, Age: #{age}"

puts "\n=== 3. STRINGS ==="
single = 'Single quotes'     # No interpolation
double = "Double quotes"     # Allows interpolation
multi = <<~TEXT
  This is a multiline
  string in Ruby
TEXT

puts single
puts double
puts multi

# String methods (Ruby has TONS of them!)
message = "hello world"
puts message.upcase          # "HELLO WORLD"
puts message.capitalize      # "Hello world"
puts message.reverse         # "dlrow olleh"
puts message.length          # 11

puts "\n=== 4. NUMBERS ==="
# Ruby distinguishes Integer and Float

x = 10                       # Integer
y = 3
puts x / y                   # 3 (integer division)
puts x / y.to_f              # 3.333... (convert to float)
puts x.to_f / y              # 3.333...

# Math operations (same as JS)
puts 10 + 5                  # 15
puts 10 - 5                  # 5
puts 10 * 5                  # 50
puts 10 / 5                  # 2
puts 10 % 3                  # 1 (modulo)
puts 2 ** 3                  # 8 (exponent - Ruby specific!)

puts "\n=== 5. METHODS (Functions) ==="
# JavaScript: function greet(name) { return `Hello, ${name}!`; }
# Ruby: No 'function' keyword, 'def' instead
# Ruby: No 'return' needed (last line is auto-returned)
# Ruby: No curly braces needed for single-line

def greet(name)
  "Hello, #{name}!"          # Implicit return (no 'return' needed!)
end

puts greet("Nafis")

# Explicit return (optional, but sometimes clearer)
def add(a, b)
  return a + b
end

puts add(5, 3)

# Ruby allows ? and ! in method names!
def adult?(age)
  age >= 18                  # Returns true/false
end

puts adult?(25)              # true
puts adult?(15)              # false

# Methods ending in ! are "dangerous" (modify in place)
def shout!(text)
  text.upcase!               # Modifies the original string
end

message = "hello"
shout!(message)
puts message                 # "HELLO"

puts "\n=== 6. CONDITIONALS ==="
# JavaScript: if (condition) { }
# Ruby: if condition (no parentheses needed, no curly braces)

temperature = 25

if temperature > 30
  puts "It's hot!"
elsif temperature > 20       # Not 'else if', it's 'elsif'!
  puts "Nice weather"
else
  puts "It's cold"
end

# One-liner if (Ruby specialty!)
puts "Wear sunscreen" if temperature > 30

# Ternary operator (same as JS)
status = temperature > 20 ? "Warm" : "Cold"
puts status

# Unless (opposite of if - Ruby specific!)
puts "Not freezing" unless temperature < 0

puts "\n=== 7. LOOPS ==="
# JavaScript: for, while, forEach
# Ruby: for (rare), while, each, times, loop

# Times loop (Ruby specialty!)
3.times do
  puts "Hello!"
end

# Same as above, but shorter syntax
3.times { puts "Hi!" }

# While loop (same as JS)
counter = 0
while counter < 3
  puts "Counter: #{counter}"
  counter += 1               # No ++ operator in Ruby!
end

# Loop with break
loop do
  puts "Infinite loop? Not anymore!"
  break
end

# For loop (rarely used in Ruby)
for i in 1..3                # 1..3 is a Range
  puts "Number: #{i}"
end

puts "\n=== 8. SYMBOLS ==="
# This is NEW! JavaScript doesn't have this.
# Symbols are immutable, reusable identifiers
# Used for keys, constants, method names

# String vs Symbol
string1 = "name"
string2 = "name"
puts string1.object_id       # Different memory location
puts string2.object_id       # Different memory location

symbol1 = :name              # Notice the colon!
symbol2 = :name
puts symbol1.object_id       # Same memory location
puts symbol2.object_id       # Same memory location

# Symbols are faster and use less memory
# Common use: hash keys (we'll see this in Lesson 2)

puts "\n=== 9. NIL (null in JS) ==="
# JavaScript: null, undefined
# Ruby: nil (there's no 'undefined')

nothing = nil
puts nothing.inspect         # "nil"
puts nothing.nil?            # true (yes, methods can end in ?)

# Checking for nil
if nothing.nil?
  puts "It's nil!"
end

puts "\n=== 10. EVERYTHING IS AN OBJECT ==="
# In Ruby, EVERYTHING is an object (even numbers!)
# JavaScript has primitives, Ruby doesn't

puts 5.class                 # Integer
puts 5.methods.length        # 187 methods on a number!
puts "hello".class           # String
puts true.class              # TrueClass
puts nil.class               # NilClass

# You can call methods on numbers directly!
puts 5.even?                 # false
puts 4.even?                 # true
puts -5.abs                  # 5
puts 3.14.round              # 3

# puts "\n=== YOUR TURN: EXERCISES ==="
# puts "Now it's time to practice!"
# puts "Uncomment the exercises below and solve them:"

# Exercise 1: Create a method that takes two numbers and returns their average
def average(a, b)
  # Your code here
  (a+b) / 2.0
end
puts average(10, 20)  # Should print 15

# Exercise 2: Create a method that checks if a string is a palindrome
def palindrome?(word)
  if word == word.reverse
    true
  else
    false
  end
end
puts palindrome?("racecar")  # Should print true
puts palindrome?("hello")    # Should print false

# Exercise 3: Create a method that converts Fahrenheit to Celsius
# Formula: (F - 32) * 5/9
def fahrenheit_to_celsius(f)
  c = (f - 32) * 5.0 / 9.0
end
puts fahrenheit_to_celsius(32)   # Should print 0
puts fahrenheit_to_celsius(212)  # Should print 100

# Exercise 4: FizzBuzz! Print numbers 1-30, but:
# - Print "Fizz" if divisible by 3
# - Print "Buzz" if divisible by 5
# - Print "FizzBuzz" if divisible by both
# Hint: Use a loop and % (modulo) operator

(1..30).each do |i|
  if i % 3 == 0 && i % 5 == 0
    puts "Fizzbuzz"
  elsif i % 3 == 0
    puts "Fizz"
  elsif i % 5 == 0
    puts "Buzz"
  else
    puts i
  end
end

puts "\n=== END OF LESSON 1 ==="
puts "Run this file: ruby lesson_01_ruby_basics.rb"
puts "Next: Lesson 2 - Collections (Arrays and Hashes)"
