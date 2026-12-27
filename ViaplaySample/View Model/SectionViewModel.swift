//
//  SectionViewModel.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

class SectionViewModel: BaseViewModel<Section, String, String> {
    
    init(repository: some SectionRepositoryProtocol) {
        super.init(repository: repository)
    }
}
