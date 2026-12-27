//
//  MockDashboardRepository.swift
//  ViaplaySampleTests
//
//  Created by Ali on 12/25/26.
//

import Foundation
@testable import ViaplaySample

final class MockDashboardRepository: DashboardRepositoryProtocol {

    typealias T = [Link]
    typealias QueryType = Void
    typealias FetchType = Void

    var mockData: [Link] = []
    var shouldThrowError = false

    func fetch(_ queryType: Void) -> [Link]? {
        return mockData
    }

    func update(_ fetchType: Void) async throws {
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
