//
//  MockModelContext.swift
//  ViaplaySampleTests
//
//  Created by Ali on 12/25/26.
//

import Foundation
import SwiftData
@testable import ViaplaySample

class MockModelContext<T: PersistentModel>: ModelContextProtocol {

    var storage: [T] = []

    func fetch<U>(_ fetchDescriptor: FetchDescriptor<U>) throws -> [U] {
        return storage as! [U]
    }

    func insert<U>(_ entity: U) {
        storage.append(entity as! T)
    }

    func save() throws {
        // No-op for mock
    }

    func delete<U>(_ model: U) where U: PersistentModel {
        guard let entity = model as? T else { return }
        storage.removeAll { $0 === entity }
    }

    func deleteAll<U>(model: U.Type) throws {
        storage.removeAll()
    }
}
