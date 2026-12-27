//
//  SectionRepository.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation
import SwiftData

class SectionRepository: SectionRepositoryProtocol {
    typealias T = Section
    typealias QueryType = String
    typealias FetchType = String
    
    private let modelContext: ModelContextProtocol
    private let networkService: NetworkServiceProtocol
    
    init(
        networkService: NetworkServiceProtocol,
        modelContext: ModelContextProtocol
    ) {
        self.modelContext = modelContext
        self.networkService = networkService
    }
    
    func fetch(_ id: String) -> Section? {
        do {
            let predicate = #Predicate<SectionEntity> {
                $0.id == id
            }
            var descriptor = FetchDescriptor<SectionEntity>(
                predicate: predicate
            )
            descriptor.fetchLimit = 1
            guard let entity = try modelContext.fetch(descriptor).first else {
                return nil
            }
            return Section(from: entity)
        } catch {
            print("Fetch failed: \(error)")
            return nil
        }
    }
    
    func update(_ url: String) async throws {
        guard let url = URL(string: url) else {
            throw URLError(.badURL)
        }
        
        let response: SectionResponse = try await networkService.perform(url: url)
        
        try persist(response)
    }
    
    @MainActor
    private func persist(_ sectionDTO: SectionResponse) throws {
        let entity = SectionEntity(from: sectionDTO)
        try delete(entity)
        try append(entity)
        try modelContext.save()
    }
    
    @MainActor
    private func append(_ sectionEntity: SectionEntity) throws {
        modelContext.insert(sectionEntity)
    }
    
    @MainActor
    private func delete(_ sectionEntity: SectionEntity) throws {
        let id = sectionEntity.id
        let predicate = #Predicate<SectionEntity> {
            $0.id == id
        }
        var descriptor = FetchDescriptor<SectionEntity>(
            predicate: predicate
        )
        descriptor.fetchLimit = 1
        let entities = try modelContext.fetch(descriptor)
        for entity in entities {
            modelContext.delete(entity)
        }
    }
}
