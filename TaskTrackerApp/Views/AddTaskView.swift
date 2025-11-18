//
//  AddTaskView.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI

struct AddTaskView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: TaskViewModel

    @State private var name: String = ""
    @State private var details: String = ""
    @State private var category: String = "Work"
    @State private var color: Color = .blue
    @State private var priority: TaskPriority = .medium
    @State private var dueDate: Date

    let categories: [String: String] = [
        "Work": "briefcase.fill",
        "Study": "book.fill",
        "Health": "heart.fill",
        "Fun": "gamecontroller.fill",
        "Shopping": "bag.fill",
        "Travel": "airplane",
        "Finance": "dollarsign.circle.fill",
        "Personal": "person.fill"
    ]

    let colorOptions: [Color] = [.red, .blue, .brown, .green, .yellow]

    init(viewModel: TaskViewModel, selectedDate: Date = Date()) {
        self.viewModel = viewModel
        _dueDate = State(initialValue: selectedDate)
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    TextField("Task Title", text: $name)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)

                    TextField("Description (Optional)", text: $details)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)

                    Text("Category")
                        .font(.headline)
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4)) {
                        ForEach(categories.keys.sorted(), id: \.self) { cat in
                            VStack {
                                Image(systemName: categories[cat] ?? "circle")
                                    .font(.title)
                                    .padding()
                                    .background(category == cat ? Color.blue.opacity(0.2) : Color.gray.opacity(0.1))
                                    .cornerRadius(10)
                                Text(cat)
                                    .font(.caption)
                            }
                            .onTapGesture { category = cat }
                        }
                    }

                    Text("Color Tag")
                        .font(.headline)
                    HStack {
                        ForEach(colorOptions, id: \.self) { col in
                            Circle()
                                .fill(col)
                                .frame(width: 30, height: 30)
                                .overlay(
                                    Circle().stroke(Color.black, lineWidth: colorSelected(col) ? 2 : 0)
                                )
                                .onTapGesture { color = col }
                        }
                    }

                    Text("Priority")
                        .font(.headline)
                    HStack {
                        ForEach(TaskPriority.allCases, id: \.self) { level in
                            Button(level.rawValue) {
                                priority = level
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 6)
                            .background(priority == level ? Color.blue.opacity(0.2) : Color.gray.opacity(0.1))
                            .cornerRadius(8)
                        }
                    }

                    Text("Deadline")
                        .font(.headline)
                    DatePicker("Select Date", selection: $dueDate, displayedComponents: .date)
                        .datePickerStyle(.compact)

                    Button(action: saveTask) {
                        Text("Save Task")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding(.top)
                }
                .padding()
            }
            .navigationTitle("Add Task")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func colorSelected(_ col: Color) -> Bool {
        return color == col
    }

    private func saveTask() {
        guard !name.isEmpty else { return }
        viewModel.addTask(
            name: name,
            details: details.isEmpty ? nil : details,
            category: category,
            color: color,
            priority: priority,
            dueDate: dueDate
        )
        dismiss()
    }
}

