//
//  ViaplaySampleApp.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import SwiftUI
import SwiftData
import Swinject

enum NavigationPath: Hashable {
    case dashboard
    case section(link: Link)
}

@main
struct MyApp: App {
    
    private let modelContainer: ModelContainer
    
    @State private var navigationPaths = [NavigationPath]()
    
    @State private var dashboardViewModel: DashboardViewModel
    @State private var sectionViewModel: SectionViewModel
    
    init() {
        let resolver = DependencyContainer.shared.container
        
        modelContainer = resolver.resolve(
            ModelContainer.self
        )!
        
        _dashboardViewModel = State(
            initialValue: resolver.resolve(DashboardViewModel.self)!
        )
        
        _sectionViewModel = State(
            initialValue: resolver.resolve(SectionViewModel.self)!
        )
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $navigationPaths) {
                DashboardView(navigationPath: $navigationPaths)
                    .environment(dashboardViewModel)
                    .navigationDestination(for: NavigationPath.self) { path in
                        switch path {
                        case .dashboard:
                            DashboardView(navigationPath: $navigationPaths)
                            
                        case .section(let link):
                            SectionView(
                                link: link,
                                navigationPath: $navigationPaths
                            ).environment(sectionViewModel)
                        }
                    }.modelContainer(modelContainer)
            }
        }
    }
}

