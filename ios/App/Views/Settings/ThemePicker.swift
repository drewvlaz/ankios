import SwiftUI

struct ThemePicker: View {
    @AppStorage(ThemeSettings.themeKey) private var themeID = Theme.standard.id
    @Environment(\.theme) private var currentTheme

    var body: some View {
        List(Theme.all) { theme in
            let isSelected = theme.id == currentTheme.id
            Button {
                themeID = theme.id
            } label: {
                HStack(spacing: Spacing.medium) {
                    ThemeSwatch(theme: theme)
                    Text(theme.name).foregroundStyle(.textPrimary)
                    Spacer()
                    if isSelected {
                        Image(systemName: "checkmark").fontWeight(.semibold)
                    }
                }
            }
            .accessibilityAddTraits(isSelected ? .isSelected : [])
            .listRowBackground(Rectangle().fill(.surface))
        }
        .scrollContentBackground(.hidden)
        .background(.canvas)
        .navigationTitle("Theme")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct ThemeSwatch: View {
    let theme: Theme

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: CornerRadius.control, style: .continuous)
        HStack(spacing: Spacing.xSmall) {
            dot(.statusNew)
            dot(.statusLearning)
            dot(.statusReview)
        }
        .padding(Spacing.small)
        .background(.surface, in: shape)
        .overlay { shape.strokeBorder(.hairline) }
        .environment(\.theme, theme)
        .accessibilityHidden(true)
    }

    private func dot(_ color: ThemeColor) -> some View {
        Circle().fill(color).frame(width: 12, height: 12)
    }
}

#Preview {
    NavigationStack { ThemePicker() }
}
