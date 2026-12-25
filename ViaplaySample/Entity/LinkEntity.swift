//
//  LinkEntity.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation
import SwiftData

@Model
class LinkEntity {
    @Attribute(.unique) var id: String
    var title: String
    var href: String
    
    init(id: String, title: String, href: String) {
        self.id = id
        self.title = title
        self.href = href
    }
}

extension LinkEntity {
    convenience init(from link: Link) {
        self.init(
            id: link.id,
            title: link.title,
            href: link.href,
        )
    }
}

extension LinkEntity {
    convenience init(from linkDTO: LinkResponse) {
        self.init(
            id: linkDTO.id,
            title: linkDTO.title,
            href: linkDTO.href,
        )
    }
}
