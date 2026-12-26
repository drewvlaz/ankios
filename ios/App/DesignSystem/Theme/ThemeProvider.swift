import SwiftUI

enum ThemeSettings {
    static let themeKey = "theme"
    static let appearanceKey = "appearance"
}

private struct ThemeProvider: ViewModifier {
    @AppStorage(ThemeSettings.themeKey) private var themeID = Theme.standard.id
    @AppStorage(ThemeSettings.appearanceKey) private var appearance = Appearance.system
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        let theme = Theme.named(themeID)
        content
            .environment(\.theme, theme)
            .tint(theme.palette(for: colorScheme).accent)
            .onChange(of: appearance, initial: true) { _, appearance in
                apply(appearance)
            }
    }

    // `preferredColorScheme(nil)` doesn't reset a sheet that is already open.
    private func apply(_ appearance: Appearance) {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap(\.windows)
            .forEach { $0.overrideUserInterfaceStyle = appearance.interfaceStyle }
    }
}

extension View {
    /// Applies the theme and appearance chosen in Settings.
    func themedFromSettings() -> some View {
        modifier(ThemeProvider())
    }
}
