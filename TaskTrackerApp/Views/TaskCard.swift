//
//  TaskCard.swift
//  TaskTrackerApp
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI

struct TaskCard: View {
    let task: Task
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
              
                Text(task.name)
                    .font(.headline)
                
                HStack {
              
                    Text(task.category)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    Spacer()
                    
                 
                    Text(task.dueDate, style: .date)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }
            Spacer()
            
      
            Circle()
                .fill(task.color)
                .frame(width: 14, height: 14)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.black.opacity(0.3), lineWidth: 1)
        )
    }
}
