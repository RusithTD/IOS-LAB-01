import Foundation

func main() {
    print("Enter student ID:")
    guard let studentId = readLine(), !studentId.isEmpty else {
        print("Invalid student ID.")
        return
    }

    var marks: [Double] = []

    while true {
        print("Enter mark (or -999 to finish):")
        guard let input = readLine(), let value = Double(input) else {
            print("Invalid input, try again.")
            continue
        }

        if value == -999 {
            break
        }

        marks.append(value)
    }

    if marks.isEmpty {
        print("No marks entered for student \(studentId).")
    } else {
        let total = marks.reduce(0, +)
        let average = total / Double(marks.count)
        print("Student ID: \(studentId)")
        print("Average marks: \(average)")
    }
}

main()
