//
//  WorkoutViewModel.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import Foundation
import Combine
import SwiftData

//@Observable
//class WorkoutViewModel{
//    
//    func saveWorkout(context: ModelContext,timeStamp:Date,exercise:String,repetitions:Int,duration:Double){
//        let object = WorkoutSession(timeStamp: timeStamp, exercise: exercise, repetition: repetitions, duration: duration)
//        context.insert(object)
//        try? context.save()
//    }
//}


@Observable
class WorkoutViewModel {

    var forms: [ExerciseForm] = [ExerciseForm()]

    // Load from SwiftData into UI forms
    func load(from sessions: [WorkoutSession]) {
        forms = sessions.map {
            ExerciseForm(
                exercise: $0.exercise,
                repetitions: String($0.repetition),
                duration: String($0.duration)
            )
        }

        if forms.isEmpty {
            forms = [ExerciseForm()]
        }
    }

    func addExercise() {
        forms.append(ExerciseForm())
    }

    func saveAll(
        selectedDate: Date,
        existingSessions: [WorkoutSession],
        context: ModelContext
    ) {

        // Remove old entries for that day
        for session in existingSessions {
            context.delete(session)
        }

        // Save new ones
        for form in forms {
            guard
                !form.exercise.isEmpty,
                let reps = Int(form.repetitions),
                let dur = Double(form.duration)
            else { continue }

            let entry = WorkoutSession(
                timeStamp: selectedDate,
                exercise: form.exercise,
                repetition: reps,
                duration: dur
            )

            context.insert(entry)
        }

        try? context.save()
    }
}
