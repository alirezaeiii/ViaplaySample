//
//  DashboardResponse.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

struct DashboardResponse: Codable {
    let links: LinksResponse

    enum CodingKeys: String, CodingKey {
        case links = "_links"
    }
}
