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
    
    var title = ""
    var lifeAreaKey = ""
    var sortOrder = 0
    
    init(title: String, lifeAreaKey: String, sortOrder: Int) {
        self.title = title
        self.lifeAreaKey = lifeAreaKey
        self.sortOrder = sortOrder
    }
}
