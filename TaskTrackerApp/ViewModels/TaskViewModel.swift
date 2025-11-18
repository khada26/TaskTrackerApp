//
//  TaskViewModel.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/18/25.
//

import Foundation
import SwiftData
import SwiftUI

@MainActor
final class TaskViewModel: ObservableObject {
    @Published var tasks: [Task] = []
    private var context: ModelContext

    init(context: ModelContext) {
        self.context = context
        fetchTasks()
    }

    func fetchTasks() {
        let descriptor = FetchDescriptor<Task>()
        do {
            tasks = try context.fetch(descriptor)
        } catch {
            print("❌ Failed to fetch tasks: \(error)")
        }
    }

    func addTask(
        name: String,
        details: String? = nil,
        category: String,
        color: Color = .blue,
        priority: TaskPriority = .medium,
        dueDate: Date
    ) {
        let newTask = Task(
            name: name,
            details: details, // ✅ renamed to match model
            category: category,
            color: color,
            priority: priority,
            dueDate: dueDate
        )
        context.insert(newTask)
        save()
        fetchTasks()
    }

    func toggleStatus(for task: Task) {
        if task.status == TaskStatus.pending.rawValue {
            task.status = TaskStatus.done.rawValue
        } else {
            task.status = TaskStatus.pending.rawValue
        }
        save()
        fetchTasks()
    }

    func removeTask(_ task: Task) {
        context.delete(task)
        save()
        fetchTasks()
    }

    private func save() {
        do {
            try context.save()
        } catch {
            print("❌ Error saving context: \(error)")
        }
    }
}
