//
//  SectionEntity.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import Foundation
import SwiftData

@Model
class SectionEntity {
    @Attribute(.unique) var id: String
    var title: String
    var descriptionStr: String
    
    init(id: String, title: String, description: String) {
        self.id = id
        self.title = title
        self.descriptionStr = description
    }
}

extension SectionEntity {
    convenience init(from section: Section) {
        self.init(
            id: section.id,
            title: section.title,
            description: section.description,
        )
    }
}

extension SectionEntity {
    convenience init(from sectionDTO: SectionResponse) {
        self.init(
            id: sectionDTO.sectionId,
            title: sectionDTO.title,
            description: sectionDTO.description,
        )
    }
}
