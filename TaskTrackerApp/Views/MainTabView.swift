//
//  MainTabView.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/30/25.
//

import SwiftUI
import SwiftData

struct MainTabView: View {
    @Environment(\.modelContext) private var context

    var body: some View {
        let viewModel = TaskViewModel(context: context)

        TabView {
            HomeView(viewModel: viewModel)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }

            CalendarView(viewModel: viewModel)
                .tabItem {
                    Image(systemName: "calendar")
                    Text("Calendar")
                }

            AchievementsView(viewModel: viewModel)
                .tabItem {
                    Image(systemName: "trophy.fill")
                    Text("Achievements")
                }

            SettingsView()
                .tabItem {
                    Image(systemName: "gearshape.fill")
                    Text("Settings")
                }
        }
        .accentColor(.blue)
    }
}

