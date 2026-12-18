import SwiftUI

struct ClubTableView: View {
    let clubs: [Club]
    let leagues: [League]
    let seasons: [Int]

    var body: some View {
        DSExpandableRankingTable(
            clubs,
            seasons: seasons,
            titleHeader: "Klub"
        ) { club in
            let league = leagues.first { $0.id == club.countryId }

            return DSRankingEntry(
                title: club.name,
                subtitle: league?.country ?? "Nieznany",
                flag: league?.flag ?? "",
                points: club.points
            )
        }
    }
}

#Preview {
    ClubTableView(
        clubs: clubs,
        leagues: leagues,
        seasons: [2022, 2023, 2024, 2025, 2026]
    )
}
