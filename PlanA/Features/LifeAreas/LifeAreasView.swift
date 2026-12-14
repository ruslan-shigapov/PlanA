//
//  LifeAreasView.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 04.12.2026.
//

import SwiftUI
import SwiftData

struct LifeAreasView: View {
    
    @Query private var goals: [Goal] // TODO: фильтровать по сферам
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(LifeAreas.allCases) { area in
                    NavigationLink {
                        LifeAreaDetailView(lifeArea: area)
                    } label: {
                        LifeAreaProgressRow(
                            color: area.color,
                            progress: 0.75, // TODO: расчитывать прогресс
                            title: area.rawValue,
                            iconName: area.iconName)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Goal.self, inMemory: true)
}
