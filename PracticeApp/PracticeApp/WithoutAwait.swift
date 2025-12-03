//
//  WithoutAwait.swift
//  PracticeApp
//
//  Created by Sainath bamen on 02/09/25.
//

import SwiftUI

struct WithoutAwait: View {
    @State private var text = "Loading..."

    var body: some View {
        VStack {
            Text(text)
                .padding()
        }
        .task {
            await fetchDataWrong()
        }
    }

    func fetchDataWrong() async {
        let url = URL(string: "https://jsonplaceholder.typicode.com/todos/1")!
        
        // Async call, lekin await nahi
        let (data, _) = try! await URLSession.shared.data(from: url)  // <-- compiler will warn
        
        // Ye turant execute ho jayega, data shayad ready nahi
        text = String(data.count)  // Wrong or crash possible
    }
}


#Preview {
    WithoutAwait()
}
