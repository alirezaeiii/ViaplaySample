//
//  DashboardRepository.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation
import SwiftData

protocol RepositoryProtocol<T, QueryType, FetchType> {
    associatedtype T
    associatedtype QueryType
    associatedtype FetchType
    func fetch(_: QueryType) -> T?
    func update(_: FetchType) async throws
}

protocol DashboardRepositoryProtocol:
    RepositoryProtocol<[Link], Void, Void> {}

protocol SectionRepositoryProtocol:
    RepositoryProtocol<Section, String, String> {}
