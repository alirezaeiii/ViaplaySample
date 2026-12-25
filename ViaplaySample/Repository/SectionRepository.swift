//
//  SectionRepository.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation
import SwiftData

class SectionRepository: RepositoryProtocol {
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
        let section = Section(from: sectionDTO)
        try delete(section: section)
        try append(section: section)
        try modelContext.save()
    }
    
    @MainActor
    private func append(section: Section) throws {
        let entity = SectionEntity(from: section)
        modelContext.insert(entity)
    }
    
    @MainActor
    private func delete(section: Section) throws {
        let id = section.id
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
