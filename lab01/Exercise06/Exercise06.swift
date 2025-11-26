let numbers = [1, 2, 3, 4, 5]

for number in numbers {
    if number % 2 == 0 {
        print("\(number) is even")
    } else {
        print("\(number) is odd")
    }
}

let score = 75

switch score {
case 0..<50:
    print("Fail")
case 50..<65:
    print("Pass")
case 65..<80:
    print("Credit")
case 80...100:
    print("Distinction")
default:
    print("Invalid score")
}

var count = 0
while count < 3 {
    print("while loop count: \(count)")
    count += 1
}

var repeatCount = 0
repeat {
    print("repeat loop count: \(repeatCount)")
    repeatCount += 1
} while repeatCount < 3

let fruits: [String] = ["Apple", "Banana", "Orange"]
print("Array of fruits: \(fruits)")

var capitals: [String: String] = ["Sri Lanka": "Sri Jayawardenepura Kotte", "India": "New Delhi"]
print("Capital of Sri Lanka: \(capitals["Sri Lanka"] ?? "Unknown")")

var uniqueNumbers: Set<Int> = [1, 2, 3, 2, 1]
print("Unique numbers set: \(uniqueNumbers)")

var optionalName: String? = "Alex"
if let name = optionalName {
    print("Unwrapped name: \(name)")
} else {
    print("Name is nil")
}

optionalName = nil

if let name = optionalName {
    print("Unwrapped name again: \(name)")
} else {
    print("Name is nil after setting to nil")
}
