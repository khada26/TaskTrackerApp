//
//  TaskTrackerAppApp.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI
import SwiftData

@main
struct TaskTrackerAppApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .modelContainer(for: Task.self)
        }
    }
}
