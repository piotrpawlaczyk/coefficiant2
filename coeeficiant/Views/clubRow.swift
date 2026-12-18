import SwiftUI

struct ClubRowView: View {
    let name: String
    let country: String
    let flag: String
    let points: [Int: Double]
    let seasons: [Int]

    var body: some View {
        DSRankingRow(points: points, seasons: seasons, style: .regular) {
            Text(name)
                .frame(width: 140, alignment: .leading)

            HStack(spacing: 4) {
                Text(flag)
                Text(country)
            }
            .frame(width: 120, alignment: .leading)
        }
    }
}
