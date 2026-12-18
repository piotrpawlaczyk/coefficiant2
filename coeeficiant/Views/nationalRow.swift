import SwiftUI

struct LeagueRowView: View {
    let flag: String
    let country: String
    let points: [Int: Double]
    let seasons: [Int]

    var body: some View {
        DSRankingRow(points: points, seasons: seasons, style: .compact) {
            Text(flag)

            Text(country)
                .frame(width: 52, alignment: .leading)
        }
    }
}
