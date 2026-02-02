//
//  Diet.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import SwiftUI
import SwiftData

struct Diet: View {
    let now = Date()
    
    let selectedDay: Date
    @State private var vm = DietViewModel()
    @Environment(\.modelContext) private var context
    @Query private var sessions: [DietEntry]
    
    @State private var food = ""
    
    @State private var dieting: [DietForm] = [
        DietForm()
    ]
    
    init(selectedDay: Date) {
        self.selectedDay = selectedDay
        
        
        let start = selectedDay.startOfDay()
        let end = selectedDay.endOfDay()
        
        
        _sessions = Query(filter: #Predicate<DietEntry> { session in
            session.timeStamp >= start && session.timeStamp < end
        })
    }
    
//    var body: some View {
        
//        NavigationStack{
//            VStack {
//                Form {
//                    Section("Meals") {
//                        
//                        ForEach($dieting) { $diets in
//                            VStack(alignment: .leading, spacing: 8) {
//                                TextField("Meal", text: $diets.food)
//                            }
//                            Button("Save"){
//                                saveOrUpdate(diets)
//                            }
//                            
//                            .padding(.vertical, 15)
//                        }
//                    }
//                }.onAppear(){
//                    loadExistingData()
//                }
//                Button {
//                    addNewExerciseForm()
//                } label: {
//                    Label("Add Meal", systemImage: "plus.circle.fill")
//                        .font(.headline)
//                }
//            }.onAppear {
//                print("Selected date:", selectedDay)
//                for s in sessions {
//                    print(s.timeStamp, s.food)
//                }
//            }
//            
//        }
        
        var body: some View {
                NavigationStack {
                    VStack {

                        Form {
                            Section("Meals") {
                                ForEach($vm.forms) { $form in
                                    TextField("Meal", text: $form.food)
                                }
                            }
                        }

                        Button {
                            vm.addMeal()
                        } label: {
                            Label("Add Meal", systemImage: "plus.circle.fill")
                        }

                        Button("Save All Meals") {
                            vm.saveAll(
                                selectedDate: selectedDay,
                                existingSessions: sessions,
                                context: context
                            )
                        }
                        .padding(.top, 8)
                    }
                    .navigationTitle(selectedDay.formatted(date: .abbreviated, time: .omitted))
                    .onAppear {
                        vm.load(from: sessions)
                    }
                    .onChange(of: sessions) { _, _ in
                        vm.load(from: sessions)
                    }
                    .onAppear{
                        for session in sessions {
                            print("\(session.food)" + "\(session.timeStamp)")
                        }
                    }
                }
            }
    
    func addNewExerciseForm() {
        dieting.append(DietForm())
    }
    
    func loadExistingData() {
        
//        if let existing = sessions.first {
//            food = existing.food
//        }
        dieting = sessions.map{
            DietForm(food: $0.food)
        }
        if dieting.isEmpty {
            dieting = [DietForm()]
        }
    }
//    func saveOrUpdate(_ diets: DietForm){
//        if let existing = sessions.first{
//            existing.food = diets.food
//            
//        }else{
//            let obj = DietEntry(timeStamp: selectedDay, food: diets.food)
//            context.insert(obj)
//            
//        }
//        try? context.save()
//    }
//    
    func clearFields() {
        food = ""
    }
}

