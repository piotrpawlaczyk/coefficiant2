import SwiftUI

struct StartPositionRowView: View {
    let position: Int
    let starts: [Start]
    let maxStarts: Int
    var positionWidth: CGFloat = 32
    var cellWidth: CGFloat = 44

    var body: some View {
        DSRow(style: .tableRow) {
            Text("\(position)")
                .font(.system(size: 13, weight: .bold))
                .monospacedDigit()
                .frame(width: positionWidth)

            ForEach(0..<maxStarts, id: \.self) { index in
                if index < starts.count {
                    let start = starts[index]
                    let color = cupColor(start.cup)

                    Text(start.round.rawValue)
                        .font(.system(size: 12, weight: .semibold))
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .padding(.horizontal, 2)
                        .background(
                            color.opacity(0.18),
                            in: RoundedRectangle(cornerRadius: 5)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 5)
                                .stroke(color.opacity(0.35), lineWidth: 1)
                        )
                        .padding(.horizontal, 1.5)
                        .frame(width: cellWidth)
                } else {
                    Color.clear
                        .frame(width: cellWidth, height: 1)
                }
            }
        }
    }

    private func cupColor(_ cup: Cup) -> Color {
        switch cup {
        case .LM:
            return .blue
        case .LE:
            return .orange
        case .LKE:
            return .green
        }
    }
}
