import SwiftUI

struct Theme: Identifiable {
    /// Saved in user settings, so it must not change once released.
    let id: String
    let name: String
    let light: Palette
    let dark: Palette

    func palette(for colorScheme: ColorScheme) -> Palette {
        colorScheme == .dark ? dark : light
    }

    static func named(_ id: String) -> Theme {
        all.first { $0.id == id } ?? .standard
    }
}

private struct ThemeKey: EnvironmentKey {
    static let defaultValue = Theme.standard
}

extension EnvironmentValues {
    var theme: Theme {
        get { self[ThemeKey.self] }
        set { self[ThemeKey.self] = newValue }
    }
}
