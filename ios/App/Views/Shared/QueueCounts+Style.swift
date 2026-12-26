import AnkiKit
import SwiftUI

extension QueueCounts.Queue {
    var label: String {
        switch self {
        case .new: "new"
        case .learning: "learning"
        case .review: "review"
        }
    }

    var color: ThemeColor {
        switch self {
        case .new: .statusNew
        case .learning: .statusLearning
        case .review: .statusReview
        }
    }
}
