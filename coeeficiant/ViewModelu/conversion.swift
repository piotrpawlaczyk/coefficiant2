protocol RankingItem {
    associatedtype ID: Comparable

    var id: ID { get }
    var points: [Int: Double] { get }
    var totalPoints: Double { get }
}

func rankingSeasons(startingSeason: Int) -> ClosedRange<Int>? {
    if startingSeason < FirstYear ||
       startingSeason > LastYear - (lengthOfRankingPeriod - 1) {
        return nil
    }

    let endingSeason = startingSeason + lengthOfRankingPeriod - 1
    return startingSeason...endingSeason
}

// UEFA, Annex D.8: https://documents.uefa.com/r/Regulations-of-the-UEFA-Conference-League-2026/27/D.8-Equal-coefficients-Online
// Dodatkowy komparator jest wywoływany po remisie sumy i wszystkich sezonów.
// Gdy nie rozstrzyga remisu, końcowym porządkiem technicznym jest id rosnąco.
func sortRanking<T: RankingItem>(
    _ items: [T],
    additionalComparator: ((T, T) -> Bool)? = nil
) -> [T] {
    let seasons = Set(items.flatMap { $0.points.keys }).sorted(by: >)

    return items.sorted { first, second in
        let firstTotal = coefficientUnits(first.totalPoints)
        let secondTotal = coefficientUnits(second.totalPoints)

        if firstTotal != secondTotal {
            return firstTotal > secondTotal
        }

        for season in seasons {
            if let firstPoints = first.points[season],
               let secondPoints = second.points[season] {
                let firstValue = coefficientUnits(firstPoints)
                let secondValue = coefficientUnits(secondPoints)

                if firstValue != secondValue {
                    return firstValue > secondValue
                }
            } else {
                preconditionFailure("Brak punktów za sezon \(season) w porównywanych elementach rankingu.")
            }
        }

        if let additionalComparator = additionalComparator {
            if additionalComparator(first, second) {
                return true
            }

            if additionalComparator(second, first) {
                return false
            }
        }

        return first.id < second.id
    }
}

// Zapisane punkty mają dokładność 0.001; pomijamy błędy reprezentacji Double.
func coefficientUnits(_ points: Double) -> Int {
    Int((points * 1000.0).rounded())
}
