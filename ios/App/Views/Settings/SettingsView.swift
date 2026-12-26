import AnkiKit
import SwiftUI

struct SettingsView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @Environment(\.theme) private var theme
    @AppStorage(ThemeSettings.appearanceKey) private var appearance = Appearance.system
    @AppStorage(CardTextSize.settingsKey) private var cardTextSize = CardTextSize.defaultPercent
    @State private var showingLogin = false
    @State private var checkResult: String?
    @State private var isChecking = false

    var body: some View {
        NavigationStack {
            Form {
                Group {
                    Section("Appearance") {
                        Picker("Mode", selection: $appearance) {
                            ForEach(Appearance.allCases) { Text($0.label).tag($0) }
                        }
                        .pickerStyle(.segmented)
                        NavigationLink {
                            ThemePicker()
                        } label: {
                            LabeledContent("Theme", value: theme.name)
                        }
                        Stepper(
                            value: $cardTextSize,
                            in: CardTextSize.percentRange,
                            step: CardTextSize.step
                        ) {
                            LabeledContent("Card text size", value: "\(cardTextSize)%")
                        }
                        Text("Sample card text")
                            .font(.custom("Arial", fixedSize: 20 * CGFloat(cardTextSize) / 100))
                            .foregroundStyle(.textPrimary)
                            .frame(maxWidth: .infinity)
                            .accessibilityHidden(true)
                    }

                    Section("Sync") {
                        if let creds = model.credentials {
                            LabeledContent("Account", value: creds.username)
                            LabeledContent("Server", value: creds.endpoint ?? "AnkiWeb")
                            if let last = model.lastSync {
                                LabeledContent("Last sync") {
                                    Text(last, style: .relative) + Text(" ago")
                                }
                            }
                            Button("Sync Now") { Task { await model.sync() } }
                                .disabled(model.isSyncing)
                            Button("Log Out", role: .destructive) { model.logout() }
                        } else {
                            Button("Log In…") { showingLogin = true }
                        }
                    }

                    Section {
                        Button {
                            Task { await checkDatabase() }
                        } label: {
                            HStack {
                                Text("Check Database")
                                if isChecking { Spacer(); ProgressView() }
                            }
                        }
                        .disabled(isChecking || model.isSyncing)
                        if let checkResult {
                            Text(checkResult).font(.footnote).foregroundStyle(.textSecondary)
                        }
                    } header: {
                        Text("Maintenance")
                    }

                    Section("About") {
                        LabeledContent("Anki backend", value: AnkiBackend.buildHash)
                        LabeledContent("Collection") {
                            Text(model.paths.folder.path).font(.caption2).textSelection(.enabled)
                        }
                    }
                }
                .listRowBackground(Rectangle().fill(.surface))
            }
            .scrollContentBackground(.hidden)
            .background(.canvas)
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .sheet(isPresented: $showingLogin) { LoginView() }
        }
    }

    private func checkDatabase() async {
        guard let backend = model.backend else { return }
        isChecking = true
        defer { isChecking = false }
        do {
            let problems = try await backend.checkDatabase().problems
            checkResult = problems.isEmpty ? "No problems found." : problems.joined(separator: "\n")
            await model.refreshDecks()
        } catch {
            checkResult = error.localizedDescription
        }
    }
}
