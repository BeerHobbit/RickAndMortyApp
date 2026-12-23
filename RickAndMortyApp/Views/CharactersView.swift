//
//  CharactersView.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 30.11.2026.
//

import SwiftUI

struct CharactersView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    @State private var searchText: String = ""
    
    // NOTE: Mock objects for test
    @State private var characters: [Character] = (0..<20).map { index in
        Character(
            id: index,
            name: "Test Rick \(index + 1)",
            status: .alive,
            species: "Human",
            type: "Cyborg",
            gender: .male,
            origin: CharacterLocation(name: "unknown"),
            location: CharacterLocation(name: "unknown"),
            imageURL: URL(string: "https://rickandmortyapi.com/api/character/avatar/289.jpeg")!,
            episodeURLs: [],
            url: URL(string: "https://rickandmortyapi.com/api/character/289")!,
            created: .now
        )
    }
    
    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8)
    ]
    
    var body: some View {
        VStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(characters) { character in
                        CharacterCell(character: character)
                            .onTapGesture {
                                coordinator.push(.characterDetails(id: character.id, character: character))
                            }
                    }
                }
            }
            .contentMargins(.horizontal, 16, for: .scrollContent)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Персонажи")
        .searchable(text: $searchText, prompt: "Поиск персонажей")
    }
    
}
