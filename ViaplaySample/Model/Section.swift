//
//  Section.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation

struct Section: Identifiable, Hashable {
    let id: String
    let title: String
    let description: String
}

extension Section {
    init(from entity: SectionEntity) {
        self.init(
            id: entity.id,
            title: entity.title,
            description: entity.descriptionStr
        )
    }
}

extension Section {
    init(from dto: SectionResponse) {
        self.init(
            id: dto.sectionId,
            title: dto.title,
            description: dto.description
        )
    }
}

extension Section {
    static var section: Section {
        .init(
            id: "1",
            title: "Movie",
            description: "Desctiption"
        )
    }
}
