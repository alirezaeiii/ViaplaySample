//
//  DashboardRepository.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation
import SwiftData

class DashboardRepository: RepositoryProtocol {
    typealias T = [Link]
    typealias QueryType = Void
    typealias FetchType = Void
    
    private let modelContext: ModelContextProtocol
    private let networkService: NetworkServiceProtocol

    init(
        networkService: NetworkServiceProtocol,
        modelContext: ModelContextProtocol
    ) {
        self.modelContext = modelContext
        self.networkService = networkService
    }
    
    func fetch(_: Void) -> [Link]? {
        do {
            let descriptor = FetchDescriptor<LinkEntity>()
            let entities = try modelContext.fetch(descriptor)
            return entities.map { Link(from: $0) }
        } catch {
            print("Fetch failed: \(error)")
            return []
        }
    }
    
    func update(_: Void) async throws {
        let request: ViaplayRequest = ViaplayRequest(path: .dashboard)

        let dashboard: DashboardResponse = try await networkService.perform(
            request: request
        )
        
        try persist(dashboard.links.sections)
    }
    
    @MainActor
    private func persist(_ links: [LinkResponse]) throws {
        try deleteAll()

        for LinkDTO in links {
            let link = Link(from: LinkDTO)
            try append(link: link)
        }

        try modelContext.save()
    }
    
    @MainActor
    private func append(link: Link) throws {
        let entity = LinkEntity(from: link)
        modelContext.insert(entity)
    }

    @MainActor
    private func deleteAll() throws {
        try modelContext.deleteAll(model: LinkEntity.self)
    }
}
