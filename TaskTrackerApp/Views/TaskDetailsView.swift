//
//  TaskDetailsView.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/30/25.
//

import SwiftUI

struct TaskDetailsView: View {
    @ObservedObject var viewModel: TaskViewModel
    var task: Task

    @Environment(\.dismiss) var dismiss
    @State private var showEdit = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // MAIN SECTION (Header + Description)
                VStack(alignment: .leading, spacing: 10) {
                    headerView
                    Divider()
                    descriptionSection
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.3))
                )

                // MARK: - Status Button
                Button(action: {
                    viewModel.toggleStatus(for: task)
                    dismiss()
                }) {
                    Text(task.status == .done ? "Mark as Pending" : "Mark as Complete")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(task.status == .done ? Color.orange : Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }

                // MARK: - Edit / Delete Buttons
                HStack(spacing: 16) {

                    Button(action: { showEdit = true }) {
                        Text("Edit Task")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.black)
                            )
                    }

                    Button(role: .destructive, action: {
                        viewModel.removeTask(task)
                        dismiss()
                    }) {
                        Text("Delete")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.black)
                            )
                    }
                }

                // MARK: - Stats
                statsSection
            }
            .padding()
        }
        .navigationTitle("Task Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { showEdit = true }) {
                    Image(systemName: "pencil")
                }
            }
        }
        .sheet(isPresented: $showEdit) {
            AddTaskView(viewModel: viewModel, selectedDate: task.dueDate)
        }
    }
}

extension TaskDetailsView {

    // MARK: - Header
    var headerView: some View {
        HStack(alignment: .top, spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 60, height: 60)

            VStack(alignment: .leading, spacing: 4) {
                Text(task.name)
                    .font(.title2)
                    .fontWeight(.bold)

                HStack {
                    Text(task.category.lowercased())
                        .foregroundColor(.blue)

                    Text(task.priority.rawValue.capitalized + " Priority")
                        .foregroundColor(.secondary)
                }
                .font(.subheadline)
            }
        }
    }

    // MARK: - Description Section
    var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 6) {

            Text("Description")
                .font(.headline)

            Text(task.description ?? "No description provided")
                .foregroundColor(.secondary)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)

            Text("Due Date")
                .font(.headline)

            Text(task.dueDate, style: .date)
                .foregroundColor(.secondary)
        }
    }

    // MARK: - Stats Section
    var statsSection: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("Task Stats")
                .font(.headline)

            HStack {
                VStack {
                    Text("4")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("Days Active")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                VStack {
                    Text("4")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("Times Edited")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.3))
            )
        }
    }
}
