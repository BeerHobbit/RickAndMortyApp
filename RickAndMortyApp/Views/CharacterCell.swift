//
//  CharacterCell.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 02.12.2026.
//

import SwiftUI
import Kingfisher

struct CharacterCell: View {
    
    let character: Character
    
    var body: some View {
        VStack(alignment: .leading) {
            KFImage(character.imageURL)
                .placeholder {
                    ZStack {
                        Color(uiColor: .tertiarySystemGroupedBackground)
                        ProgressView()
                    }
                }
                .reducePriorityOnDisappear(true)
                .resizable()
                .aspectRatio(1, contentMode: .fit)
            VStack(alignment: .leading) {
                HStack {
                    Text(character.name)
                        .font(.subheadline.weight(.semibold))
                        .lineLimit(1)
                    Spacer()
                    GenderView(gender: character.gender)
                        .font(.subheadline.weight(.semibold))
                }
                Text(character.species)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 8)
        }
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(.rect(cornerRadius: 12))
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(.quinary)
        }
    }
}
