//
//  DashboardViewModelTests.swift
//  ViaplaySampleTests
//
//  Created by Ali on 12/25/26.
//


import XCTest
@testable import ViaplaySample

@MainActor
final class DashboardViewModelTests: XCTestCase {

    var viewModel: DashboardViewModel!
    var mockRepository: MockDashboardRepository!

    override func setUp() {
        super.setUp()

        mockRepository = MockDashboardRepository()
        viewModel = DashboardViewModel(repository: mockRepository)
    }

    override func tearDown() {
        mockRepository = nil
        viewModel = nil

        super.tearDown()
    }

    func testLoadWithExistingData() async {
        // Arrange
        let link = Link(id: "1", title: "title", href: "https://example.com")
        mockRepository.mockData = [link]

        XCTAssertEqual(viewModel.viewState, .loading)

        // Act
        await viewModel.load((), ())

        // Assert
        XCTAssertEqual(viewModel.viewState, .completed)
        XCTAssertEqual(viewModel.data?.count, 1)
        XCTAssertEqual(viewModel.data?.first?.href, link.href)
    }

    func testLoadWithNetworkFailure() async {
        // Arrange
        mockRepository.shouldThrowError = true

        XCTAssertEqual(viewModel.viewState, .loading)

        // Act
        await viewModel.load((), ())

        // Assert
        if case .failure = viewModel.viewState {
            XCTAssertTrue(true)
        } else {
            XCTFail("Expected failure state")
        }
    }

    func testRefresh() async {
        // Arrange
        let link = Link(id: "1", title: "title", href: "https://example.com")
        mockRepository.mockData = [link]

        XCTAssertEqual(viewModel.viewState, .loading)

        // Act
        await viewModel.refresh((), (), showIndicator: false)

        // Assert
        XCTAssertEqual(viewModel.viewState, .completed)
        XCTAssertEqual(viewModel.data?.count, 1)
        XCTAssertEqual(viewModel.data?.first?.href, link.href)
    }
}

