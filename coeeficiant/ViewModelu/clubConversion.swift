import Foundation

struct ClubRanking: RankingItem, Identifiable {
    let id: String
    let countryId: String
    let name: String
    let points: [Int: Double]
    let totalPoints: Double
    let associationCoefficient: Double
}

func convertClubs(
    _ clubs: [Club],
    startingSeason: Int
) -> [ClubRanking] {
    if let seasons = rankingSeasons(startingSeason: startingSeason) {
        let leagueRankings = convertLeagues(leagues, startingSeason: startingSeason)

        return clubs.map { club in
            if let league = leagueRankings.first(where: { $0.id == club.countryId }) {
                let points = club.points.filter { seasons.contains($0.key) }
                let totalPoints = points.values.reduce(0.0, +)

                return ClubRanking(
                    id: club.id.uuidString,
                    countryId: club.countryId,
                    name: club.name,
                    points: points,
                    totalPoints: totalPoints,
                    associationCoefficient: league.totalPoints
                )
            } else {
                preconditionFailure("Brak ligi \(club.countryId) dla klubu \(club.name).")
            }
        }
    }

    return []
}
