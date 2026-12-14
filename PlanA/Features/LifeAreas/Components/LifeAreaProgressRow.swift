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
    
    private var normalizedProgress: Double {
        min(max(progress, 0), 1)
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.secondary.opacity(0.1))
                Capsule()
                    .fill(color)
                    .frame(width: geometry.size.width * normalizedProgress)
                LabeledContent {
                    Text("\(Int(normalizedProgress * 100))%")
                        .monospacedDigit()
                } label: {
                    Label {
                        Text(title)
                            .font(.system(size: 17))
                    } icon: {
                        Image(systemName: iconName)
                            .font(.system(size: 22))
                            .imageScale(.large)
                    }
                    .fontWeight(.medium)
                }
                .padding(.horizontal)
            }
        }
        .frame(height: 80)
    }
}
