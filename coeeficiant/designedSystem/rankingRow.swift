import SwiftUI

struct DSRankingRowStyle {
    let spacing: CGFloat
    let seasonColumnWidth: CGFloat
    let totalColumnWidth: CGFloat
    let fontSize: CGFloat
    let verticalPadding: CGFloat

    static let regular = DSRankingRowStyle(
        spacing: 12,
        seasonColumnWidth: 65,
        totalColumnWidth: 75,
        fontSize: 12,
        verticalPadding: 8
    )

    static let compact = DSRankingRowStyle(
        spacing: 2,
        seasonColumnWidth: 50,
        totalColumnWidth: 50,
        fontSize: 10,
        verticalPadding: 8
    )
}

struct DSRankingRow<Leading: View>: View {
    let points: [Int: Double]
    let seasons: [Int]
    let style: DSRankingRowStyle
    @ViewBuilder let leading: () -> Leading

    init(
        points: [Int: Double],
        seasons: [Int],
        style: DSRankingRowStyle = .regular,
        @ViewBuilder leading: @escaping () -> Leading
    ) {
        self.points = points
        self.seasons = seasons
        self.style = style
        self.leading = leading
    }

    private var totalPoints: Double {
        seasons.reduce(0.0) { $0 + (points[$1] ?? 0.0) }
    }

    var body: some View {
        HStack(spacing: style.spacing) {
            leading()

            ForEach(seasons, id: \.self) { season in
                Text(formatPoints(points[season] ?? 0.0))
                    .frame(width: style.seasonColumnWidth, alignment: .trailing)
            }

            Text(formatPoints(totalPoints))
                .bold()
                .frame(width: style.totalColumnWidth, alignment: .trailing)
        }
        .font(.system(size: style.fontSize))
        .padding(.vertical, style.verticalPadding)
    }

    private func formatPoints(_ value: Double) -> String {
        value.formatted(.number.precision(.fractionLength(3)))
    }
}
