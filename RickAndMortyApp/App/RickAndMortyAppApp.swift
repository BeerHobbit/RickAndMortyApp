//
//  RickAndMortyAppApp.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 24.11.2026.
//

import SwiftUI

@main
struct RickAndMortyAppApp: App {
    
    @State private var coordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .environment(coordinator)
        }
    }
}
