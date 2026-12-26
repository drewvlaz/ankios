import AnkiKit
import SwiftUI

struct LoginView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var username = ""
    @State private var password = ""
    @State private var endpoint = ""
    @State private var showsAdvanced = false
    @State private var isWorking = false
    @State private var error: String?
    /// When set, offers to continue without an account (first-run only).
    var onSkip: (() -> Void)?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Spacing.xLarge) {
                    header
                    fields
                    if let error {
                        Label(error, systemImage: "exclamationmark.circle")
                            .font(.footnote)
                            .foregroundStyle(.destructive)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    actions
                    Text("Your password is only used to log in. It is never saved.")
                        .font(.caption)
                        .foregroundStyle(.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: ContentWidth.form)
                .padding(Spacing.xLarge)
                .frame(maxWidth: .infinity)
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollDismissesKeyboard(.interactively)
            .screenBackground()
            .toolbar {
                if onSkip == nil {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { dismiss() }
                    }
                }
            }
            .onAppear {
                endpoint = model.customEndpoint
                showsAdvanced = !endpoint.isEmpty
            }
        }
    }

    private var canSubmit: Bool {
        !username.isEmpty && !password.isEmpty && !isWorking
    }

    private var header: some View {
        VStack(spacing: Spacing.small) {
            Image(systemName: "rectangle.stack")
                .font(.title2)
                .foregroundStyle(.textPrimary)
                .frame(width: 56, height: 56)
                .cardSurface()
                .padding(.bottom, Spacing.small)
                .accessibilityHidden(true)
            Text("Log in to AnkiWeb")
                .font(.title2.weight(.semibold))
                .foregroundStyle(.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("Your decks will be downloaded to this device.")
                .font(.subheadline)
                .foregroundStyle(.textSecondary)
                .multilineTextAlignment(.center)
        }
    }

    private var fields: some View {
        VStack(spacing: Spacing.large) {
            FormField("Email") {
                TextField("you@example.com", text: $username)
                    .textContentType(.username)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }
            FormField("Password") {
                SecureField("", text: $password)
                    .textContentType(.password)
                    .submitLabel(.go)
                    .onSubmit { Task { await submit() } }
            }
            DisclosureGroup("Advanced", isExpanded: $showsAdvanced) {
                VStack(alignment: .leading, spacing: Spacing.small) {
                    FormField("Sync server") {
                        TextField("https://example.com/", text: $endpoint)
                            .keyboardType(.URL)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                    }
                    Text("Only needed if you run your own server. Leave empty to use AnkiWeb.")
                        .font(.caption)
                        .foregroundStyle(.textSecondary)
                }
                .padding(.top, Spacing.medium)
            }
            .font(.subheadline)
            .tint(ThemeColor(\.textSecondary))
        }
    }

    private var actions: some View {
        VStack(spacing: Spacing.small) {
            Button {
                Task { await submit() }
            } label: {
                Text("Log In")
                    .opacity(isWorking ? 0 : 1)
                    .overlay {
                        if isWorking { ProgressView().tint(ThemeColor(\.onAction)) }
                    }
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.themed(.primary))
            .disabled(!canSubmit)

            if let onSkip {
                Button(action: onSkip) {
                    Text("Continue Without Syncing").frame(maxWidth: .infinity)
                }
                .buttonStyle(.themed(.ghost))
            }
        }
    }

    private func submit() async {
        guard canSubmit else { return }
        isWorking = true
        error = nil
        defer { isWorking = false }
        model.customEndpoint = endpoint
        do {
            try await model.login(username: username, password: password)
            password = ""
            dismiss()
        } catch {
            self.error = error.localizedDescription
        }
    }
}
