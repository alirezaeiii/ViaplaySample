//
//  GithubRequest.swift
//  CachingSwiftData
//
//  Created by Ali on 11/29/24.
//

import Foundation

protocol RequestProtocol {
    var httpMethod: HTTPMethod { get }
    var url: URL? { get }
    func request() throws -> URLRequest
}

struct ViaplayRequest: RequestProtocol {
    let httpMethod: HTTPMethod = .GET
    let url: URL?
    
    init(path: ViaplayEndpoint.Paths) {
        let endpoint = ViaplayEndpoint.viaplay(path: path)
        self.url = DefaultURLFactory.createURL(from: endpoint)
    }

    func request() throws -> URLRequest {
        guard let url else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = httpMethod.rawValue
        request.cachePolicy = .returnCacheDataElseLoad
        return request
    }
}
