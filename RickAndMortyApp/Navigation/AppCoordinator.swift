//
//  AppCoordinator.swift
//  RickAndMortyApp
//
//  Created by Артём Коваленко on 26.11.2026.
//

import SwiftUI

protocol AppCoordinatorProtocol {
    var selectedTab: AppTab { get set }
    
    func push(_ route: AppRoute)
    func pop()
    func popToRoot()
}

@Observable @MainActor
final class AppCoordinator: AppCoordinatorProtocol {
    
    var selectedTab: AppTab = .characters
    var charactersPath: NavigationPath = NavigationPath()
    var locationsPath: NavigationPath = NavigationPath()
    var episodesPath: NavigationPath = NavigationPath()
    
    private var currentPath: NavigationPath {
        get {
            switch selectedTab {
            case .characters: charactersPath
            case .locations: locationsPath
            case .episodes: episodesPath
            }
        }
        set {
            switch selectedTab {
            case .characters:
                charactersPath = newValue
            case .locations:
                locationsPath = newValue
            case .episodes:
                episodesPath = newValue
            }
        }
    }
    
    func push(_ route: AppRoute) {
        currentPath.append(route)
    }
    
    func pop() {
        guard !currentPath.isEmpty else { return }
        currentPath.removeLast()
    }
    
    func popToRoot() {
        currentPath = NavigationPath()
    }
    
}
