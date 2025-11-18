//
//  TaskModel.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 10/30/25.
//

import Foundation
import SwiftData

@Model
class TaskModel {
    var id: UUID
    var name: String
    var date: Date
    var isCompleted: Bool
    
    init(id: UUID = UUID(), name: String, date: Date = Date(), isCompleted: Bool = false) {
        self.id = id
        self.name = name
        self.date = date
        self.isCompleted = isCompleted
    }
}
