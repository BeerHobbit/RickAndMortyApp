//
//  DateDecodingStrategy+iso8601WithFractionalSeconds.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 02.12.2026.
//

import Foundation

extension JSONDecoder.DateDecodingStrategy {
    static let iso8601WithFractionalSeconds: Self = .custom {
        let container = try $0.singleValueContainer()
        let string = try container.decode(String.self)
        
        return try Date(
            string,
            strategy: .iso8601
                .time(includingFractionalSeconds: true)
        )
    }
}
