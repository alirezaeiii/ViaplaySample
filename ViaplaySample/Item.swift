//
//  Item.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
