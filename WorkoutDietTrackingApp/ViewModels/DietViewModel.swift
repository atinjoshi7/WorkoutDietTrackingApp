//
//  DietViewModel.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import Foundation
import Combine
import SwiftData

@Observable
class DietViewModel{
    var forms: [DietForm] = [DietForm()]

    func load(from sessions: [DietEntry]) {
        forms = sessions.map {
            DietForm(food: $0.food)
        }

        if forms.isEmpty {
            forms = [DietForm()]
        }
    }

    func addMeal() {
        forms.append(DietForm())
    }

    func saveAll(
        selectedDate: Date,
        existingSessions: [DietEntry],
        context: ModelContext
    ) {
        // Clear old entries for this day
        for session in existingSessions {
            context.delete(session)
        }

        // Save all new meals
        for form in forms where !form.food.isEmpty {
            let entry = DietEntry(timeStamp: selectedDate, food: form.food)
            context.insert(entry)
        }

        try? context.save()
    }
    
    
    func saveDiet(context:ModelContext,timeStamp:Date,food:String){
        let object = DietEntry(timeStamp: timeStamp, food: food)
        context.insert(object)
        try? context.save()
    }
}

