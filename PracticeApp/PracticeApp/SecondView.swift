//
//  SecondView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 28/07/25.
//

import SwiftUI
import Observation


struct SecondView: View {
    @Environment(AgeObservableModel.self) var model

    var body: some View {
        VStack {
            Text("Second View - Age: \(model.age)")
                .font(.title)
        }
        .padding()
    }
}

