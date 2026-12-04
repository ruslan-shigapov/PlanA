//
//  Item.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 04.12.2026.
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
