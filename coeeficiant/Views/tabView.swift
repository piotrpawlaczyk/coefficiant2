import SwiftUI

struct MainTabView: View {
    @State private var selectedSeason = 2026

    private let availableSeasons = [2022, 2023, 2024, 2025, 2026]

    private var rankingSeasons: [Int] {
        Array((selectedSeason - 4)...selectedSeason)
    }

    var body: some View {
        TabView {
            NavigationStack {
                VStack(alignment: .leading, spacing: 0) {
                    screenTitle("Ranking krajów")
                    seasonPicker

                    LeagueTableView(
                        leagues: leagues,
                        seasons: rankingSeasons
                    )
                }
                .toolbar(.hidden, for: .navigationBar)
            }
            .tabItem {
                Label("Kraje", systemImage: "globe.europe.africa")
                    .accessibilityLabel("Ranking krajów")
            }

            NavigationStack {
                VStack(alignment: .leading, spacing: 0) {
                    screenTitle("Ranking klubów")
                    seasonPicker

                    ClubTableView(
                        clubs: clubs,
                        leagues: leagues,
                        seasons: rankingSeasons
                    )
                }
                .toolbar(.hidden, for: .navigationBar)
            }
            .tabItem {
                Label("Kluby", systemImage: "shield")
                    .accessibilityLabel("Ranking klubów")
            }

            NavigationStack {
                VStack(alignment: .leading, spacing: 0) {
                    screenTitle("Miejsca startowe")

                    StartPositionTableView(positions: positions)
                }
                .toolbar(.hidden, for: .navigationBar)
            }
            .tabItem {
                Label("Miejsca", systemImage: "trophy")
                    .accessibilityLabel("Miejsca startowe")
            }
        }
    }

    private func screenTitle(_ title: String) -> some View {
        Text(title)
            .font(.largeTitle.bold())
            .frame(maxWidth: .infinity, alignment: .leading)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.horizontal)
            .padding(.top, 8)
            .accessibilityAddTraits(.isHeader)
    }
    private var seasonPicker: some View {
        HStack {
            Text("Sezon:")
                .font(.headline)
                .accessibilityHidden(true)

            Picker("Sezon", selection: $selectedSeason) {
                ForEach(availableSeasons, id: \.self) { season in
                    Text("\((season - 1) % 100)/\(season % 100)")
                        .accessibilityLabel("")
                        .tag(season)
                }
            }
            .pickerStyle(.menu)
            .accessibilityValue("\(selectedSeason - 1) na \(selectedSeason)")
            .accessibilityHint("Zmienia wyświetlany sezon")

            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, 12)
    }
}

#Preview {
    MainTabView()
}
