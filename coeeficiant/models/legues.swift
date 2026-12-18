import Foundation

struct League: Identifiable {
    let id: String
    let flag: String
    let country: String
    let points: [Int: Double]
}

// Klucz sezonu to rok zakończenia: 2018 oznacza sezon 2017/18.
// Współczynniki sezonowe 2018–2021: Bert Kassies, UEFA Country Ranking 2022.
// Źródło: https://kassiesa.net/uefa/data/method5/crank2022.html
// Nowe ligi: miejsca 13–18 rankingu 2026/27, stan na 2026-11-08.
// Ranking: https://kassiesa.net/uefa/data/method5/crank2027.html
// Ich sezony 2018–2022: crank2022.html; 2023–2026: poniższe archiwum.
// https://kassiesa.net/uefa/data/method5/crank2026.html

let FirstYear = 2018
let lengthOfRankingPeriod = 5
let FirstRankingYear = FirstYear + (lengthOfRankingPeriod - 1)
let LastYear = 2026


let leagues: [League] = [
    League(id: "ENG", flag: "🏴󠁧󠁢󠁥󠁮󠁧󠁿", country: "Anglia", points: [
        2018: 20.071, 2019: 22.642, 2020: 18.571, 2021: 24.357,
        2022: 21.000, 2023: 23.000, 2024: 17.375,
        2025: 29.464, 2026: 28.680
    ]),
    League(id: "ITA", flag: "🇮🇹", country: "Włochy", points: [
        2018: 17.333, 2019: 12.642, 2020: 14.928, 2021: 16.285,
        2022: 15.714, 2023: 22.357, 2024: 21.000,
        2025: 21.875, 2026: 19.000
    ]),
    League(id: "ESP", flag: "🇪🇸", country: "Hiszpania", points: [
        2018: 19.714, 2019: 19.571, 2020: 18.928, 2021: 19.500,
        2022: 18.428, 2023: 16.571, 2024: 16.062,
        2025: 23.892, 2026: 22.093
    ]),
    League(id: "GER", flag: "🇩🇪", country: "Niemcy", points: [
        2018: 9.857, 2019: 15.214, 2020: 18.714, 2021: 15.214,
        2022: 16.214, 2023: 17.125, 2024: 19.357,
        2025: 18.421, 2026: 21.785
    ]),
    League(id: "FRA", flag: "🇫🇷", country: "Francja", points: [
        2018: 11.500, 2019: 10.583, 2020: 11.666, 2021: 7.916,
        2022: 18.416, 2023: 12.583, 2024: 16.250,
        2025: 17.928, 2026: 18.321
    ]),
    League(id: "POR", flag: "🇵🇹", country: "Portugalia", points: [
        2018: 9.666, 2019: 10.900, 2020: 10.300, 2021: 9.600,
        2022: 12.916, 2023: 12.500, 2024: 11.000,
        2025: 16.250, 2026: 20.500
    ]),
    League(id: "NED", flag: "🇳🇱", country: "Holandia", points: [
        2018: 2.900, 2019: 8.600, 2020: 9.400, 2021: 9.200,
        2022: 19.200, 2023: 13.500, 2024: 10.000,
        2025: 15.250, 2026: 9.979
    ]),
    League(id: "BEL", flag: "🇧🇪", country: "Belgia", points: [
        2018: 2.600, 2019: 7.800, 2020: 7.600, 2021: 6.000,
        2022: 6.600, 2023: 14.200, 2024: 14.400,
        2025: 15.650, 2026: 11.400
    ]),
    League(id: "TUR", flag: "🇹🇷", country: "Turcja", points: [
        2018: 6.800, 2019: 5.500, 2020: 5.000, 2021: 3.100,
        2022: 6.700, 2023: 11.800, 2024: 12.000,
        2025: 10.500, 2026: 12.000
    ]),
    League(id: "CZE", flag: "🇨🇿", country: "Czechy", points: [
        2018: 5.500, 2019: 6.500, 2020: 2.500, 2021: 6.600,
        2022: 6.700, 2023: 6.750, 2024: 13.500,
        2025: 10.550, 2026: 10.000
    ]),
    League(id: "GRE", flag: "🇬🇷", country: "Grecja", points: [
        2018: 5.100, 2019: 5.100, 2020: 4.900, 2021: 5.100,
        2022: 8.000, 2023: 2.125, 2024: 11.400,
        2025: 12.000, 2026: 10.000
    ]),
    League(id: "POL", flag: "🇵🇱", country: "Polska", points: [
        2018: 2.875, 2019: 2.250, 2020: 2.125, 2021: 4.000,
        2022: 4.625, 2023: 7.750, 2024: 6.875,
        2025: 11.750, 2026: 15.250
    ]),
    League(id: "NOR", flag: "🇳🇴", country: "Norwegia", points: [
        2018: 4.000, 2019: 5.375, 2020: 3.750, 2021: 6.500,
        2022: 7.625, 2023: 5.750, 2024: 8.000,
        2025: 11.812, 2026: 8.050
    ]),
    League(id: "DEN", flag: "🇩🇰", country: "Dania", points: [
        2018: 5.250, 2019: 4.875, 2020: 5.125, 2021: 4.125,
        2022: 7.800, 2023: 5.900, 2024: 8.500,
        2025: 7.656, 2026: 12.250
    ]),
    League(id: "CYP", flag: "🇨🇾", country: "Cypr", points: [
        2018: 7.000, 2019: 6.125, 2020: 5.125, 2021: 4.000,
        2022: 4.125, 2023: 5.100, 2024: 3.750,
        2025: 10.562, 2026: 12.156
    ]),
    League(id: "SUI", flag: "🇨🇭", country: "Szwajcaria", points: [
        2018: 6.500, 2019: 3.900, 2020: 6.400, 2021: 5.125,
        2022: 7.750, 2023: 8.500, 2024: 5.200,
        2025: 7.050, 2026: 6.200
    ]),
    League(id: "AUT", flag: "🇦🇹", country: "Austria", points: [
        2018: 9.750, 2019: 6.200, 2020: 5.800, 2021: 6.700,
        2022: 10.400, 2023: 4.900, 2024: 4.800,
        2025: 9.650, 2026: 4.100
    ]),
    League(id: "HUN", flag: "🇭🇺", country: "Węgry", points: [
        2018: 1.625, 2019: 3.250, 2020: 4.500, 2021: 4.250,
        2022: 2.750, 2023: 5.875, 2024: 4.500,
        2025: 6.625, 2026: 7.437
    ])
]
