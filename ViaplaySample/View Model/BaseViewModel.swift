//
//  BaseViewModel.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

@Observable
@MainActor
class BaseViewModel<T, QueryType, FetchType> {
    
    @ObservationIgnored
    private let repository: any RepositoryProtocol<T, QueryType, FetchType>
    
    private(set) var viewState: ViewState = .loading
    private(set) var isRefreshing = false
    private(set) var warning: String?
    private(set) var data: T?
    
    init(repository: any RepositoryProtocol<T, QueryType, FetchType>) {
        self.repository = repository
    }
    
    func load(
        _ queryType: QueryType = (),
        _ fetchType: FetchType = ()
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
    
    func refresh(
        _ queryType: QueryType = (),
        _ fetchType: FetchType = (),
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
    
    func clearWarning() {
        warning = nil
    }
    
    private func update(
        _ queryType: QueryType,
        _ fetchType: FetchType
    ) async throws {
        
        try await repository.update(fetchType)
        
        data = repository.fetch(queryType)
        viewState = .completed
    }
}
