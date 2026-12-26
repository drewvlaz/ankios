import SwiftUI

/// A color looked up in the current theme when it is drawn.
struct ThemeColor: ShapeStyle {
    private let token: KeyPath<Palette, Color> & Sendable

    init(_ token: KeyPath<Palette, Color> & Sendable) {
        self.token = token
    }

    func resolve(in environment: EnvironmentValues) -> Color {
        environment.theme.palette(for: environment.colorScheme)[keyPath: token]
    }
}

extension ShapeStyle where Self == ThemeColor {
    static var canvas: ThemeColor { ThemeColor(\.canvas) }
    static var surface: ThemeColor { ThemeColor(\.surface) }
    static var surfaceMuted: ThemeColor { ThemeColor(\.surfaceMuted) }
    static var hairline: ThemeColor { ThemeColor(\.hairline) }
    static var textPrimary: ThemeColor { ThemeColor(\.textPrimary) }
    static var textSecondary: ThemeColor { ThemeColor(\.textSecondary) }
    static var action: ThemeColor { ThemeColor(\.action) }
    static var onAction: ThemeColor { ThemeColor(\.onAction) }
    static var statusNew: ThemeColor { ThemeColor(\.statusNew) }
    static var statusLearning: ThemeColor { ThemeColor(\.statusLearning) }
    static var statusReview: ThemeColor { ThemeColor(\.statusReview) }
    static var statusWarning: ThemeColor { ThemeColor(\.statusWarning) }
    static var destructive: ThemeColor { ThemeColor(\.destructive) }
}
