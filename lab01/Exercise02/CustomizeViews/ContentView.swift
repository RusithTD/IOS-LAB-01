import SwiftUI

struct BadgeView: View {
    var title: String
    var color: Color

    var body: some View {
        Text(title)
            .padding()
            .background(color)
            .foregroundColor(.white)
            .cornerRadius(8)
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            BadgeView(title: "Beginner", color: .green)
            BadgeView(title: "Intermediate", color: .orange)
            BadgeView(title: "Expert", color: .red)
        }
        .padding()
    }
}
