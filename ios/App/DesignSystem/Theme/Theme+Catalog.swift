import SwiftUI

extension Theme {
    static let all: [Theme] = [
        .standard,
        .catppuccin,
        .dracula,
        .gruvbox,
        .nord,
        .rosePine,
        .solarized,
    ]

    static let standard = Theme(
        id: "default",
        name: "Default",
        light: Palette(
            canvas: Color(hex: 0xFAFAFA),
            surface: Color(hex: 0xFFFFFF),
            surfaceMuted: Color(hex: 0xF4F4F5),
            hairline: Color(hex: 0xE4E4E7),
            textPrimary: Color(hex: 0x09090B),
            textSecondary: Color(hex: 0x6F6F77),
            accent: Color(hex: 0x18181B),
            action: Color(hex: 0x18181B),
            onAction: Color(hex: 0xFAFAFA),
            statusNew: Color(hex: 0x2060EB),
            statusLearning: Color(hex: 0xCD2121),
            statusReview: Color(hex: 0x14793A),
            statusWarning: Color(hex: 0xAD5009)
        ),
        dark: Palette(
            canvas: Color(hex: 0x09090B),
            surface: Color(hex: 0x18181B),
            surfaceMuted: Color(hex: 0x27272A),
            hairline: Color(hex: 0x303036),
            textPrimary: Color(hex: 0xFAFAFA),
            textSecondary: Color(hex: 0xA1A1AA),
            accent: Color(hex: 0xFAFAFA),
            action: Color(hex: 0x3F3F46),
            onAction: Color(hex: 0xFAFAFA),
            statusNew: Color(hex: 0x60A5FA),
            statusLearning: Color(hex: 0xF87171),
            statusReview: Color(hex: 0x4ADE80),
            statusWarning: Color(hex: 0xFBBF24)
        )
    )

    static let catppuccin = Theme(
        id: "catppuccin",
        name: "Catppuccin",
        light: Palette(
            canvas: Color(hex: 0xE6E9EF),
            surface: Color(hex: 0xEFF1F5),
            surfaceMuted: Color(hex: 0xDCE0E8),
            hairline: Color(hex: 0xCCD0DA),
            textPrimary: Color(hex: 0x4C4F69),
            textSecondary: Color(hex: 0x5C5F77),
            accent: Color(hex: 0x8839EF),
            action: Color(hex: 0x8839EF),
            onAction: Color(hex: 0xEFF1F5),
            statusNew: Color(hex: 0x0A54E8),
            statusLearning: Color(hex: 0xBF0E34),
            statusReview: Color(hex: 0x2D701E),
            statusWarning: Color(hex: 0x895712)
        ),
        dark: Palette(
            canvas: Color(hex: 0x11111B),
            surface: Color(hex: 0x1E1E2E),
            surfaceMuted: Color(hex: 0x313244),
            hairline: Color(hex: 0x45475A),
            textPrimary: Color(hex: 0xCDD6F4),
            textSecondary: Color(hex: 0xA6ADC8),
            accent: Color(hex: 0xCBA6F7),
            action: Color(hex: 0x45475A),
            onAction: Color(hex: 0xCDD6F4),
            statusNew: Color(hex: 0x89B4FA),
            statusLearning: Color(hex: 0xF38BA8),
            statusReview: Color(hex: 0xA6E3A1),
            statusWarning: Color(hex: 0xF9E2AF)
        )
    )

    static let dracula = Theme(
        id: "dracula",
        name: "Dracula",
        light: Palette(
            canvas: Color(hex: 0xF5F0DC),
            surface: Color(hex: 0xFFFBEB),
            surfaceMuted: Color(hex: 0xEFEBD8),
            hairline: Color(hex: 0xDEDAC8),
            textPrimary: Color(hex: 0x1F1F1F),
            textSecondary: Color(hex: 0x6C664B),
            accent: Color(hex: 0x644AC9),
            action: Color(hex: 0x644AC9),
            onAction: Color(hex: 0xFFFBEB),
            statusNew: Color(hex: 0x036A96),
            statusLearning: Color(hex: 0xBE3627),
            statusReview: Color(hex: 0x14710A),
            statusWarning: Color(hex: 0xA34D14)
        ),
        dark: Palette(
            canvas: Color(hex: 0x21222C),
            surface: Color(hex: 0x282A36),
            surfaceMuted: Color(hex: 0x343746),
            hairline: Color(hex: 0x44475A),
            textPrimary: Color(hex: 0xF8F8F2),
            textSecondary: Color(hex: 0xA9B1D6),
            accent: Color(hex: 0xBD93F9),
            action: Color(hex: 0x44475A),
            onAction: Color(hex: 0xF8F8F2),
            statusNew: Color(hex: 0x8BE9FD),
            statusLearning: Color(hex: 0xFF7474),
            statusReview: Color(hex: 0x50FA7B),
            statusWarning: Color(hex: 0xFFB86C)
        )
    )

