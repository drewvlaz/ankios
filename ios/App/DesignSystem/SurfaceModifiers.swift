import SwiftUI

private struct CardModifier: ViewModifier {
    private let shape = RoundedRectangle(cornerRadius: CornerRadius.card, style: .continuous)

    func body(content: Content) -> some View {
        content
            .background(.surface)
            .clipShape(shape)
            .overlay { shape.strokeBorder(.hairline).allowsHitTesting(false) }
    }
}

extension View {
    func cardSurface() -> some View {
        modifier(CardModifier())
    }

    func screenBackground() -> some View {
        frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.canvas, ignoresSafeAreaEdges: .all)
    }
}
