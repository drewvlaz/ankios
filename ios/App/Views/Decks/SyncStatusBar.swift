import SwiftUI

struct SyncStatusBar: View {
    let status: AppModel.SyncStatus
    let mediaStatus: String?
    let onCancel: () -> Void

    var body: some View {
        content
            .animation(.snappy, value: status)
            .animation(.snappy, value: mediaStatus)
    }

    @ViewBuilder
    private var content: some View {
        switch status {
        case let .syncing(detail):
            bar {
                ProgressView().controlSize(.small)
                message("Syncing…", detail: detail)
                Button("Cancel", action: onCancel)
                    .font(.footnote.weight(.medium))
            }
        case let .failed(error):
            bar {
                Image(systemName: "exclamationmark.icloud").foregroundStyle(.destructive)
                message("Sync failed", detail: error)
            }
        case .idle:
            if let mediaStatus {
                bar {
                    Image(systemName: "photo.on.rectangle").foregroundStyle(.textSecondary)
                    message(mediaStatus, detail: nil)
                }
            }
        }
    }

    private func bar(@ViewBuilder content: () -> some View) -> some View {
        HStack(spacing: Spacing.medium, content: content)
            .padding(.horizontal, Spacing.large)
            .padding(.vertical, Spacing.medium)
            .cardSurface()
            .frame(maxWidth: ContentWidth.list)
            .padding(.horizontal, Spacing.large)
            .padding(.bottom, Spacing.small)
            .transition(.move(edge: .bottom).combined(with: .opacity))
    }

    private func message(_ title: String, detail: String?) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.footnote.weight(.medium))
                .foregroundStyle(.textPrimary)
            if let detail, !detail.isEmpty {
                Text(detail)
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.textSecondary)
                    .lineLimit(3)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    VStack {
        SyncStatusBar(status: .syncing(detail: "3.1 MB of 12 MB"), mediaStatus: nil, onCancel: {})
        SyncStatusBar(status: .failed("Please log in again."), mediaStatus: nil, onCancel: {})
        SyncStatusBar(status: .idle, mediaStatus: "Media: 120", onCancel: {})
    }
    .screenBackground()
}
