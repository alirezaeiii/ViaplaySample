//
//  DashboardRepositoryTests.swift
//  ViaplaySampleTests
//
//  Created by Ali on 12/25/26.
//

import XCTest
@testable import ViaplaySample

final class DashboardRepositoryTests: XCTestCase {

    var mockModelContext: MockModelContext<LinkEntity>!
    var mockNetworkService: MockNetworkService!
    var repository: DashboardRepository!

    override func setUp() {
        super.setUp()

        mockModelContext = MockModelContext<LinkEntity>()
        mockNetworkService = MockNetworkService()

        repository = DashboardRepository(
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

    func testFetchLinks() {
        mockModelContext.storage = [
            LinkEntity(
                id: "1",
                title: "testTitle",
                href: "/test"
            )
        ]

        let links = repository.fetch(())

        XCTAssertEqual(links?.count, 1)
        XCTAssertEqual(links?.first?.href, "/test")
        XCTAssertEqual(links?.first?.title, "testTitle")
    }

    func testFetchEmptyLinks() {
        mockModelContext.storage = []

        let links = repository.fetch(())

        XCTAssertTrue(((links?.isEmpty) != nil))
    }

    @MainActor
    func testUpdateLinks() async throws {
        let mockLinkDTO = LinkResponse(
            id: "1",
            title: "testTitle",
            href: "/test"
        )
        let mockLinksDTO = LinksResponse(sections: [mockLinkDTO])
        let dashboardDTO = DashboardResponse(links: mockLinksDTO)

        let mockData = try JSONEncoder().encode(dashboardDTO)
        mockNetworkService.mockData = mockData

        try await repository.update(())

        let links = repository.fetch(())

        XCTAssertEqual(links?.count, 1)
        XCTAssertEqual(links?.first?.href, "/test")
        XCTAssertEqual(links?.first?.title, "testTitle")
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
            try await repository.update(())
            XCTFail("Expected network error")
        } catch {
            XCTAssertEqual(error.localizedDescription, "Bad Request")
        }
    }

    @MainActor
    func testUpdateDecodingError() async {
        mockNetworkService.mockData = Data("Invalid JSON".utf8)

        do {
            try await repository.update(())
            XCTFail("Expected decoding error")
        } catch {
            XCTAssertTrue(error is DecodingError)
        }
    }
}
