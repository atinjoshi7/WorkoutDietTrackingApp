//
//  Workout.swift
//  WorkoutDietTrackingApp
//
//  Created by Jarvis on 19/01/26.
//

import SwiftUI
import SwiftData

struct Workout: View {
    let now = Date()
    
    let selectedDay: Date
    @State private var vm = WorkoutViewModel()
    @Environment(\.modelContext) private var context
    @Query private var sessions: [WorkoutSession]
    
    @State private var exercise = ""
    @State private var repetitions = ""
    @State private var duration = ""
    
    @State private var exercises: [ExerciseForm] = [
        ExerciseForm()
    ]
    
    init(selectedDay: Date) {
        self.selectedDay = selectedDay
        
        
        let start = selectedDay.startOfDay()
        let end = selectedDay.endOfDay()
        
        
        _sessions = Query(filter: #Predicate<WorkoutSession> { session in
            session.timeStamp >= start && session.timeStamp < end
        })
    }
    
    //    var body: some View {
    //
    //        NavigationStack{
    //            //            Form{
    //            //                Section("Workout Details"){
    //            //
    //            //                    TextField("Exercise",text: $exercise)
    //            //                    TextField("repetitions",text: $repetitions)
    //            //                        .keyboardType(.numberPad)
    //            //                    TextField("duration",text: $duration)
    //            //                        .keyboardType(.decimalPad)
    //            //                    Button("Save"){
    //            //                        saveOrUpdate()
    //            //                    }
    //            //                }
    //            //            }
    //            VStack {
    //                Form {
    //                    Section("Workout ") {
    //
    //                        ForEach($exercises) { $exercises in
    //                            VStack(alignment: .leading, spacing: 8) {
    //
    //                                TextField("Exercise name", text: $exercises.exercise)
    //
    //                                TextField("Repetitions", text: $exercises.repetitions)
    //                                    .keyboardType(.numberPad)
    //
    //                                TextField("Duration (minutes)", text: $exercises.duration)
    //                                    .keyboardType(.decimalPad)
    ////                                Divider()
    //                            }
    //                            Button("Save"){
    //                                saveOrUpdate()
    //                                }
    //
    //                            .padding(.vertical, 15)
    //                        }
    //                    }
    //                }
    //
    //                // ➕ Add button (below form, above tab bar)
    //                Button {
    //                    addNewExerciseForm()
    //                } label: {
    //                    Label("Add Exercise", systemImage: "plus.circle.fill")
    //                        .font(.headline)
    //                }
    //                .padding(.bottom, 12).navigationTitle(selectedDay.formatted())
    //                .onAppear(){
    //                    loadExistingData()
    //                }
    //            }.onAppear {
    //                print("Selected date:", selectedDay)
    //                for s in sessions {
    //                    print(s.timeStamp, s.exercise)
    //                }
    //            }
    //
    //        }
    //    }
    
    var body: some View {
        NavigationStack {
            VStack {
                
                Form {
                    Section("Workout") {
                        ForEach($vm.forms) { $form in
                            VStack(alignment: .leading, spacing: 8) {
                                
                                TextField("Exercise", text: $form.exercise)
                                
                                TextField("Repetitions", text: $form.repetitions)
                                    .keyboardType(.numberPad)
                                
                                TextField("Duration (minutes)", text: $form.duration)
                                    .keyboardType(.decimalPad)
                            }
                        }
                    }
                }
                
                Button {
                    vm.addExercise()
                } label: {
                    Label("Add Exercise", systemImage: "plus.circle.fill")
                        .font(.headline)
                }
                
                Button("Save Workout") {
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
                generateCurrentWeek()
            }
            
            .onChange(of: sessions) { _, _ in
                vm.load(from: sessions)
            }
            
            
//            func addNewExerciseForm() {
//                exercises.append(ExerciseForm())
//            }
//            
//            func loadExistingData() {
//                
//                //        if let existing = sessions.first {
//                //            exercise = existing.exercise
//                //            repetitions = String(existing.repetition)
//                //            duration = String(existing.duration)
//                //        }
//                exercises = sessions.map {
//                    ExerciseForm(
//                        exercise: $0.exercise,
//                        repetitions: String($0.repetition),
//                        duration: String($0.duration)
//                    )
//                }
//                if exercises.isEmpty {
//                    exercises = [ExerciseForm()]
//                }
//            }
//            func saveOrUpdate(){
//                
//                
//                guard let reps = Int(repetitions), let duration = Double(duration) else{
//                    return
//                }
//                if let existing = sessions.first{
//                    existing.timeStamp = selectedDay
//                    existing.exercise = exercise
//                    existing.repetition = reps
//                    existing.duration = duration
//                    
//                }else{
//                    let obj = WorkoutSession(timeStamp: selectedDay, exercise: exercise, repetition: reps, duration: duration)
//                    context.insert(obj)
//                    
//                }
//                try? context.save()
//            }
//            
//            func clearFields() {
//                exercise = ""
//                repetitions = ""
//                duration = ""
//            }
        }
        
    }
}
    
