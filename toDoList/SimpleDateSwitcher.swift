//
//  CalenderButton.swift
//  toDoList
//
//  Created by Ali Sabry on 11/02/2026.
//

import SwiftUI

struct SimpleDateSwitcher: View {
    @State private var selectedDate = Date()
    
    var body: some View {
        Menu {
            ForEach(daysInCurrentWeek(), id: \.self) { date in
                Button(action: { selectedDate = date }) {
                    HStack {
                        Text(date, formatter: fullDateFormatter)
                        Spacer()
                        if Calendar.current.isDate(date, inSameDayAs: selectedDate) {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(selectedDate, formatter: dayFormatter)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.black.opacity(0.8))
                    
                    Text(selectedDate, formatter: dateFormatter)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Image(systemName: "chevron.down")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.gray)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
            )
        }
    }
    
    private func daysInCurrentWeek() -> [Date] {
        let calendar = Calendar.current
        let today = Date()
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today)
        let startOfWeek = calendar.date(from: components)!
        
        return (0..<7).compactMap { day in
            calendar.date(byAdding: .day, value: day, to: startOfWeek)
        }
    }
    
    private let dayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter
    }()
    
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d, yyyy"
        return formatter
    }()
    
    private let fullDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d"
        return formatter
    }()
}

#Preview {
    SimpleDateSwitcher()
}
