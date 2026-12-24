//
//  LinksReponse.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

struct LinksResponse: Codable {
    let sections: [LinkResponse]

    enum CodingKeys: String, CodingKey {
        case sections = "viaplay:sections"
    }
}
