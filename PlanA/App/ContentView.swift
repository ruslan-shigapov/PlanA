//
//  ContentView.swift
//  PlanA
//
//  Created by Ruslan Shigapov on 04.12.2026.
//

import SwiftUI

struct ContentView: View {

    var body: some View {
        TabView {
            Tab("Система", systemImage: "square.grid.2x2") {
                NavigationStack {
                    LifeAreasView()
                }
            }
            Tab("Сегодня", systemImage: "calendar") {
                NavigationStack {
                    ContentUnavailableView(
                        "Мой день",
                        systemImage: "calendar",
                        description: Text("Скоро здесь появится план дня")
                    )
                }
            }
            Tab("Входящие", systemImage: "tray") {
                NavigationStack {
                    ContentUnavailableView(
                        "Входящие",
                        systemImage: "tray",
                        description: Text("Здесь будут неразобранные задачи")
                    )
                }
            }
        }
    }
}
