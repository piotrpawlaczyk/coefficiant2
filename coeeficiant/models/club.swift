import Foundation

struct Club: Identifiable {
    let id = UUID()
    let countryId: String
    let name: String
    let points: [Int: Double]
}


// Klucz sezonu to rok zakończenia: 2018 oznacza sezon 2017/18.
// Własne punkty klubowe 2018–2021; brak udziału w pucharach oznacza 0.0.
// Źródło: https://kassiesa.net/uefa/data/method5/trank2022.html
let clubs: [Club] = [
    Club(countryId: "ENG", name: "Liverpool", points: [
        2018: 30.0, 2019: 29.0, 2020: 18.0, 2021: 24.0,
        2022: 27.0, 2023: 19.0, 2024: 12.0,
        2025: 24.0, 2026: 20.0
    ]),
    Club(countryId: "ENG", name: "Arsenal", points: [
        2018: 21.0, 2019: 26.0, 2020: 10.0, 2021: 23.0,
        2022: 0.0, 2023: 0.0, 2024: 18.0,
        2025: 27.0, 2026: 25.0
    ]),
    Club(countryId: "ITA", name: "Inter Mediolan", points: [
        2018: 0.0, 2019: 15.0, 2020: 25.0, 2021: 9.0,
        2022: 18.0, 2023: 22.0, 2024: 16.0,
        2025: 25.0, 2026: 20.0
    ]),
    Club(countryId: "ESP", name: "Real Madryt", points: [
        2018: 32.0, 2019: 19.0, 2020: 17.0, 2021: 26.0,
        2022: 30.0, 2023: 29.0, 2024: 30.0,
        2025: 22.0, 2026: 25.0
    ]),
    Club(countryId: "ESP", name: "FC Barcelona", points: [
        2018: 25.0, 2019: 30.0, 2020: 24.0, 2021: 20.0,
        2022: 15.0, 2023: 9.0, 2024: 16.0,
        2025: 24.0, 2026: 22.0
    ]),
    Club(countryId: "GER", name: "Bayern Monachium", points: [
        2018: 29.0, 2019: 20.0, 2020: 36.0, 2021: 27.0,
        2022: 26.0, 2023: 27.0, 2024: 23.0,
        2025: 21.0, 2026: 26.0
    ]),
    Club(countryId: "FRA", name: "PSG", points: [
        2018: 19.0, 2019: 19.0, 2020: 31.0, 2021: 24.0,
        2022: 19.0, 2023: 24.0, 2024: 18.0,
        2025: 30.0, 2026: 25.0
    ]),
    Club(countryId: "POR", name: "Benfica", points: [
        2018: 4.0, 2019: 17.0, 2020: 10.0, 2021: 10.0,
        2022: 20.0, 2023: 25.0, 2024: 10.0,
        2025: 17.0, 2026: 14.0
    ]),
    Club(countryId: "NED", name: "PSV Eindhoven", points: [
        2018: 1.0, 2019: 6.0, 2020: 6.0, 2021: 10.0,
        2022: 12.0, 2023: 8.0, 2024: 12.0,
        2025: 14.0, 2026: 10.0
    ]),
    Club(countryId: "BEL", name: "Club Brugge", points: [
        2018: 1.5, 2019: 11.0, 2020: 8.0, 2021: 11.0,
        2022: 4.0, 2023: 17.0, 2024: 9.0,
        2025: 15.0, 2026: 11.0
    ]),
    Club(countryId: "TUR", name: "Galatasaray", points: [
        2018: 0.5, 2019: 8.0, 2020: 6.0, 2021: 2.5,
        2022: 9.0, 2023: 0.0, 2024: 8.0,
        2025: 10.0, 2026: 12.0
    ]),
    Club(countryId: "CZE", name: "Sparta Praga", points: [
        2018: 1.0, 2019: 1.5, 2020: 2.0, 2021: 4.0,
        2022: 5.0, 2023: 0.0, 2024: 10.0,
        2025: 8.0, 2026: 9.0
    ]),
    Club(countryId: "GRE", name: "Olympiakos", points: [
        2018: 5.0, 2019: 8.0, 2020: 10.0, 2021: 10.0,
        2022: 8.0, 2023: 2.0, 2024: 14.0,
        2025: 11.0, 2026: 12.0
    ]),
    Club(countryId: "POL", name: "Legia Warszawa", points: [
        2018: 1.5, 2019: 2.0, 2020: 2.5, 2021: 2.5,
        2022: 4.0, 2023: 0.0, 2024: 9.0,
        2025: 12.0, 2026: 10.0
    ]),
    Club(countryId: "POL", name: "Lech Poznań", points: [
        2018: 1.0, 2019: 2.0, 2020: 0.0, 2021: 3.0,
        2022: 0.0, 2023: 14.0, 2024: 0.0,
        2025: 4.0, 2026: 13.0
    ]),
    Club(countryId: "POL", name: "Raków Częstochowa", points: [
        2018: 0.0, 2019: 0.0, 2020: 0.0, 2021: 0.0,
        2022: 2.0, 2023: 2.0, 2024: 7.0,
        2025: 0.0, 2026: 8.0
    ]),
    // Dodatkowe kluby: własne punkty sezonowe 2018–2026.
    // Sezony 2018–2022: https://kassiesa.net/uefa/data/method5/trank2022.html
    // Sezony 2022–2026: https://kassiesa.net/uefa/data/method5/trank2026.html
    // Dokładność sezonu 2025: https://kassiesa.net/uefa/data/method5/tcoef2025.html
    Club(countryId: "POL", name: "Jagiellonia Białystok", points: [
        2018: 0.5, 2019: 2.0, 2020: 0.0, 2021: 0.0,
        2022: 0.0, 2023: 0.0, 2024: 0.0,
        2025: 14.0, 2026: 8.0
    ]),
    Club(countryId: "ENG", name: "Manchester City", points: [
        2018: 22.0, 2019: 25.0, 2020: 25.0, 2021: 35.0,
        2022: 27.0, 2023: 33.0, 2024: 28.0,
        2025: 14.75, 2026: 22.75
    ]),
    Club(countryId: "ENG", name: "Chelsea", points: [
        2018: 18.0, 2019: 30.0, 2020: 17.0, 2021: 33.0,
        2022: 25.0, 2023: 21.0, 2024: 0.0,
        2025: 30.0, 2026: 23.25
    ]),
    Club(countryId: "ENG", name: "Manchester United", points: [
        2018: 20.0, 2019: 19.0, 2020: 22.0, 2021: 26.0,
        2022: 18.0, 2023: 19.0, 2024: 7.0,
        2025: 32.5, 2026: 0.0
    ]),
    Club(countryId: "ESP", name: "Atlético Madryt", points: [
        2018: 28.0, 2019: 20.0, 2020: 22.0, 2021: 16.0,
        2022: 19.0, 2023: 8.0, 2024: 24.0,
        2025: 26.5, 2026: 27.25
    ]),
    Club(countryId: "GER", name: "Borussia Dortmund", points: [
        2018: 10.0, 2019: 18.0, 2020: 18.0, 2021: 22.0,
        2022: 10.0, 2023: 18.0, 2024: 29.0,
        2025: 27.75, 2026: 16.0
    ]),
    Club(countryId: "GER", name: "Bayer Leverkusen", points: [
        2018: 0.0, 2019: 11.0, 2020: 18.0, 2021: 10.0,
        2022: 14.0, 2023: 19.0, 2024: 29.0,
        2025: 23.25, 2026: 19.75
    ]),
    Club(countryId: "ITA", name: "Juventus", points: [
        2018: 23.0, 2019: 21.0, 2020: 22.0, 2021: 21.0,
        2022: 20.0, 2023: 17.0, 2024: 0.0,
        2025: 16.25, 2026: 19.0
    ]),
    Club(countryId: "ITA", name: "AC Milan", points: [
        2018: 12.0, 2019: 7.0, 2020: 0.0, 2021: 12.0,
        2022: 7.0, 2023: 24.0, 2024: 16.0,
        2025: 19.0, 2026: 0.0
    ]),
    Club(countryId: "ITA", name: "AS Roma", points: [
        2018: 25.0, 2019: 17.0, 2020: 11.0, 2021: 24.0,
        2022: 23.0, 2023: 22.0, 2024: 21.0,
        2025: 14.5, 2026: 17.25
    ]),
    Club(countryId: "POR", name: "FC Porto", points: [
        2018: 17.0, 2019: 23.0, 2020: 7.0, 2021: 23.0,
        2022: 10.0, 2023: 18.0, 2024: 19.0,
        2025: 9.75, 2026: 24.0
    ]),
    Club(countryId: "POR", name: "Sporting CP", points: [
        2018: 17.0, 2019: 10.0, 2020: 10.0, 2021: 2.5,
        2022: 16.0, 2023: 14.0, 2024: 12.0,
        2025: 14.5, 2026: 27.5
    ]),
    Club(countryId: "NED", name: "Ajax", points: [
        2018: 1.5, 2019: 27.0, 2020: 13.0, 2021: 19.0,
        2022: 22.0, 2023: 8.0, 2024: 5.0,
        2025: 13.25, 2026: 10.0
    ]),
    Club(countryId: "TUR", name: "Fenerbahçe", points: [
        2018: 1.5, 2019: 8.0, 2020: 0.0, 2021: 0.0,
        2022: 5.0, 2023: 17.0, 2024: 14.0,
        2025: 11.25, 2026: 10.5
    ]),
    Club(countryId: "CZE", name: "Slavia Praga", points: [
        2018: 6.0, 2019: 14.0, 2020: 6.0, 2021: 16.0,
        2022: 10.0, 2023: 6.0, 2024: 15.0,
        2025: 4.0, 2026: 9.0
    ]),
    Club(countryId: "NOR", name: "Bodø/Glimt", points: [
        2018: 0.0, 2019: 0.0, 2020: 0.0, 2021: 2.0,
        2022: 15.0, 2023: 3.0, 2024: 8.0,
        2025: 21.0, 2026: 17.0
    ]),
    Club(countryId: "DEN", name: "FC Kopenhaga", points: [
        2018: 7.0, 2019: 4.0, 2020: 14.0, 2021: 2.5,
        2022: 13.0, 2023: 7.0, 2024: 15.0,
        2025: 7.375, 2026: 12.0
    ]),
    Club(countryId: "CYP", name: "APOEL Nikozja", points: [
        2018: 6.0, 2019: 2.5, 2020: 7.0, 2021: 2.5,
        2022: 0.0, 2023: 2.5, 2024: 2.5,
        2025: 9.75, 2026: 0.0
    ]),
    Club(countryId: "SUI", name: "Young Boys", points: [
        2018: 5.0, 2019: 7.0, 2020: 6.0, 2021: 11.0,
        2022: 8.0, 2023: 2.5, 2024: 7.0,
        2025: 6.0, 2026: 6.0
    ]),
    Club(countryId: "AUT", name: "Red Bull Salzburg", points: [
        2018: 21.0, 2019: 16.0, 2020: 10.0, 2021: 7.0,
        2022: 17.0, 2023: 9.0, 2024: 7.0,
        2025: 8.0, 2026: 4.0
    ]),
    Club(countryId: "HUN", name: "Ferencváros", points: [
        2018: 0.5, 2019: 1.0, 2020: 6.0, 2021: 5.0,
        2022: 3.0, 2023: 12.0, 2024: 9.0,
        2025: 10.0, 2026: 17.25
    ]),
    // Brakujące kluby z TOP 50 na 2026-11-08, z lig obecnych w projekcie.
    // Ranking: https://kassiesa.net/uefa/data/method5/trank2027.html
    // Własne punkty sezonowe: tcoef2018.html–tcoef2026.html w tym samym archiwum.
    // https://kassiesa.net/uefa/data/method5/tcoef2018.html
    // https://kassiesa.net/uefa/data/method5/tcoef2026.html
    Club(countryId: "ENG", name: "Aston Villa", points: [
        2018: 0.000, 2019: 0.000, 2020: 0.000, 2021: 0.000,
        2022: 0.000, 2023: 0.000, 2024: 17.000,
        2025: 30.250, 2026: 35.750
    ]),
    Club(countryId: "ENG", name: "Tottenham Hotspur", points: [
        2018: 21.000, 2019: 26.000, 2020: 16.000, 2021: 15.000,
        2022: 5.000, 2023: 18.000, 2024: 0.000,
        2025: 32.250, 2026: 26.750
    ]),
    Club(countryId: "ITA", name: "Fiorentina", points: [
        2018: 0.000, 2019: 0.000, 2020: 0.000, 2021: 0.000,
        2022: 0.000, 2023: 20.000, 2024: 22.000,
        2025: 20.000, 2026: 14.250
    ]),
    Club(countryId: "ESP", name: "Real Betis", points: [
        2018: 0.000, 2019: 10.000, 2020: 0.000, 2021: 0.000,
        2022: 11.000, 2023: 16.000, 2024: 6.000,
        2025: 19.250, 2026: 22.250
    ]),
    Club(countryId: "ITA", name: "Atalanta", points: [
        2018: 11.000, 2019: 2.500, 2020: 20.000, 2021: 17.000,
        2022: 16.000, 2023: 0.000, 2024: 28.000,
        2025: 21.000, 2026: 19.000
    ]),
    Club(countryId: "ITA", name: "Napoli", points: [
        2018: 10.000, 2019: 18.000, 2020: 19.000, 2021: 10.000,
        2022: 9.000, 2023: 25.000, 2024: 17.000,
        2025: 0.000, 2026: 12.000
    ]),
    Club(countryId: "GER", name: "SC Freiburg", points: [
        2018: 1.000, 2019: 0.000, 2020: 0.000, 2021: 0.000,
        2022: 0.000, 2023: 15.000, 2024: 13.000,
        2025: 0.000, 2026: 28.500
    ]),
    Club(countryId: "FRA", name: "Lille OSC", points: [
        2018: 0.000, 2019: 0.000, 2020: 5.000, 2021: 8.000,
        2022: 17.000, 2023: 0.000, 2024: 17.000,
        2025: 24.000, 2026: 10.750
    ]),
    Club(countryId: "NED", name: "Feyenoord", points: [
        2018: 6.000, 2019: 2.000, 2020: 4.000, 2021: 4.000,
        2022: 24.000, 2023: 17.000, 2024: 8.000,
        2025: 18.000, 2026: 4.000
    ]),
    Club(countryId: "BEL", name: "Union Saint-Gilloise", points: [
        2018: 0.000, 2019: 0.000, 2020: 0.000, 2021: 0.000,
        2022: 0.000, 2023: 19.000, 2024: 8.000,
        2025: 9.000, 2026: 12.000
    ]),
    Club(countryId: "GER", name: "Eintracht Frankfurt", points: [
        2018: 0.000, 2019: 24.000, 2020: 9.000, 2021: 0.000,
        2022: 28.000, 2023: 16.000, 2024: 7.000,
        2025: 23.000, 2026: 9.000
    ]),
    Club(countryId: "NED", name: "AZ Alkmaar", points: [
        2018: 0.000, 2019: 1.500, 2020: 8.000, 2021: 6.000,
        2022: 13.000, 2023: 19.000, 2024: 4.000,
        2025: 12.500, 2026: 14.375
    ]),
    Club(countryId: "GER", name: "RB Leipzig", points: [
        2018: 17.000, 2019: 5.000, 2020: 27.000, 2021: 17.000,
        2022: 17.000, 2023: 18.000, 2024: 18.000,
        2025: 8.000, 2026: 0.000
    ]),
    Club(countryId: "ESP", name: "Real Sociedad", points: [
        2018: 9.000, 2019: 0.000, 2020: 0.000, 2021: 8.000,
        2022: 9.000, 2023: 16.000, 2024: 18.000,
        2025: 14.000, 2026: 0.000
    ]),
    Club(countryId: "CZE", name: "Viktoria Plzen", points: [
        2018: 13.000, 2019: 11.000, 2020: 2.000, 2021: 2.500,
        2022: 2.500, 2023: 4.000, 2024: 17.000,
        2025: 13.250, 2026: 13.750
    ]),
    Club(countryId: "POR", name: "Sporting Braga", points: [
        2018: 9.000, 2019: 2.000, 2020: 10.000, 2021: 9.000,
        2022: 16.000, 2023: 7.000, 2024: 7.000,
        2025: 7.000, 2026: 26.750
    ]),
    Club(countryId: "ITA", name: "Lazio", points: [
        2018: 17.000, 2019: 6.000, 2020: 4.000, 2021: 17.000,
        2022: 9.000, 2023: 6.000, 2024: 18.000,
        2025: 26.000, 2026: 0.000
    ]),
    Club(countryId: "FRA", name: "Olympique Lyon", points: [
        2018: 14.000, 2019: 17.000, 2020: 23.000, 2021: 0.000,
        2022: 21.000, 2023: 0.000, 2024: 0.000,
        2025: 22.750, 2026: 22.000
    ]),
    Club(countryId: "ENG", name: "West Ham United", points: [
        2018: 0.000, 2019: 0.000, 2020: 0.000, 2021: 0.000,
        2022: 21.000, 2023: 29.000, 2024: 19.000,
        2025: 0.000, 2026: 0.000
    ]),
    Club(countryId: "FRA", name: "AS Monaco", points: [
        2018: 6.000, 2019: 5.000, 2020: 0.000, 2021: 0.000,
        2022: 15.000, 2023: 9.000, 2024: 0.000,
        2025: 17.000, 2026: 15.000
    ]),
    Club(countryId: "DEN", name: "FC Midtjylland", points: [
        2018: 1.500, 2019: 2.500, 2020: 2.000, 2021: 6.000,
        2022: 7.000, 2023: 8.000, 2024: 2.500,
        2025: 9.250, 2026: 21.500
    ]),
    Club(countryId: "ESP", name: "Villarreal", points: [
        2018: 8.000, 2019: 16.000, 2020: 0.000, 2021: 30.000,
        2022: 24.000, 2023: 12.000, 2024: 16.000,
        2025: 0.000, 2026: 7.000
    ])
]

