import SwiftUI

struct ThemedButtonStyle: ButtonStyle {
    enum Variant {
        case primary, outline, ghost
    }

    let variant: Variant

    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        let shape = RoundedRectangle(cornerRadius: CornerRadius.control, style: .continuous)
        configuration.label
            .font(.subheadline.weight(.medium))
            .foregroundStyle(foreground)
            .padding(.horizontal, Spacing.medium)
            .frame(minHeight: 48)
            .background(background, in: shape)
            .overlay {
                if variant == .outline {
                    shape.strokeBorder(.hairline)
                }
            }
            .contentShape(shape)
            .opacity(isEnabled ? (configuration.isPressed ? 0.7 : 1) : 0.4)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }

    private var foreground: AnyShapeStyle {
        switch variant {
        case .primary: AnyShapeStyle(.onAction)
        case .outline: AnyShapeStyle(.textPrimary)
        case .ghost: AnyShapeStyle(.textSecondary)
        }
    }

    private var background: AnyShapeStyle {
        switch variant {
        case .primary: AnyShapeStyle(.action)
        case .outline: AnyShapeStyle(.surface)
        case .ghost: AnyShapeStyle(.clear)
        }
    }
}

extension ButtonStyle where Self == ThemedButtonStyle {
    static func themed(_ variant: ThemedButtonStyle.Variant) -> Self {
        ThemedButtonStyle(variant: variant)
    }
}

#Preview {
    VStack(spacing: Spacing.medium) {
        Button("Primary") {}.buttonStyle(.themed(.primary))
        Button("Outline") {}.buttonStyle(.themed(.outline))
        Button("Ghost") {}.buttonStyle(.themed(.ghost))
        Button("Disabled") {}.buttonStyle(.themed(.primary)).disabled(true)
    }
    .screenBackground()
}
