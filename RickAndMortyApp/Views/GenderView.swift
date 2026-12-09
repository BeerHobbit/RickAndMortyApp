//
//  GenderView.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 05.12.2026.
//

import SwiftUI

struct GenderView: View {
    let gender: Gender
    
    var body: some View {
        Group {
            switch gender {
            case .female:
                Text("♀")
                    .foregroundStyle(.pink)
            case .male:
                Text("♂")
                    .foregroundStyle(.blue)
            case .genderless:
                Text("○")
                    .foregroundStyle(.green)
            case .unknown:
                Image(systemName: SFSymbol.questionmark)
                    .foregroundStyle(.gray)
            }
        }
    }
}
