//
//  WorkoutDietTrackingAppApp.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import SwiftUI
import SwiftData

@main
struct WorkoutDietTrackingAppApp: App {
    
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: [WorkoutSession.self, DietEntry.self])
        
    }
}
