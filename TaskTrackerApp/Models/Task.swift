//
//  Task.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/18/25.
//

import Foundation
import SwiftData
import SwiftUI

@Model
final class Task {
    var id: UUID
    var name: String
    var details: String? 
    var category: String
    private var colorName: String
    var priority: String
    var dueDate: Date
    var status: String

    var color: Color {
        switch colorName {
        case "red": return .red
        case "green": return .green
        case "orange": return .orange
        case "purple": return .purple
        default: return .blue
        }
    }

    init(
        name: String,
        details: String? = nil,
        category: String,
        color: Color = .blue,
        priority: TaskPriority = .medium,
        dueDate: Date,
        status: TaskStatus = .pending
    ) {
        self.id = UUID()
        self.name = name
        self.details = details
        self.category = category
        self.priority = priority.rawValue
        self.dueDate = dueDate
        self.status = status.rawValue

        switch color {
        case .red: self.colorName = "red"
        case .green: self.colorName = "green"
        case .orange: self.colorName = "orange"
        case .purple: self.colorName = "purple"
        default: self.colorName = "blue"
        }
    }
}

