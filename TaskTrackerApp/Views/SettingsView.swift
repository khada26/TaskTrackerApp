//
//  SettingsView.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("pushNotifications") private var pushNotifications = false
    @AppStorage("soundEffects") private var soundEffects = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
             
                HStack {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 70, height: 70)
                        .overlay(Text("👤").font(.largeTitle))
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Andrei P. Almacen")
                            .font(.headline)
                        Text("Productivity Hero")
                            .font(.subheadline)
                            .foregroundColor(.white)
                        Text("Level 4")
                            .font(.subheadline)
                            .foregroundColor(.white)
                    }
                    Spacer()
                }
                .padding()
                .background(Color.blue)
                .cornerRadius(15)
                .foregroundColor(.white)
                
                HStack {
                    Spacer()
                    VStack {
                        Text("47")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("Tasks Done")
                            .font(.caption)
                    }
                    Spacer()
                    VStack {
                        Text("3")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("Day Streak")
                            .font(.caption)
                    }
                    Spacer()
                }
                .padding(.bottom, 10)
                
          
                SectionBox(title: "Appearance") {
                    Toggle("Dark Mode", isOn: $isDarkMode)
                        .toggleStyle(SwitchToggleStyle(tint: .blue))
                    HStack {
                        Text("Theme Color")
                        Spacer()
                        Button("Change") {
                          
                        }
                        .foregroundColor(.blue)
                    }
                }
                
         
                SectionBox(title: "Notifications") {
                    Toggle("Push Notifications", isOn: $pushNotifications)
                        .toggleStyle(SwitchToggleStyle(tint: .blue))
                }
                
           
                SectionBox(title: "Account") {
                    HStack {
                        Text("Member Since")
                        Spacer()
                        Text("September 2025")
                            .foregroundColor(.gray)
                    }
                    HStack {
                        Text("Total XP")
                        Spacer()
                        Text("2,750")
                            .foregroundColor(.gray)
                    }
                    HStack {
                        Text("Best streak")
                        Spacer()
                        Text("12 days")
                            .foregroundColor(.gray)
                    }
                    HStack {
                        Text("Favorite category")
                        Spacer()
                        Text("School")
                            .foregroundColor(.gray)
                    }
                }
                
             
                Button(action: {
                    
                }) {
                    Text("Sign Out")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(15)
                }
                .padding(.top, 10)
                
            }
            .padding()
        }
        .navigationTitle("Settings")
    }
}

struct SectionBox<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)
            content
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 2)
    }
}
