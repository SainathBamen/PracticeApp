//
//  ContentView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 28/07/25.
//

import SwiftUI
import Observation


@Observable
class AgeObservableModel {
    var age: Int = 18 {
        willSet {
            print("New value SET hot ahe: \(newValue)")
        }
        didSet {
            print("Juna age hota: \(oldValue), ata age: \(age)")
        }
    }
}


struct AgeObserverView: View {
    @Environment(AgeObservableModel.self) var model
    @State private var inputAge = ""

    var body: some View {
        
        NavigationStack {
            VStack(spacing: 20) {
                Text("Main View - Current Age: \(model.age)")
                    .font(.title)
                
                TextField("Enter new age", text: $inputAge)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                
                Button("Update Age") {
                    if let newAge = Int(inputAge) {
                        model.age = newAge
                    }
                }
                
                NavigationLink("Go to Second View") {
                    SecondView()
                }
            }
            .padding()
        }
    }
}

#Preview {
    AgeObserverView()
        .environment(AgeObservableModel())
}
