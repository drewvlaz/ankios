import AnkiKit
import SwiftUI

struct DeckListView: View {
    @Environment(AppModel.self) private var model
    @State private var showingSettings = false

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: Spacing.medium) {
                    ForEach(model.decks) { deck in
                        DeckCard(deck: deck)
                    }
                }
                .frame(maxWidth: ContentWidth.list)
                .padding(.horizontal, Spacing.large)
                .padding(.vertical, Spacing.small)
                .frame(maxWidth: .infinity)
            }
            .overlay {
                if model.decks.isEmpty {
                    ContentUnavailableView(
                        "No decks yet",
                        systemImage: "rectangle.stack",
                        description: Text("Log in from Settings to download your collection.")
                    )
                }
            }
            .safeAreaInset(edge: .bottom) {
                SyncStatusBar(
                    status: model.syncStatus,
                    mediaStatus: model.mediaStatus,
                    onCancel: model.cancelSync
                )
            }
            .screenBackground()
            .navigationTitle("Decks")
            .refreshable { await model.sync() }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Settings", systemImage: "gearshape") { showingSettings = true }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Sync Now", systemImage: "arrow.triangle.2.circlepath") {
                        Task { await model.sync() }
                    }
                    .disabled(model.credentials == nil || model.isSyncing)
                }
            }
            .navigationDestination(for: DeckNode.self) { deck in
                StudyView(deck: deck)
            }
            .sheet(isPresented: $showingSettings) { SettingsView() }
            .confirmationDialog(
                "Your collection has changed on both this device and the server in a way that can't be merged.",
                isPresented: Binding(
                    get: { model.pendingFullSync != nil },
                    set: { if !$0 { model.pendingFullSync = nil } }
                ),
                titleVisibility: .visible,
                presenting: model.pendingFullSync
            ) { serverMediaUSN in
                Button("Download from Server", role: .destructive) {
                    Task { await model.resolveFullSync(.download, serverMediaUSN: serverMediaUSN) }
                }
                Button("Upload to Server", role: .destructive) {
                    Task { await model.resolveFullSync(.upload, serverMediaUSN: serverMediaUSN) }
                }
                Button("Cancel", role: .cancel) {}
            } message: { _ in
                Text("Download replaces this device's collection. Upload replaces the server's copy, and other devices will need a full download.")
            }
            .alert(
                "Message from server",
                isPresented: Binding(
                    get: { model.serverMessage != nil },
                    set: { if !$0 { model.serverMessage = nil } }
                )
            ) {
                Button("OK") {}
            } message: {
                Text(model.serverMessage ?? "")
            }
        }
    }
}
