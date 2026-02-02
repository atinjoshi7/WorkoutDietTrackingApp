//
//  ContentView.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    
    var body: some View {
        TabView{
            
            WeekView(identity: "workout")
                .tabItem {
                    Image(systemName: "dumbbell")
                    Text("Home")
                }
            WeekView(identity: "dieting")
                .tabItem{
                    Image(systemName:"fork.knife")
                }
        }
    }
}

#Preview {
  HomeView()
}
