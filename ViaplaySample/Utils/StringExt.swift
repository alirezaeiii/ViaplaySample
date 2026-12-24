//
//  StringExt.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

extension String {
    func cleanHref() -> String {
        replacingOccurrences(of: "{?productsPerPage}", with: "")
    }
}
