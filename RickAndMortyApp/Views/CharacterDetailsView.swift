//
//  CharacterDetailsView.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 14.12.2026.
//

import SwiftUI

struct CharacterDetailsView: View {
    
    let id: Int
    @State var character: Character?
    
    var body: some View {
        
    }
    
}

#Preview {
    let char: Character = Character(
        id: 1,
        name: "Test Rick",
        status: .alive,
        species: "Human",
        type: "Cyborg",
        gender: .male,
        origin: CharacterLocation(name: "Earth"),
        location: CharacterLocation(name: "Earth"),
        imageURL: URL(string: "https://rickandmortyapi.com/api/character/avatar/33.jpeg")!,
        episodeURLs: [URL(string: "https://rickandmortyapi.com/api/episode/29")!],
        url: URL(string: "https://rickandmortyapi.com/api/character/33")!,
        created: .now
    )
    CharacterDetailsView(id: char.id, character: char)
}
