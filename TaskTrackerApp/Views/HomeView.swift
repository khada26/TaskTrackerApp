import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: TaskViewModel
    @State private var showAddTask = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Good day!")
                            .font(.title2).bold()
                        Text("Ready to be productive today?")
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.blue)
                            .frame(height: 120)
                        
                        HStack {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Today's Progress")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text("1 of 3 tasks completed!")
                                    .foregroundColor(.white)
                                    .font(.subheadline)
                                Text("3 Day Streak!")
                                    .bold()
                                    .foregroundColor(.white)
                            }
                            Spacer()
                            ZStack {
                                Circle()
                                    .fill(Color.white.opacity(0.3))
                                    .frame(width: 60, height: 60)
                                Text("33%")
                                    .bold()
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.horizontal)
                    
                    HStack {
                        Text("Today's Tasks")
                            .font(.headline)
                        Spacer()
                        NavigationLink(destination: AllTasksView(viewModel: viewModel)) {
                            Text("View All")
                                .foregroundColor(.blue)
                                .font(.subheadline)
                        }
                    }
                    .padding(.horizontal)
                    
                    VStack(spacing: 10) {
                        ForEach(viewModel.tasks.prefix(3)) { task in
                            NavigationLink(destination: TaskDetailsView(viewModel: viewModel, task: task)) {
                                HStack {
                                    Image(systemName: task.status == .done ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(task.status == .done ? .green : .gray)
                                    
                                    Text(task.name)
                                        .strikethrough(task.status == .done, color: .black)
                                        .foregroundColor(task.status == .done ? .gray : .primary)
                                    
                                    Spacer()
                                }
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.white)
                                        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
                                )
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("TaskEase")
            .navigationBarTitleDisplayMode(.inline) 
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showAddTask = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.blue)
                    }
                }
            }
            .sheet(isPresented: $showAddTask) {
                AddTaskView(viewModel: viewModel)
            }
        }
    }
}
