//
//  SectionRepositoryTests.swift
//  SectionRepositoryTests
//
//  Created by Ali on 12/24/26.
//

import XCTest
@testable import ViaplaySample

final class SectionRepositoryTests: XCTestCase {
    
    var mockModelContext: MockModelContext<SectionEntity>!
    var mockNetworkService: MockNetworkService!
    var repository: SectionRepository!
    
    override func setUp() {
        super.setUp()
        
        mockModelContext = MockModelContext<SectionEntity>()
        mockNetworkService = MockNetworkService()
        
        repository = SectionRepository(
            networkService: mockNetworkService,
            modelContext: mockModelContext
        )
    }
    
    override func tearDown() {
        mockModelContext = nil
        mockNetworkService = nil
        repository = nil
        
        super.tearDown()
    }
    
    func testFetchSection() throws {
        mockModelContext.storage = [
            SectionEntity(
                id: "1",
                title: "testTitle",
                description: "description"
            )
        ]
        
        let section = repository.fetch("1")
        
        XCTAssertEqual(section?.id, "1")
        XCTAssertEqual(section?.title, "testTitle")
        XCTAssertEqual(section?.description, "description")
    }
    
    func testFetchEmptySection() throws {
        mockModelContext.storage = []
        
        let section = repository.fetch("1")
        
        XCTAssertNil(section)
    }
    
    @MainActor
    func testUpdateSection() async throws {
        let mockSectionDTO = SectionResponse(
            sectionId: "1",
            title: "testTitle",
            description: "testDescription"
        )

        let mockData = try JSONEncoder().encode(mockSectionDTO)
        mockNetworkService.mockData = mockData

        try await repository.update("1")

        let section = repository.fetch("1")

        XCTAssertEqual(section?.id, "1")
        XCTAssertEqual(section?.title, "testTitle")
        XCTAssertEqual(section?.description, "testDescription")
    }

    @MainActor
    func testUpdateNetworkFailure() async {
        mockNetworkService.mockError = NSError(
            domain: "TestError",
            code: 400,
            userInfo: [
                NSLocalizedDescriptionKey: "Bad Request"
            ]
        )

        do {
            try await repository.update("1")
            XCTFail("Expected network error")
        } catch {
            XCTAssertEqual(error.localizedDescription, "Bad Request")
        }
    }

    @MainActor
    func testUpdateDecodingError() async {
        mockNetworkService.mockData = Data("Invalid JSON".utf8)

        do {
            try await repository.update("1")
            XCTFail("Expected decoding error")
        } catch {
            XCTAssertTrue(error is DecodingError)
        }
    }
}
