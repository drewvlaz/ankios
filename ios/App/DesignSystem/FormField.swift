import SwiftUI

struct FormField<Input: View>: View {
    let label: String
    @ViewBuilder let input: Input

    @FocusState private var isFocused: Bool

    init(_ label: String, @ViewBuilder input: () -> Input) {
        self.label = label
        self.input = input()
    }

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: CornerRadius.control, style: .continuous)
        VStack(alignment: .leading, spacing: Spacing.small) {
            Text(label)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.textPrimary)
                .accessibilityHidden(true)
            input
                .focused($isFocused)
                .accessibilityLabel(label)
                .padding(.horizontal, Spacing.medium)
                .frame(minHeight: 48)
                .background(.surface, in: shape)
                .overlay {
                    shape.strokeBorder(isFocused ? Color.textSecondary : .hairline, lineWidth: isFocused ? 2 : 1)
                }
                .contentShape(shape)
                .onTapGesture { isFocused = true }
        }
    }
}

#Preview {
    @Previewable @State var text = ""
    FormField("Email") {
        TextField("you@example.com", text: $text)
    }
    .padding()
    .screenBackground()
}
