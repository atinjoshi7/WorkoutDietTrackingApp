//
//  WorkoutSession.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import Foundation
import SwiftData

@Model
class WorkoutSession{
    
    var id: UUID
    var timeStamp: Date
    var exercise: String
    var repetition: Int
    var duration: Double
    
    init(timeStamp:Date, exercise: String, repetition: Int, duration: Double) {
        self.id = UUID()
        self.timeStamp = timeStamp
        self.exercise = exercise
        self.repetition = repetition
        self.duration = duration
    }
}


