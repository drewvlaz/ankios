import AnkiKit
import SwiftUI

struct RatingButtons: View {
    /// Indexed by `Rating.rawValue`.
    let intervalLabels: [String]
    let onRate: (Rating) -> Void

    var body: some View {
        HStack(spacing: Spacing.small) {
            ForEach(Rating.allCases, id: \.self) { rating in
                Button {
                    onRate(rating)
                } label: {
                    VStack(spacing: 2) {
                        Text(rating.title)
                            .fontWeight(.semibold)
                            .foregroundStyle(rating.color)
                        Text(interval(for: rating))
                            .font(.caption)
                            .foregroundStyle(.textSecondary)
                    }
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .padding(.vertical, Spacing.small)
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.themed(.outline))
            }
        }
    }

    private func interval(for rating: Rating) -> String {
        intervalLabels.indices.contains(rating.rawValue) ? intervalLabels[rating.rawValue] : ""
    }
}

private extension Rating {
    var title: String {
        switch self {
        case .again: "Again"
        case .hard: "Hard"
        case .good: "Good"
        case .easy: "Easy"
        }
    }

    var color: ThemeColor {
        switch self {
        case .again: .destructive
        case .hard: .statusWarning
        case .good: .statusReview
        case .easy: .statusNew
        }
    }
}

#Preview {
    RatingButtons(intervalLabels: ["<1m", "<6m", "<10m", "3d"], onRate: { _ in })
        .padding()
        .screenBackground()
}
