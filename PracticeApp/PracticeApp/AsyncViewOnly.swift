//
//  AsyncViewOnly.swift
//  PracticeApp
//
//  Created by Sainath bamen on 01/09/25.
//

//import SwiftUI
//
//struct AsyncViewOnly: View {
//    var body: some View {
//        Text("Check console")
//            .onAppear {
//                Task {
//                    await loadDataWithConcurrency()
//                }
//            }
//    }
//    func loadDataWithConcurrency() async {
//        await withTaskGroup(of: Void.self) { group in
//            group.addTask {
//                print("Task 1 running")
//                try? await Task.sleep(nanoseconds: 2_000_000_000)
//                print("Task 1 finished")
//            }
//
//            group.addTask {
//                print("Task 2 running")
//                try? await Task.sleep(nanoseconds: 1_000_000_000)
//                print("Task 2 finished")
//            }
//
//            // Wait for all tasks to finish
//            await group.waitForAll()
//            print("All tasks finished (Swift Concurrency)")
//        }
//    }
//
//}
//
//#Preview {
//    AsyncViewOnly()
//}

import SwiftUI

struct TaskGroupExampleView: View {
    @State private var fruits: [String] = []
    @State private var clothes: [String] = []
    @State private var products: [String] = []
    @State private var status = "Loading..."

    var body: some View {
        VStack(spacing: 20) {
            Text(status)
                .font(.headline)

            List {
                Section("Fruits") {
                    ForEach(fruits, id: \.self) { Text($0) }
                }

                Section("Clothes") {
                    ForEach(clothes, id: \.self) { Text($0) }
                }

                Section("Products") {
                    ForEach(products, id: \.self) { Text($0) }
                }
            }
        }
        .task {   // SwiftUI equivalent of viewDidLoad
            await loadDataWithConcurrency()
        }
    }

    func loadDataWithConcurrency() async {
        await withTaskGroup(of: Void.self) { group in
            group.addTask {
                fruits = await fetchFruits()
            }

            group.addTask {
                clothes = await fetchClothes()
            }

            group.addTask {
                products = await fetchProducts()
            }

            await group.waitForAll()
            status = "All data loaded ✅"
        }
    }

    // Mock APIs (2 sec, 1 sec, 1.5 sec delay)
    func fetchFruits() async -> [String] {
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        return ["Apple", "Banana", "Mango"]
    }

    func fetchClothes() async -> [String] {
        try? await Task.sleep(nanoseconds: 2_000_000_000)
        return ["Shirt", "Pants", "Shoes"]
    }

    func fetchProducts() async -> [String] {
        try? await Task.sleep(nanoseconds: 3_000_000_000)
        return ["Chair", "Table", "Lamp"]
    }
}

#Preview{
    TaskGroupExampleView()
}
