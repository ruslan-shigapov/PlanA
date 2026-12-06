//
//  LifeAreaProgressRow.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 06.12.2026.
//

import SwiftUI

struct LifeAreaProgressRow: View {
    
    let color: Color
    let progress: Double
    let title: String
    let iconName: String
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.black.opacity(0.1))
                Capsule()
                    .fill(color)
                    .frame(width: calculateWidth(for: geometry))
                LabeledContent {
                    Text("\(Int(progress * 100))%")
                        .monospacedDigit()
                } label: {
                    Label {
                        Text(title)
                    } icon: {
                        Image(systemName: iconName)
                            .font(.system(size: 20))
                            .imageScale(.large)
                    }
                    .fontWeight(.medium)
                }
                .padding(.horizontal)
            }
        }
        .frame(height: 80)
    }
    
    private func calculateWidth(for geometry: GeometryProxy) -> Double {
        geometry.size.width * min(max(progress, 0), 1)
    }
}
