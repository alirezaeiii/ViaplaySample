//
//  BaseViewModel.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

@Observable
class BaseViewModel<T, QueryType, FetchType> {
    
    @ObservationIgnored
    private let repository: any RepositoryProtocol<T, QueryType, FetchType>
    
    var viewState: ViewState = .loading
    var isRefreshing = false
    var warning: String?
    var data: T?
    
    init(repository: any RepositoryProtocol<T, QueryType, FetchType>) {
        self.repository = repository
    }
    
    @MainActor
    func load(
        _ queryType: QueryType,
        _ fetchType: FetchType
    ) async {
        viewState = .loading
        let cachedItems = repository.fetch(queryType)
        if cachedItems == nil ||
            (cachedItems as? [Any])?.isEmpty == true {
            do {
                try await update(queryType, fetchType)
            } catch {
                viewState = .failure(error: error)
            }
        } else {
            data = cachedItems
            viewState = .completed
            await refresh(queryType, fetchType)
        }
    }
    
    @MainActor
    func refresh(
        _ queryType: QueryType,
        _ fetchType: FetchType,
        showIndicator: Bool = true
    ) async {
        
        if showIndicator {
            isRefreshing = true
        }
        
        clearWarning()
        
        defer {
            if showIndicator {
                isRefreshing = false
            }
        }
        
        do {
            try await update(queryType, fetchType)
        } catch {
            print(error.localizedDescription)
            warning = "Unable to refresh data. Showing cached data."
        }
    }
    
    @MainActor
    func clearWarning() {
        warning = nil
    }
    
    @MainActor
    private func update(
        _ queryType: QueryType,
        _ fetchType: FetchType
    ) async throws {
        
        try await repository.update(fetchType)
        
        data = repository.fetch(queryType)
        viewState = .completed
    }
}
