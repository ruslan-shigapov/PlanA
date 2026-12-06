//
//  LifeAreasView.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 04.12.2026.
//

import SwiftUI

struct LifeAreasView: View {
    
    // TODO: тут свойство, которое из базы раскидывает по сферам данные
    
    var body: some View {
        ScrollView {
            ForEach(LifeAreas.allCases) { area in
                NavigationLink {
                    LifeAreaDetailView(lifeArea: area)
                } label: {
                    LifeAreaProgressRow(
                        color: area.color,
                        progress: calculateProgress(),
                        title: area.rawValue,
                        iconName: area.iconName)
                }
                .buttonStyle(.plain)
            }
            .padding()
        }
        .navigationTitle("Сферы жизни")
    }
    
    // TODO: докрутить метод, когда можно будет создавать цели
    private func calculateProgress() -> Double { 0.75 }
}

#Preview {
    ContentView()
}
