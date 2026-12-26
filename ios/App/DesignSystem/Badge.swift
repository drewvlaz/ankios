import SwiftUI

struct Badge: View {
    let text: String
    /// Nil for a neutral badge.
    var tint: ThemeColor?

    var body: some View {
        Text(text)
            .font(.caption.weight(.medium).monospacedDigit())
            .foregroundStyle(tint ?? .textSecondary)
            .lineLimit(1)
            .padding(.horizontal, Spacing.small)
            .padding(.vertical, 3)
            .background {
                if let tint {
                    Capsule().fill(tint.opacity(0.12))
                } else {
                    Capsule().fill(.surfaceMuted)
                }
            }
    }
}

#Preview {
    HStack {
        Badge(text: "12 new", tint: .statusNew)
        Badge(text: "3 learning", tint: .statusLearning)
        Badge(text: "40 review")
    }
    .screenBackground()
}
