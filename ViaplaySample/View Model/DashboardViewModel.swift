//
//  DashboardViewModel.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

class DashboardViewModel: BaseViewModel<[Link], Void, Void> {

    init(repository: some DashboardRepositoryProtocol) {
        super.init(repository: repository)
    }
}
