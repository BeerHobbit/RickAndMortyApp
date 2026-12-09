//
//  Paths.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 26.11.2026.
//

import Foundation

enum AppTab: Hashable {
    case characters
    case locations
    case episodes
}

enum AppRoute: Hashable {
    case characterDetails(id: Int, character: Character? = nil)
    case locationDetails(id: Int)
    case episodesDetails(id: Int)
}
