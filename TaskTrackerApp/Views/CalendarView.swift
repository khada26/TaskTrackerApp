//
//  CalendarView.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI

struct CalendarView: View {
    @ObservedObject var viewModel: TaskViewModel
    @State private var selectedDate = Date()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                DatePicker(
                    "Select a date",
                    selection: $selectedDate,
                    displayedComponents: [.date]
                )
                .datePickerStyle(.graphical)
                .padding()

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Today")
                            .font(.headline)
                        Spacer()
                        Text("\(tasksForSelectedDate.count) tasks")
                            .foregroundColor(.gray)
                            .font(.subheadline)
                    }

                    if tasksForSelectedDate.isEmpty {
                        Text("No tasks scheduled for this day")
                            .foregroundColor(.gray)
                            .padding(.top, 4)
                    } else {
                        ForEach(tasksForSelectedDate) { task in
                            NavigationLink(destination: TaskDetailsView(viewModel: viewModel, task: task)) {
                                TaskCard(task: task)
                            }
                        }
                    }
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 15).fill(Color.white).shadow(radius: 3))
                .padding(.horizontal)

                HStack {
                    VStack {
                        Text("\(viewModel.tasks.count)")
                            .font(.title)
                            .bold()
                        Text("Total Tasks")
                            .foregroundColor(.white)
                            .font(.subheadline)
                    }
                    Spacer()
                    VStack {
                        Text("\(viewModel.tasks.filter { $0.status == .done }.count)")
                            .font(.title)
                            .bold()
                        Text("Completed")
                            .foregroundColor(.white)
                            .font(.subheadline)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(RoundedRectangle(cornerRadius: 15).fill(Color.blue))
                .foregroundColor(.white)
                .padding(.horizontal)

                Spacer()
            }
            .navigationTitle("Calendar")
        }
    }

    private var tasksForSelectedDate: [Task] {
        viewModel.tasks.filter { Calendar.current.isDate($0.dueDate, inSameDayAs: selectedDate) }
    }
}

