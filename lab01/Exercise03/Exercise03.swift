var firstName: String? = "Alex"
var lastName: String? = "Johnson"

print("Forced unwrapped full name: \(firstName!) \(lastName!)")

var firstNameDetail: String? = firstName
var lastNameDetail: String? = lastName

if let unwrappedFirstName = firstNameDetail, let unwrappedLastName = lastNameDetail {
    print("Safely unwrapped full name: \(unwrappedFirstName) \(unwrappedLastName)")
} else {
    print("One of the name details is nil")
}

firstNameDetail = nil

if let unwrappedFirstName = firstNameDetail {
    print("First name after setting to nil: \(unwrappedFirstName)")
} else {
    print("First name is nil")
}

if let unwrappedLastName = lastNameDetail {
    print("Last name is still valid: \(unwrappedLastName)")
} else {
    print("Last name is nil")
}
