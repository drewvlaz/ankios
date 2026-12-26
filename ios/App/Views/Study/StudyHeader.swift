import AnkiKit
import SwiftUI

struct StudyHeader: View {
    let counts: QueueCounts
    let currentQueue: QueueCounts.Queue?
    let progress: Double

    var body: some View {
        VStack(spacing: Spacing.medium) {
            ProgressView(value: progress)
                .animation(.snappy, value: progress)
                .accessibilityLabel("Today's progress")
            HStack(spacing: Spacing.small) {
                ForEach(QueueCounts.Queue.allCases, id: \.self) { queue in
                    Badge(
                        text: "\(counts[queue]) \(queue.label)",
                        tint: queue == currentQueue ? queue.color : nil
                    )
                    .accessibilityAddTraits(queue == currentQueue ? .isSelected : [])
                }
            }
        }
    }
}

#Preview {
    StudyHeader(counts: QueueCounts(new: 7, learning: 1, review: 6), currentQueue: .new, progress: 0.4)
        .padding()
        .screenBackground()
}
