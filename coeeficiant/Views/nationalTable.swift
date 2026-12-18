import SwiftUI

struct LeagueTableView: View {
    let leagues: [League]
    let seasons: [Int]

    var body: some View {
        DSExpandableRankingTable(
            leagues,
            seasons: seasons,
            titleHeader: "Kraj"
        ) { league in
            DSRankingEntry(
                title: league.country,
                flag: league.flag,
                points: league.points
            )
        }
    }
}

#Preview {
    LeagueTableView(
        leagues: leagues,
        seasons: [2022, 2023, 2024, 2025, 2026]
    )
}
