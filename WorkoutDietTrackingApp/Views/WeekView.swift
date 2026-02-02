//
//  WorkoutWeekView.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import SwiftUI

struct WeekView: View {

    let identity:String
    let totalWeeks = 4
    let weeks = generateFourWeeks()
    var body: some View {
        NavigationStack{
            List {
                ForEach(weeks) { week in
                    Section(week.title) {
                        ForEach(week.days) { day in
                            NavigationLink {
                                destinationView(for: day.date)
                            } label: {
                                Text("\(day.title) - \(day.date.formatted(date: .abbreviated, time: .omitted))")
                            }
                        }
                    }
                }
            }
            .navigationTitle("4 Week Planner")
        }
    }
    @ViewBuilder
    func destinationView(for date: Date) -> some View {
        if identity == "workout" {
            Workout(selectedDay: date)
        } else {
            Diet(selectedDay: date)
        }
    }
}