    static let gruvbox = Theme(
        id: "gruvbox",
        name: "Gruvbox",
        light: Palette(
            canvas: Color(hex: 0xF2E5BC),
            surface: Color(hex: 0xFBF1C7),
            surfaceMuted: Color(hex: 0xEBDBB2),
            hairline: Color(hex: 0xD5C4A1),
            textPrimary: Color(hex: 0x3C3836),
            textSecondary: Color(hex: 0x665C54),
            accent: Color(hex: 0xAF3A03),
            action: Color(hex: 0xAF3A03),
            onAction: Color(hex: 0xFBF1C7),
            statusNew: Color(hex: 0x076678),
            statusLearning: Color(hex: 0x9D0006),
            statusReview: Color(hex: 0x69650C),
            statusWarning: Color(hex: 0x87580F)
        ),
        dark: Palette(
            canvas: Color(hex: 0x1D2021),
            surface: Color(hex: 0x282828),
            surfaceMuted: Color(hex: 0x3C3836),
            hairline: Color(hex: 0x504945),
            textPrimary: Color(hex: 0xEBDBB2),
            textSecondary: Color(hex: 0xBDAE93),
            accent: Color(hex: 0xFE8019),
            action: Color(hex: 0x504945),
            onAction: Color(hex: 0xFBF1C7),
            statusNew: Color(hex: 0x84A699),
            statusLearning: Color(hex: 0xFC7161),
            statusReview: Color(hex: 0xB8BB26),
            statusWarning: Color(hex: 0xFABD2F)
        )
    )

    static let nord = Theme(
        id: "nord",
        name: "Nord",
        light: Palette(
            canvas: Color(hex: 0xE5E9F0),
            surface: Color(hex: 0xECEFF4),
            surfaceMuted: Color(hex: 0xD8DEE9),
            hairline: Color(hex: 0xC9D1DF),
            textPrimary: Color(hex: 0x2E3440),
            textSecondary: Color(hex: 0x4C566A),
            accent: Color(hex: 0x5E81AC),
            action: Color(hex: 0x4D6E96),
            onAction: Color(hex: 0xECEFF4),
            statusNew: Color(hex: 0x476489),
            statusLearning: Color(hex: 0xA1414B),
            statusReview: Color(hex: 0x50693B),
            statusWarning: Color(hex: 0x994B32)
        ),
        dark: Palette(
            canvas: Color(hex: 0x242933),
            surface: Color(hex: 0x2E3440),
            surfaceMuted: Color(hex: 0x3B4252),
            hairline: Color(hex: 0x434C5E),
            textPrimary: Color(hex: 0xECEFF4),
            textSecondary: Color(hex: 0xAEB8CA),
            accent: Color(hex: 0x88C0D0),
            action: Color(hex: 0x4C566A),
            onAction: Color(hex: 0xECEFF4),
            statusNew: Color(hex: 0x97B2CC),
            statusLearning: Color(hex: 0xD89FA4),
            statusReview: Color(hex: 0xA3BE8C),
            statusWarning: Color(hex: 0xEBCB8B)
        )
    )

    static let rosePine = Theme(
        id: "rose-pine",
        name: "Rosé Pine",
        light: Palette(
            canvas: Color(hex: 0xFAF4ED),
            surface: Color(hex: 0xFFFAF3),
            surfaceMuted: Color(hex: 0xF2E9E1),
            hairline: Color(hex: 0xDFDAD9),
            textPrimary: Color(hex: 0x575279),
            textSecondary: Color(hex: 0x6A6683),
            accent: Color(hex: 0x907AA9),
            action: Color(hex: 0x82699E),
            onAction: Color(hex: 0xFFFAF3),
            statusNew: Color(hex: 0x286983),
            statusLearning: Color(hex: 0xA14D65),
            statusReview: Color(hex: 0x416F77),
            statusWarning: Color(hex: 0x945C0F)
        ),
        dark: Palette(
            canvas: Color(hex: 0x191724),
            surface: Color(hex: 0x1F1D2E),
            surfaceMuted: Color(hex: 0x26233A),
            hairline: Color(hex: 0x403D52),
            textPrimary: Color(hex: 0xE0DEF4),
            textSecondary: Color(hex: 0x908CAA),
            accent: Color(hex: 0xC4A7E7),
            action: Color(hex: 0x403D52),
            onAction: Color(hex: 0xE0DEF4),
            statusNew: Color(hex: 0x9CCFD8),
            statusLearning: Color(hex: 0xEB6F92),
            statusReview: Color(hex: 0x8FC7A3),
            statusWarning: Color(hex: 0xF6C177)
        )
    )

    static let solarized = Theme(
        id: "solarized",
        name: "Solarized",
        light: Palette(
            canvas: Color(hex: 0xEEE8D5),
            surface: Color(hex: 0xFDF6E3),
            surfaceMuted: Color(hex: 0xEEE8D5),
            hairline: Color(hex: 0xDDD6C1),
            textPrimary: Color(hex: 0x073642),
            textSecondary: Color(hex: 0x566B72),
            accent: Color(hex: 0x268BD2),
            action: Color(hex: 0x2076B2),
            onAction: Color(hex: 0xFDF6E3),
            statusNew: Color(hex: 0x1D6AA0),
            statusLearning: Color(hex: 0xC22321),
            statusReview: Color(hex: 0x5D6B00),
            statusWarning: Color(hex: 0x7F6000)
        ),
        dark: Palette(
            canvas: Color(hex: 0x002B36),
            surface: Color(hex: 0x073642),
            surfaceMuted: Color(hex: 0x0B4250),
            hairline: Color(hex: 0x17505E),
            textPrimary: Color(hex: 0xEEE8D5),
            textSecondary: Color(hex: 0x9DA9A9),
            accent: Color(hex: 0x2AA198),
            action: Color(hex: 0x1B5563),
            onAction: Color(hex: 0xFDF6E3),
            statusNew: Color(hex: 0x6BB2E4),
            statusLearning: Color(hex: 0xEB8C8B),
            statusReview: Color(hex: 0x9BB300),
            statusWarning: Color(hex: 0xD19E00)
        )
    )
}
