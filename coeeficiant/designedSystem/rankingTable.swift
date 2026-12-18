import SwiftUI

struct DSRankingEntry {
    let title: String
    let subtitle: String?
    let flag: String
    let points: [Int: Double]

    init(
        title: String,
        subtitle: String? = nil,
        flag: String,
        points: [Int: Double]
    ) {
        self.title = title
        self.subtitle = subtitle
        self.flag = flag
        self.points = points
    }
}

struct DSExpandableRankingTable<Data: RandomAccessCollection>: View where Data.Element: Identifiable {
    let data: Data
    let seasons: [Int]
    let titleHeader: String
    let totalHeader: String
    let rowData: (Data.Element) -> DSRankingEntry

    @State private var expandedIds: Set<Data.Element.ID> = []
    @State private var revealedIds: Set<Data.Element.ID> = []

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .footnote) private var rankWidth: CGFloat = 28
    @ScaledMetric(relativeTo: .caption) private var chevronWidth: CGFloat = 16

    init(
        _ data: Data,
        seasons: [Int],
        titleHeader: String,
        totalHeader: String = "Suma",
        rowData: @escaping (Data.Element) -> DSRankingEntry
    ) {
        self.data = data
        self.seasons = seasons
        self.titleHeader = titleHeader
        self.totalHeader = totalHeader
        self.rowData = rowData
    }

    private var isAccessibilityLayout: Bool {
        dynamicTypeSize >= .accessibility2
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                headerView

                Divider()

                ForEach(Array(data.enumerated()), id: \.element.id) { index, item in
                    let entry = rowData(item)
                    let isExpanded = expandedIds.contains(item.id)
                    let isRevealed = revealedIds.contains(item.id)

                    VStack(spacing: 0) {
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                if isExpanded {
                                    expandedIds.remove(item.id)
                                } else {
                                    expandedIds.insert(item.id)
                                }
                            }
                        } label: {
                            rowContent(
                                rank: index + 1,
                                entry: entry,
                                isExpanded: isExpanded,
                                isRevealed: isRevealed,
                                onReveal: {
                                    withAnimation(.spring(duration: 0.3)) {
                                        revealedIds.insert(item.id)
                                    }
                                }
                            )
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(
                            rowAccessibilityLabel(
                                rank: index + 1,
                                entry: entry,
                                isRevealed: isRevealed
                            )
                        )
                        .accessibilityValue(isExpanded ? "Rozwinięte" : "Zwinięte")
                        .accessibilityHint(
                            isExpanded
                                ? "Ukrywa dane z poszczególnych lat"
                                : "Pokazuje dane z poszczególnych lat"
                        )
                        .accessibilityAction(named: "Otwórz prezent") {
                            withAnimation(.spring(duration: 0.3)) {
                                revealedIds.insert(item.id)
                            }
                        }

                        if isExpanded {
                            seasonDetailsBar(for: entry.points)
                                .transition(.opacity.combined(with: .move(edge: .top)))
                        }
                    }

                    Divider()
                }
            }
        }
    }

    private var headerView: some View {
        HStack(spacing: isAccessibilityLayout ? 6 : 10) {
            if isAccessibilityLayout {
                Text("#")
            } else {
                Text("#")
                    .frame(width: rankWidth, alignment: .center)
            }

            Text(titleHeader)

            Spacer()

            if !isAccessibilityLayout {
                Text(totalHeader)
                    .padding(.trailing, chevronWidth + 10)
            }
        }
        .font(.footnote.bold())
        .foregroundStyle(.secondary)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .accessibilityHidden(true)
    }

    @ViewBuilder
    private func rowContent(
        rank: Int,
        entry: DSRankingEntry,
        isExpanded: Bool,
        isRevealed: Bool,
        onReveal: @escaping () -> Void
    ) -> some View {
        if isAccessibilityLayout {
            // Układ pionowy dla dużych powiększeń (AX2–AX5)
            HStack(alignment: .top, spacing: 6) {
                Text("\(rank)")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .monospacedDigit()

                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.title)
                        .font(.subheadline.weight(.medium))
                        .multilineTextAlignment(.leading)

                    if !entry.flag.isEmpty {
                        Text(entry.flag)
                            .font(.title)
                            .accessibilityHidden(true)
                    }

                    pointsOrGiftView(
                        entry: entry,
                        isRevealed: isRevealed,
                        onReveal: onReveal
                    )
                }

                Spacer(minLength: 8)

                Image(systemName: "chevron.down")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .rotationEffect(.degrees(isExpanded ? 180 : 0))
                    .frame(width: chevronWidth)
                    .padding(.top, 4)
            }
        } else {
            // Standardowy układ poziomy
            HStack(spacing: 10) {
                Text("\(rank)")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
                    .frame(width: rankWidth, alignment: .center)

                Text(entry.flag)
                    .font(.title3)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 2) {
                    Text(entry.title)
                        .font(.subheadline.weight(.medium))
                        .multilineTextAlignment(.leading)

                    if let subtitle = entry.subtitle, !subtitle.isEmpty {
                        Text(subtitle)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.leading)
                    }
                }

                Spacer()

                pointsOrGiftView(
                    entry: entry,
                    isRevealed: isRevealed,
                    onReveal: onReveal
                )

                Image(systemName: "chevron.down")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .rotationEffect(.degrees(isExpanded ? 180 : 0))
                    .frame(width: chevronWidth)
            }
        }
    }

    @ViewBuilder
    private func pointsOrGiftView(
        entry: DSRankingEntry,
        isRevealed: Bool,
        onReveal: @escaping () -> Void
    ) -> some View {
        if isRevealed {
            Text(formatPoints(totalPoints(for: entry.points)))
                .font(.subheadline.bold())
                .monospacedDigit()
                .transition(.scale.combined(with: .opacity))
        } else {
            Image(systemName: "gift.fill")
                .font(.subheadline)
                .foregroundStyle(.red)
                .padding(4)
                .contentShape(Rectangle())
                .onTapGesture {
                    onReveal()
                }
                .transition(.scale.combined(with: .opacity))
        }
    }

    private func seasonDetailsBar(for points: [Int: Double]) -> some View {
        Group {
            if isAccessibilityLayout {
                VStack(spacing: 8) {
                    ForEach(seasons, id: \.self) { season in
                        HStack {
                            Text(String(season))
                                .font(.caption2.weight(.semibold))
                                .foregroundStyle(.secondary)

                            Spacer()

                            Text(formatPoints(points[season] ?? 0.0))
                                .font(.caption.weight(.medium))
                                .monospacedDigit()
                        }
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("Sezon \(String(season))")
                        .accessibilityValue("\(formatPoints(points[season] ?? 0.0)) punktów")
                    }
                }
            } else {
                HStack(spacing: 8) {
                    ForEach(seasons, id: \.self) { season in
                        VStack(spacing: 4) {
                            Text(String(season))
                                .font(.caption2.weight(.semibold))
                                .foregroundStyle(.secondary)

                            Text(formatPoints(points[season] ?? 0.0))
                                .font(.caption.weight(.medium))
                                .monospacedDigit()
                        }
                        .frame(maxWidth: .infinity)
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("Sezon \(String(season))")
                        .accessibilityValue("\(formatPoints(points[season] ?? 0.0)) punktów")
                    }
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color.secondary.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .padding(.horizontal, 12)
        .padding(.bottom, 10)
    }

    private func totalPoints(for points: [Int: Double]) -> Double {
        seasons.reduce(0.0) { $0 + (points[$1] ?? 0.0) }
    }

    private func formatPoints(_ value: Double) -> String {
        value.formatted(.number.precision(.fractionLength(3)))
    }

    private func rowAccessibilityLabel(
        rank: Int,
        entry: DSRankingEntry,
        isRevealed: Bool
    ) -> String {
        let pointsText = isRevealed
            ? "suma \(formatPoints(totalPoints(for: entry.points)))"
            : "punkty ukryte w prezencie"

        if let subtitle = entry.subtitle, !subtitle.isEmpty {
            return "Miejsce \(rank), \(entry.title), \(subtitle), \(pointsText)"
        }
        return "Miejsce \(rank), \(entry.title), \(pointsText)"
    }
}
