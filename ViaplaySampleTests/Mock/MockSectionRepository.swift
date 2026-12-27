//
//  MockSectionRepository.swift
//  ViaplaySampleTests
//
//  Created by Ali on 12/25/26.
//

import Foundation
@testable import ViaplaySample

final class MockSectionRepository: SectionRepositoryProtocol {
    
    typealias T = Section
    typealias QueryType = String
    typealias FetchType = String

    var mockData: Section?
    var shouldThrowError = false

    func fetch(_ queryType: String) -> Section? {
        return mockData
    }

    func update(_ fetchType: String) async throws {
        if shouldThrowError {
            throw NSError(
                domain: "TestError",
                code: 400,
                userInfo: [
                    NSLocalizedDescriptionKey: "Bad Request"
                ]
            )
        }
    }
}
