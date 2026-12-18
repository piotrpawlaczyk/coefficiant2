import SwiftUI

struct DSRowStyle {
    let spacing: CGFloat
    let font: Font
    let verticalPadding: CGFloat

    static let regular = DSRowStyle(
        spacing: 12,
        font: .system(size: 12),
        verticalPadding: 8
    )

    static let compact = DSRowStyle(
        spacing: 2,
        font: .system(size: 10),
        verticalPadding: 8
    )

    static let tableHeader = DSRowStyle(
        spacing: 0,
        font: .headline,
        verticalPadding: 12
    )

    static let tableRow = DSRowStyle(
        spacing: 0,
        font: .system(size: 12),
        verticalPadding: 10
    )
}

struct DSRow<Content: View>: View {
    let style: DSRowStyle
    @ViewBuilder let content: () -> Content

    init(
        style: DSRowStyle = .regular,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.style = style
        self.content = content
    }

    var body: some View {
        HStack(spacing: style.spacing) {
            content()
        }
        .font(style.font)
        .padding(.vertical, style.verticalPadding)
    }
}
