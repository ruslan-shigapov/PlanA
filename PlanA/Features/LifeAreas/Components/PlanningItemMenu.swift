//
//  PlanningItemMenu.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 13.12.2026.
//

import SwiftUI

struct PlanningItemMenu: View {
    
    @Binding var selectedItem: PlanningItems?
    
    var body: some View {
        Menu {
            ForEach(PlanningItems.allCases) { item in
                Button {
                    selectedItem = item
                } label: {
                    Label(item.rawValue, systemImage: item.iconName)
                }
            }
        } label: {
            Image(systemName: "plus")
        }
    }
}
