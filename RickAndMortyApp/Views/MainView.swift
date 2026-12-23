//
//  MainView.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 24.11.2026.
//

import SwiftUI

struct MainView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    
    var body: some View {
        @Bindable var coordinator = coordinator
        
        TabView(selection: $coordinator.selectedTab) {
            Tab(
                "Персонажи",
                systemImage: SFSymbol.person,
                value: AppTab.characters
            ) {
                NavigationStack(path: $coordinator.charactersPath) {
                    CharactersView()
                        .navigationDestination(for: AppRoute.self) { route in
                            destination(for: route)
                        }
                }
            }
            Tab(
                "Локации",
                systemImage: SFSymbol.map,
                value: AppTab.locations
            ) {
                NavigationStack(path: $coordinator.locationsPath) {
                    LocationsView()
                        .navigationDestination(for: AppRoute.self) { route in
                            destination(for: route)
                        }
                }
            }
            Tab(
                "Серии",
                systemImage: SFSymbol.movie,
                value: AppTab.episodes
            ) {
                NavigationStack(path: $coordinator.episodesPath) {
                    EpisodesView()
                        .navigationDestination(for: AppRoute.self) { route in
                            destination(for: route)
                        }
                }
            }
        }
    }
    
    @ViewBuilder
    private func destination(for route: AppRoute) -> some View {
        switch route {
        case .characterDetails(id: let id, let character):
            CharacterDetailsView(id: id, character: character)
        case .episodesDetails(let id):
            Text(String(id))
        case .locationDetails(let id):
            Text(String(id))
        }
    }
    
}

#Preview {
    MainView()
        .environment(AppCoordinator())
}
