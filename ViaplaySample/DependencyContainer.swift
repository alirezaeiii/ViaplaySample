//
//  DependencyContainer.swift
//  ViaplaySample
//
//  Created by Ali on 12/27/26.
//

import Foundation

import Swinject
import SwiftData

@MainActor
final class DependencyContainer {

    static let shared = DependencyContainer()

    let container: Container

    private init() {
        container = Container()

        registerDependencies()
    }

    private func registerDependencies() {

        // MARK: - Infrastructure

        container.register(ModelContainer.self) { _ in
            do {
                return try ModelContainer(
                    for: SectionEntity.self,
                    LinkEntity.self
                )
            } catch {
                fatalError(
                    "Failed to initialize SwiftData: \(error)"
                )
            }
        }.inObjectScope(.container)

        container.register(ModelContext.self) { resolver in
            let modelContainer = resolver.resolve(
                ModelContainer.self
            )!

            return modelContainer.mainContext
        }.inObjectScope(.container)

        container.register(
            NetworkServiceProtocol.self
        ) { _ in
            NetworkService()
        }.inObjectScope(.container)

        // MARK: - Repository

        container.register((any DashboardRepositoryProtocol).self) { resolver in
            DashboardRepository(
                networkService: resolver.resolve(NetworkServiceProtocol.self)!,
                modelContext: resolver.resolve(ModelContext.self)!
            )
        }

        container.register((any SectionRepositoryProtocol).self) { resolver in
            SectionRepository(
                networkService: resolver.resolve(NetworkServiceProtocol.self)!,
                modelContext: resolver.resolve(ModelContext.self)!
            )
        }

        // MARK: - ViewModel

        container.register(DashboardViewModel.self) { resolver in
            DashboardViewModel(
                repository: resolver.resolve((any DashboardRepositoryProtocol).self)!
            )
        }.inObjectScope(.container)
        
        container.register(SectionViewModel.self) { resolver in
            SectionViewModel(
                repository: resolver.resolve((any SectionRepositoryProtocol).self)!
            )
        }.inObjectScope(.container)
    }
}
