//
//  LifeAreaDetailView.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 06.12.2026.
//

import SwiftUI

struct LifeAreaDetailView: View {
    
    let lifeArea: LifeAreas
    
    @State private var selectedPlanningItem: PlanningItems?
    
    var body: some View {
        ContentUnavailableView(
            "Здесь пока пусто",
            systemImage: lifeArea.iconName,
            description: Text("Коснитесь кнопки с плюсом, чтобы добавить цель, проект или задачу")
        )
        .navigationTitle(lifeArea.rawValue)
        .toolbar {
            ToolbarItem {
                PlanningItemMenu(selectedItem: $selectedPlanningItem)
            }
        }
        .sheet(item: $selectedPlanningItem) { item in
            NavigationStack {
                switch item {
                case .goal: GoalDetailView(lifeArea: lifeArea)
                case .project: EmptyView()
                case .task: EmptyView()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        LifeAreaDetailView(lifeArea: .bio)
    }
}
