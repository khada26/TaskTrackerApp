//
//  AchievementsView.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/30/25.
//

import SwiftUI

struct AchievementsView: View {
    @ObservedObject var viewModel: TaskViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Level 1")
                                    .font(.title2)
                                    .bold()
                                Text("Productivity Hero")
                                    .foregroundColor(.white)
                            }
                            Spacer()
                            Image(systemName: "trophy.fill")
                                .font(.system(size: 36))
                                .foregroundColor(.yellow)
                        }
                        .padding(.bottom, 8)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            ProgressView(value: 750, total: 1000)
                                .progressViewStyle(LinearProgressViewStyle(tint: .blue))
                                .scaleEffect(x: 1, y: 2, anchor: .center)
                            Text("250 XP to Level 2")
                                .font(.subheadline)
                                .foregroundColor(.white)
                        }
                    }
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 15).fill(Color.blue.opacity(0.9)))
                    .foregroundColor(.white)
                    .padding(.horizontal)
                    
                    VStack(spacing: 16) {
                        HStack {
                            VStack {
                                Text("0")
                                    .font(.title2)
                                    .bold()
                                Text("Tasks Completed")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            VStack {
                                Text("0")
                                    .font(.title2)
                                    .bold()
                                Text("Day Streak")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            VStack {
                                Text("0")
                                    .font(.title2)
                                    .bold()
                                Text("Achievements")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 15).fill(Color.white).shadow(radius: 3))
                    }
                    .padding(.horizontal)
                    
                    Text("Achievements")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    VStack(spacing: 12) {
                        AchievementCard(title: "Productivity King", description: "Complete 50 tasks", unlocked: false, color: .red.opacity(0.3))
                        AchievementCard(title: "First Steps", description: "Complete your first task", unlocked: false, color: .pink.opacity(0.3))
                        AchievementCard(title: "Night Owl", description: "Complete a task after 10 PM", unlocked: false, color: .gray.opacity(0.2))
                        AchievementCard(title: "Perfect Week", description: "Complete all tasks for a week", unlocked: false, color: .pink.opacity(0.2))
                        AchievementCard(title: "Streak Master", description: "Maintain a 7-day streak", unlocked: false, color: .pink.opacity(0.3))
                    }
                    .padding(.horizontal)
                }
                .padding(.top)
            }
            .navigationTitle("Achievements")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct AchievementCard: View {
    let title: String
    let description: String
    let unlocked: Bool
    let color: Color

    var body: some View {
        HStack {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            Spacer()
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 15).fill(color))
    }
}
