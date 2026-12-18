struct LeagueRanking: RankingItem, Identifiable  {
    let id: String
    let flag: String
    let country: String
    let points: [Int: Double]
    let totalPoints: Double
}

func convertLeagues(
    _ leagues: [League],
    startingSeason: Int
) -> [LeagueRanking] {
    if let seasons = rankingSeasons(startingSeason: startingSeason) {
        return leagues.map { league in
            let points = league.points.filter { seasons.contains($0.key) }
            let totalPoints = points.values.reduce(0.0, +)


            return LeagueRanking(
                id: league.id,
                flag: league.flag,
                country: league.country,
                points: points,
                totalPoints: totalPoints
            )
        }
    }

    return []
}
