//
//  Link.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

struct Link: Identifiable, Hashable {
    let id: String
    let title: String
    let href: String
}

extension Link {
    init(from entity: LinkEntity) {
        self.init(
            id: entity.id,
            title: entity.title,
            href: entity.href
        )
    }
}

extension Link {
    init(from dto: LinkResponse) {
        self.init(
            id: dto.id,
            title: dto.title,
            href: dto.href
        )
    }
}

extension Link {
    var cleanHref: String {
        href.cleanHref()
    }
}

extension Link {
    static var link: Link {
        .init(
            id: "1",
            title: "Movie",
            href: "https://avatars.githubusercontent.com/u/2465559?v=4"
        )
    }
}
