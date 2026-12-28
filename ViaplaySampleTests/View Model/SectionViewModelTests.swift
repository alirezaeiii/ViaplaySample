//
//  SectionViewModelTests.swift
//  ViaplaySampleTests
//
//  Created by Ali on 12/25/26.
//


import XCTest
@testable import ViaplaySample

@MainActor
final class SectionViewModelTests: XCTestCase {

    var viewModel: SectionViewModel!
    var mockRepository: MockSectionRepository!

    private let sectionId = "1"

    override func setUp() {
        super.setUp()

        mockRepository = MockSectionRepository()
        viewModel = SectionViewModel(repository: mockRepository)
    }

    override func tearDown() {
        mockRepository = nil
        viewModel = nil

        super.tearDown()
    }

    func testLoadWithExistingData() async {
        // Arrange
        let section = Section(
            id: sectionId,
            title: "testTitle",
            description: "testDescription"
        )

        mockRepository.mockData = section

        XCTAssertEqual(viewModel.viewState, .loading)

        // Act
        await viewModel.load(sectionId, "1")

        // Assert
        XCTAssertEqual(viewModel.viewState, .completed)
        XCTAssertEqual(viewModel.data?.id, sectionId)
        XCTAssertEqual(viewModel.data?.title, "testTitle")
        XCTAssertEqual(viewModel.data?.description, "testDescription")
    }

    func testLoadWithNetworkFailure() async {
        // Arrange
        mockRepository.shouldThrowError = true

        XCTAssertEqual(viewModel.viewState, .loading)

        // Act
        await viewModel.load(sectionId, "1")

        // Assert
        if case .failure = viewModel.viewState {
            XCTAssertTrue(true)
        } else {
            XCTFail("Expected failure state")
        }
    }

    func testRefresh() async {
        // Arrange
        let section = Section(
            id: sectionId,
            title: "testTitle",
            description: "testDescription"
        )

        mockRepository.mockData = section

        XCTAssertEqual(viewModel.viewState, .loading)

        // Act
        await viewModel.refresh(sectionId, "1", showIndicator: false)

        // Assert
        XCTAssertEqual(viewModel.viewState, .completed)
        XCTAssertEqual(viewModel.data?.id, sectionId)
        XCTAssertEqual(viewModel.data?.title, "testTitle")
        XCTAssertEqual(viewModel.data?.description, "testDescription")
    }
}

