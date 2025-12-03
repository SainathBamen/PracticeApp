//
//  ForEachView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 28/08/25.
//

import SwiftUI

struct ForEachView: View {
    let fruits = ["Apple", "Banana", "Mango"]

    var body: some View {
        VStack {
            ForEach(fruits, id: \.self) { fruit in
                Text(fruit)
            }
        }
    }
    
}


#Preview {
    ForEachView()
}
