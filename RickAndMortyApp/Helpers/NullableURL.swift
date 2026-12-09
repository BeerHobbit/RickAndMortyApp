//
//  NullableURL.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 02.12.2026.
//

import Foundation

@propertyWrapper
struct NullableURL: Hashable, Decodable {
    let wrappedValue: URL?
    
    init(wrappedValue: URL?) {
        self.wrappedValue = wrappedValue
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let string = try container.decode(String.self)
        
        wrappedValue = string.isEmpty ? nil : URL(string: string)
    }
}
