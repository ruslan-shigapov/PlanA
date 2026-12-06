//
//  LifeAreaDetailView.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 06.12.2026.
//

import SwiftUI

struct LifeAreaDetailView: View {
    
    let lifeArea: LifeAreas
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Salam!")
                .foregroundStyle(lifeArea.color)
            Button("Add Goal") {
                
            }
        }
        .navigationTitle(lifeArea.rawValue)
    }
}

#Preview {
    LifeAreaDetailView(lifeArea: .bio)
}
