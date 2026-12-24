//
//  Endpoint.swift
//  CachingSwiftData
//
//  Created by Ali on 11/29/24.
//

import Foundation

import Foundation

protocol Endpoint {
    typealias Host = String
    typealias Path = String
    var scheme: Scheme { get }
    var host: Host { get }
    var path: Path { get }
}

enum ViaplayEndpoint: Endpoint {
    
    case viaplay(path: ViaplayEndpoint.Paths)
    
    var scheme: Scheme {
        return .https
    }
    
    var host: Host {
        switch self {
        case .viaplay: "content.viaplay.se"
        }
    }
    
    var path: Path {
        switch self {
        case .viaplay(path: let path):
            return path.path
        }
    }
}

extension ViaplayEndpoint {
    
    enum Paths {
        case dashboard
        
        var path: String {
            switch self {
            case .dashboard: return "/ios-se"
            }
        }
    }
}
