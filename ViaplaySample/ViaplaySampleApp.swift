//
//  ViaplaySampleApp.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import SwiftUI
import SwiftData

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
        do {
            let container = try ModelContainer(
                for: SectionEntity.self,
                LinkEntity.self
            )
            
            modelContainer = container
            
            let networkService = NetworkService()
            let context = container.mainContext
            
            let dashboardRepository = DashboardRepository(
                networkService: networkService,
                modelContext: context
            )
            
            let sectionRepository = SectionRepository(
                networkService: networkService,
                modelContext: context
            )
            
            _dashboardViewModel = State(
                initialValue: DashboardViewModel(
                    repository: dashboardRepository
                )
            )
            
            _sectionViewModel = State(
                initialValue: SectionViewModel(
                    repository: sectionRepository
                )
            )
            
        } catch {
            fatalError("Failed to initialize SwiftData: \(error)")
        }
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

