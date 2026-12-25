//
//  MockNetworkService.swift
//  ViaplaySampleTests
//
//  Created by Ali on 12/25/26.
//

import Foundation
@testable import ViaplaySample

final class MockNetworkService: NetworkServiceProtocol {
    var mockData: Data?
    var mockError: Error?
    
    func perform<T: Decodable>(request: RequestProtocol) async throws -> T {
        let data = try await perform(request: request)
        return try getParsedResult(data: data)
    }
    
    func perform<T: Decodable>(url: URL) async throws -> T {
        let data = try await perform(urlRequest: URLRequest(url: url))
        return try getParsedResult(data: data)
    }
    
    private func perform(request: RequestProtocol) async throws -> Data {
        return try await perform()
    }
    
    private func perform(urlRequest: URLRequest) async throws -> Data {
        return try await perform()
    }
    
    private func perform() async throws -> Data {
        if let error = mockError {
            throw error
        }
        guard let data = mockData else {
            throw NSError(domain: "MockNetworkServiceError", code: 1, userInfo: [NSLocalizedDescriptionKey: "No mock data provided"])
        }
        return data
    }
    
    private func getParsedResult<T: Decodable>(data: Data) throws -> T {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let result = try decoder.decode(T.self, from: data)
        return result
    }
}
