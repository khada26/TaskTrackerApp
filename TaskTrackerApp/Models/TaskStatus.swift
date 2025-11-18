//
//  TaskStatus.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 10/30/25.
//

import Foundation

enum TaskStatus: String, Codable, CaseIterable {
    case pending = "Pending"
    case done = "Done"
}
