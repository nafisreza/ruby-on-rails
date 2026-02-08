# JavaScript to Ruby Quick Reference

## Variables

```javascript
// JavaScript
const name = "John";
let age = 25;
var oldWay = "avoid";
```

```ruby
# Ruby - No keywords needed!
name = "John"
age = 25
```

## String Interpolation

```javascript
// JavaScript
const greeting = `Hello, ${name}! You are ${age} years old.`;
```

```ruby
# Ruby - Use #{}
greeting = "Hello, #{name}! You are #{age} years old."
```

## Functions/Methods

```javascript
// JavaScript
function greet(name) {
  return `Hello, ${name}!`;
}

const add = (a, b) => a + b;
```

```ruby
# Ruby
def greet(name)
  "Hello, #{name}!"  # Implicit return
end

# No arrow functions, but single-line blocks:
add = ->(a, b) { a + b }  # Lambda (rarely used for simple cases)
```

## Arrays

```javascript
// JavaScript
const arr = [1, 2, 3, 4, 5];
arr.push(6);
arr.length;
arr.forEach((num) => console.log(num));
arr.map((num) => num * 2);
arr.filter((num) => num > 3);
```

```ruby
# Ruby
arr = [1, 2, 3, 4, 5]
arr.push(6)  # or arr << 6
arr.length   # or arr.size
arr.each { |num| puts num }
arr.map { |num| num * 2 }
arr.filter { |num| num > 3 }  # or arr.select
```

## Objects/Hashes

```javascript
// JavaScript
const person = {
  name: "John",
  age: 25,
  city: "NYC",
};

console.log(person.name);
console.log(person["age"]);
```

```ruby
# Ruby - Called "Hash"
person = {
  name: "John",
  age: 25,
  city: "NYC"
}

# Modern syntax with symbols (preferred):
person = {
  name: "John",
  age: 25,
  city: "NYC"
}

puts person[:name]
puts person[:age]
```

## Conditionals

```javascript
// JavaScript
if (age >= 18) {
  console.log("Adult");
} else if (age >= 13) {
  console.log("Teen");
} else {
  console.log("Child");
}
```

```ruby
# Ruby - No parentheses or braces needed
if age >= 18
  puts "Adult"
elsif age >= 13  # Not 'else if'!
  puts "Teen"
else
  puts "Child"
end

# One-liner (Ruby specialty)
puts "Adult" if age >= 18
```

## Loops

```javascript
// JavaScript
for (let i = 0; i < 5; i++) {
  console.log(i);
}

[1, 2, 3].forEach((num) => console.log(num));
```

```ruby
# Ruby
5.times { |i| puts i }

[1, 2, 3].each { |num| puts num }

# Classic for loop (rarely used)
for i in 0..4
  puts i
end
```

## Classes

```javascript
// JavaScript
class Person {
  constructor(name, age) {
    this.name = name;
    this.age = age;
  }

  greet() {
    return `Hello, I'm ${this.name}`;
  }
}

const john = new Person("John", 25);
```

```ruby
# Ruby
class Person
  def initialize(name, age)
    @name = name
    @age = age
  end

  def greet
    "Hello, I'm #{@name}"
  end
end

john = Person.new("John", 25)
```

## Null/Undefined

```javascript
// JavaScript
let x = null;
let y = undefined;

if (x === null) {
}
```

```ruby
# Ruby - Only 'nil' (no undefined)
x = nil

if x.nil?
  # Do something
end
```

## Truthy/Falsy

```javascript
// JavaScript - Falsy values:
// false, 0, "", null, undefined, NaN
```

```ruby
# Ruby - Only false and nil are falsy
# Everything else is truthy (including 0 and "")
```

## String Methods

```javascript
// JavaScript
str.toUpperCase();
str.toLowerCase();
str.trim();
str.split(",");
str.includes("hello");
str.startsWith("Hi");
```

```ruby
# Ruby
str.upcase
str.downcase
str.strip
str.split(",")
str.include?("hello")
str.start_with?("Hi")
```

## Array Methods

```javascript
// JavaScript
arr.length;
arr.push(item);
arr.pop();
arr.shift();
arr.unshift(item);
arr.slice(1, 3);
arr.includes(item);
```

```ruby
# Ruby
arr.length  # or arr.size
arr.push(item)  # or arr << item
arr.pop
arr.shift
arr.unshift(item)
arr[1..2]  # or arr.slice(1, 2)
arr.include?(item)
```

## Important Differences

### 1. No `++` or `--`

```javascript
// JavaScript
i++;
i--;
```

```ruby
# Ruby
i += 1
i -= 1
```

### 2. Everything is an Object

```javascript
// JavaScript
5.toString()  // Error! Need (5).toString()
```

```ruby
# Ruby
5.to_s  # "5" - works perfectly!
5.even?  # true/false
```

### 3. Method Names Can Have ? and !

```ruby
# ? means returns boolean
arr.empty?
str.nil?

# ! means destructive (modifies original)
str.upcase!  # Modifies str in place
```

### 4. Symbols (No JS Equivalent)

```ruby
# Symbols are immutable identifiers
:name
:status
:active

# Commonly used as hash keys
user = { name: "John", age: 25 }
```

### 5. Ranges

```ruby
# Ruby has built-in ranges
(1..10)     # 1 to 10 inclusive
(1...10)    # 1 to 9 (excludes 10)
('a'..'z')  # All lowercase letters
```

### 6. Multiple Return Values

```ruby
# Ruby can return multiple values
def get_name
  ["John", "Doe"]
end

first, last = get_name
puts first  # "John"
puts last   # "Doe"
```

## Conventions

| JavaScript              | Ruby                    |
| ----------------------- | ----------------------- |
| camelCase               | snake_case              |
| PascalCase (classes)    | PascalCase (classes)    |
| SCREAMING_SNAKE (const) | SCREAMING_SNAKE (const) |
| fileName.js             | file_name.rb            |

## Next Steps

- Complete Lesson 1 exercises
- Move to Lesson 2: Arrays and Hashes (deeper dive)
- Build small Ruby programs before jumping to Rails
