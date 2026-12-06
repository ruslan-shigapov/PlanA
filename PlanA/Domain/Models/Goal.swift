//
//  Goal.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 04.12.2026.
//

import Foundation
import SwiftData

@Model
final class Goal {
    
    var id: UUID = UUID()
    var title: String
    var lifeArea: LifeAreas
    var sortOrder: Int
    
    init(title: String, lifeArea: LifeAreas, sortOrder: Int) {
        self.title = title
        self.lifeArea = lifeArea
        self.sortOrder = sortOrder
    }
}
