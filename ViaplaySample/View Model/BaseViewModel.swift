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

    @ObservationIgnored
    private var cacheDates: [String: Date] = [:]

    @ObservationIgnored
    private let cacheDuration: TimeInterval = 60

    private(set) var viewState: ViewState = .loading
    private(set) var isRefreshing = false
    private(set) var warning: String?
    private(set) var data: T?

    init(repository: any RepositoryProtocol<T, QueryType, FetchType>) {
        self.repository = repository
    }

    func load(
        _ queryType: QueryType = (),
        _ fetchType: FetchType = (),
        cacheKey: String
    ) async {

        if isCacheValid(for: cacheKey) {
            data = repository.fetch(queryType)
            viewState = .completed
            return
        }

        viewState = .loading

        let cachedItems = repository.fetch(queryType)

        if cachedItems == nil ||
            (cachedItems as? [Any])?.isEmpty == true {

            do {
                try await update(queryType, fetchType, cacheKey: cacheKey)
            } catch {
                viewState = .failure(error: error)
            }

        } else {
            data = cachedItems
            viewState = .completed
            await refresh(queryType, fetchType, cacheKey: cacheKey)
        }
    }

    func refresh(
        _ queryType: QueryType = (),
        _ fetchType: FetchType = (),
        cacheKey: String,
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
            try await update(queryType, fetchType, cacheKey: cacheKey)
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
        _ fetchType: FetchType,
        cacheKey: String
    ) async throws {

        try await repository.update(fetchType)

        data = repository.fetch(queryType)
        viewState = .completed

        // Cache timestamp updated only after successful refresh.
        cacheDates[cacheKey] = Date()
    }

    private func isCacheValid(for key: String) -> Bool {
        guard let lastRefresh = cacheDates[key] else {
            return false
        }

        return Date().timeIntervalSince(lastRefresh) < cacheDuration
    }
}
