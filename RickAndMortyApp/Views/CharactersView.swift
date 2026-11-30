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
    @State private var characters: [Int] = (0..<20).map { $0 }
    
    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        VStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(characters, id: \.self) { character in
                        Rectangle()
                            .fill(.gray)
                            .frame(height: 150)
                            .onTapGesture {
                                coordinator.push(.characterDetails(id: character))
                            }
                    }
                }
            }
            .contentMargins(.horizontal, 12, for: .scrollContent)
        }
        .navigationTitle("Персонажи")
        .searchable(text: $searchText, prompt: "Поиск персонажей")
    }
    
}
