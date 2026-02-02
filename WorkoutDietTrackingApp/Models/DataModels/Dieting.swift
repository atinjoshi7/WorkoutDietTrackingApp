//
//  Dieting.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import Foundation
import SwiftData

@Model
class DietEntry {
    var timeStamp: Date        // when the user ate
    var food: String           // what they ate
    
    init(timeStamp: Date, food: String) {
        self.timeStamp = timeStamp
        self.food = food
    }
}


