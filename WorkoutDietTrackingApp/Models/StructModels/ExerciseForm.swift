//
//  ExerxiseForm.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 20/01/26.
//

import Foundation

struct ExerciseForm: Identifiable{
        let id = UUID()
        var exercise: String = ""
        var repetitions: String = ""
        var duration: String = ""
}
