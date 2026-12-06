//
//  LifeAreas.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 05.12.2026.
//

import SwiftUI

enum LifeAreas: String, CaseIterable, Identifiable, Codable {
    
    case bio = "Биологическая"
    case psycho = "Психологическая"
    case socio = "Социальная"
    case spiritual = "Духовная"
    
    var color: Color {
        switch self {
        case .bio: .mint
        case .psycho: .purple
        case .socio: .orange
        case .spiritual: .cyan
        }
    }
    
    var iconName: String {
        switch self {
        case .bio: "bolt.heart"
        case .psycho: "figure.mind.and.body"
        case .socio: "bonjour"
        case .spiritual: "safari"
        }
    }
        
    var id: Self { self }
}
