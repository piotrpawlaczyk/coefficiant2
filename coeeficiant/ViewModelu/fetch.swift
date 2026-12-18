func fetchLeagues(startingSeason: Int) -> [LeagueRanking] {
    let ranking = convertLeagues(leagues, startingSeason: startingSeason)
    return sortRanking(ranking)
}

func fetchClubs(startingSeason: Int) -> [ClubRanking] {
    let ranking = convertClubs(clubs, startingSeason: startingSeason)

    // UEFA D.8: przy remisie sezonów decyduje współczynnik federacji klubu.
    // Brakuje danych o miejscach w ligach krajowych; dalszy remis rozstrzyga id.
    return sortRanking(ranking, additionalComparator: { first, second in
        coefficientUnits(first.associationCoefficient) >
        coefficientUnits(second.associationCoefficient)
    })
}

func fetchPositions() -> StartPositionTable {
    convertPositions(positions)
}