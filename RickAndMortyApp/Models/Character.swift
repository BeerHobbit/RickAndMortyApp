//
//  Character.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 02.12.2026.
//

import Foundation

struct Character: Identifiable, Hashable, Sendable, Decodable {
    let id: Int
    let name: String
    let status: Status
    let species: String
    let type: String
    let gender: Gender
    let origin: CharacterLocation
    let location: CharacterLocation
    let imageURL: URL
    let episodeURLs: [URL]
    let url: URL
    let created: Date
    
    private enum CodingKeys: String, CodingKey {
        case id, name, status, species, type, gender, origin, location, url, created
        case imageURL = "image"
        case episodeURLs = "episode"
    }
}

enum Status: String, Decodable, CaseIterable {
    case alive = "Alive"
    case dead = "Dead"
    case unknown
}

enum Gender: String, Decodable, CaseIterable {
    case female = "Female"
    case male = "Male"
    case genderless = "Genderless"
    case unknown
}

struct CharacterLocation: Hashable, Decodable {
    let name: String
    @NullableURL var url: URL?
}
