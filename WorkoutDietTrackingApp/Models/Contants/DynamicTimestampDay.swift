//
//  DynamicTimestampDay.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 20/01/26.
//

import Foundation

struct DayItem: Identifiable, Hashable {
let id = UUID()
let date: Date
let title: String // Mon, Tue, Wed
}


func generateCurrentWeek() -> [DayItem] {
let calendar = Calendar.current
let today = Date()


let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today))!
print(startOfWeek)

return (0..<7).map { offset in
let date = calendar.date(byAdding: .day, value: offset, to: startOfWeek)!
let formatter = DateFormatter()
formatter.dateFormat = "EEE"


return DayItem(date: date, title: formatter.string(from: date))
}
}


struct WeekItem: Identifiable {
let id = UUID()
let title: String // Week 1, Week 2...
let days: [DayItem]
}

func generateFourWeeks() -> [WeekItem] {
let calendar = Calendar.current
let today = Date()


// Start from beginning of this week (Monday)
let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today))!


var weeks: [WeekItem] = []


for weekOffset in 0..<4 {
let weekStart = calendar.date(byAdding: .weekOfYear, value: weekOffset, to: startOfWeek)!


let days: [DayItem] = (0..<7).map { dayOffset in
let date = calendar.date(byAdding: .day, value: dayOffset, to: weekStart)!
let formatter = DateFormatter()
formatter.dateFormat = "EEE"


return DayItem(
date: date,
title: formatter.string(from: date)
)
}


weeks.append(WeekItem(title: "Week \(weekOffset + 1)", days: days))
}


return weeks
}


extension Date {
    
    func startOfDay() -> Date {
        Calendar.current.startOfDay(for: self)
    }
    func weekdayString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        
        return formatter.string(from: self)
    }
    func endOfDay() -> Date {
        Calendar.current.date(byAdding: .day, value: 1, to: startOfDay())!
    }
}
