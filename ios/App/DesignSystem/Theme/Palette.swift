import SwiftUI

/// The colors a theme must supply for one appearance.
struct Palette {
    let canvas: Color
    let surface: Color
    let surfaceMuted: Color
    let hairline: Color
    let textPrimary: Color
    let textSecondary: Color
    let accent: Color
    let action: Color
    let onAction: Color
    let statusNew: Color
    let statusLearning: Color
    let statusReview: Color
    let statusWarning: Color

    var destructive: Color { statusLearning }
}
