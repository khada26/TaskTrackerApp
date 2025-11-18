//
//  ContentView.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context

    var body: some View {
        MainTabView()
            .environment(\.modelContext, context)
    }
}

