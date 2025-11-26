import Foundation

struct Student {
    let id: String
    let gpas: [Double]
}

func weightedGPA(for gpas: [Double]) -> Double {
    guard gpas.count == 4 else { return 0.0 }
    let year1 = gpas[0]
    let year2 = gpas[1]
    let year3 = gpas[2]
    let year4 = gpas[3]
    return year1 * 0.0 + year2 * 0.2 + year3 * 0.3 + year4 * 0.5
}

func classification(for wgpa: Double) -> String {
    switch wgpa {
    case 3.7...4.0:
        return "First Class"
    case 3.3..<3.7:
        return "Second Class (Upper)"
    case 3.0..<3.3:
        return "Second Class (Lower)"
    case 2.0..<3.0:
        return "General Pass"
    default:
        return "Fail"
    }
}

let students = [
    Student(id: "S001", gpas: [2.8, 3.0, 3.5, 3.8]),
    Student(id: "S002", gpas: [3.1, 3.2, 3.0, 3.4]),
    Student(id: "S003", gpas: [1.8, 2.0, 2.1, 2.2])
]

for student in students {
    let wgpa = weightedGPA(for: student.gpas)
    let cls = classification(for: wgpa)
    let formattedWGPA = String(format: "%.2f", wgpa)
    print("Student \(student.id): WGPA = \(formattedWGPA), Class = \(cls)")
}
