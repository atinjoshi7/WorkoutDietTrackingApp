//
//  WorkOutListView.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 20/01/26.
//

import SwiftUI
import SwiftData

struct WorkoutListView: View {

    let selectedDate: Date
    @Query private var sessions: [WorkoutSession]

    init(selectedDate: Date) {
        self.selectedDate = selectedDate

        let startOfDay = Calendar.current.startOfDay(for: selectedDate)
        let endOfDay = Calendar.current.date(byAdding: .day, value: 1, to: startOfDay)!

        _sessions = Query(filter: #Predicate<WorkoutSession> { session in
            (session.timeStamp as Date) >= startOfDay &&
                (session.timeStamp as Date) < endOfDay
        })
    }

    var body: some View {
        List(sessions) { session in
            VStack(alignment: .leading) {
                Text(session.exercise)
                Text("Reps: \(session.repetition)")
                    .font(.caption)
            }
        }
    }
}
