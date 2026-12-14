//
//  GoalDetailView.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 13.12.2026.
//

import SwiftUI

struct GoalDetailView: View {
    
    @State private var title: String = ""
       
    let lifeArea: LifeAreas
    
    var body: some View {
        Form {
            TextField("Название", text: $title)
        }
        .navigationTitle("Цель")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button(role: .confirm) {
                    // TODO: ебануть CRUD, а вариант кнопки оставить таким?
                } label: {
                    Image(systemName: "checkmark")
                }
                .disabled(true) // TODO: условие...
            }
        }
    }
}

#Preview {
    NavigationStack {
        GoalDetailView(lifeArea: .bio)
    }
}
