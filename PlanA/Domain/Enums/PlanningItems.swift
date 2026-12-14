//
//  PlanningItems.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 13.12.2026.
//

enum PlanningItems: String, CaseIterable, Identifiable {
    
    case goal = "Цель"
    case project = "Проект"
    case task = "Задача"
    
    var iconName: String {
        switch self {
        case .goal: "target"
        case .project: "folder"
        case .task: "checkmark.circle"
        }
    }
    
    var id: Self { self }
}
