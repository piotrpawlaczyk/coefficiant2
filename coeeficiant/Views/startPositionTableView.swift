import SwiftUI

struct StartPositionTableView: View {
    let positions: [StartPositionGroup]

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .footnote) private var positionWidth: CGFloat = 32

    private var isWrappedLayout: Bool {
        dynamicTypeSize > .large
    }

    private var expandedPositions: [(position: Int, starts: [Start])] {
        positions.flatMap { item in
            item.positions.map { position in
                (position: position, starts: item.starts)
            }
        }
        .sorted { $0.position < $1.position }
    }

    private var maxStarts: Int {
        min(positions.map { $0.starts.count }.max() ?? 0, 7)
    }

    var body: some View {
        DSTable(
            expandedPositions,
            id: \.position,
            axes: .vertical,
            alignment: .center,
            paddingEdges: .all
        ) {
            DSRow(style: .tableHeader) {
                HStack(spacing: 8) {
                    Text("Poz.")
                        .font(.caption.bold())
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .frame(
                            width: positionWidth,
                            alignment: isWrappedLayout ? .leading : .center
                        )

                    if isWrappedLayout {
                        Text("Miejsca")
                            .font(.caption.bold())
                            .frame(maxWidth: .infinity, alignment: .leading)
                    } else {
                        LazyVGrid(
                            columns: Array(
                                repeating: GridItem(.flexible(), spacing: 4),
                                count: max(maxStarts, 1)
                            ),
                            spacing: 4
                        ) {
                            ForEach(0..<maxStarts, id: \.self) { index in
                                Text("\(index + 1)")
                                    .font(.caption.bold())
                                    .frame(maxWidth: .infinity)
                            }
                        }
                    }
                }
            }
        } row: { item in
            StartPositionRowView(
                position: item.position,
                starts: item.starts,
                maxStarts: maxStarts,
                positionWidth: positionWidth
            )
        }
    }
}

#Preview {
    StartPositionTableView(positions: positions)
}
