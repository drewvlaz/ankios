import AnkiKit
import SwiftUI

struct DeckCard: View {
    let deck: DeckNode

    var body: some View {
        DeckTreeRow(deck: deck, depth: 0)
            .cardSurface()
    }
}

private struct DeckTreeRow: View {
    let deck: DeckNode
    let depth: Int

    @State private var isExpanded = false

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 0) {
                NavigationLink(value: deck) {
                    DeckSummary(deck: deck, isSubdeck: depth > 0)
                        .padding(.leading, Spacing.large * CGFloat(depth + 1))
                        .padding(.trailing, Spacing.large)
                        .padding(.vertical, depth > 0 ? Spacing.medium : Spacing.large)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)

                if !deck.children.isEmpty {
                    expandButton
                }
            }

            if isExpanded {
                ForEach(deck.children) { child in
                    Rectangle().fill(.hairline).frame(height: 1)
                    DeckTreeRow(deck: child, depth: depth + 1)
                }
            }
        }
    }

    private var expandButton: some View {
        Button {
            withAnimation(.snappy) { isExpanded.toggle() }
        } label: {
            Image(systemName: "chevron.down")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.textSecondary)
                .rotationEffect(.degrees(isExpanded ? 180 : 0))
                .frame(width: 52)
                .frame(minHeight: 44, maxHeight: .infinity)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isExpanded ? "Hide subdecks of \(deck.name)" : "Show subdecks of \(deck.name)")
    }
}

private struct DeckSummary: View {
    let deck: DeckNode
    let isSubdeck: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            HStack(spacing: Spacing.small) {
                Text(deck.name)
                    .font(isSubdeck ? .subheadline.weight(.medium) : .headline)
                    .foregroundStyle(.textPrimary)
                    .multilineTextAlignment(.leading)
                if deck.isFiltered {
                    Badge(text: "Filtered")
                }
            }

            if deck.hasDueCards {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: Spacing.small) { badges }
                    VStack(alignment: .leading, spacing: Spacing.xSmall) { badges }
                }
            } else {
                Text("No cards due")
                    .font(.caption)
                    .foregroundStyle(.textSecondary)
            }
        }
    }

    private var badges: some View {
        ForEach(QueueCounts.Queue.allCases.filter { deck.counts[$0] > 0 }, id: \.self) { queue in
            Badge(text: "\(deck.counts[queue]) \(queue.label)", tint: queue.color)
        }
    }
}
