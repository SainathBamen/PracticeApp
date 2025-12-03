//
//  EnumAssociatedValue.swift
//  PracticeApp
//
//  Created by Sainath bamen on 30/07/25.
//


import SwiftUI

enum Fruit {
    case apple(Int)
    case orange(String)
    case mango(Double)
    case kiwi(Float)
}

struct EnumAssociatedValue: View {
    @State private var selectedFruit: Fruit = .apple(30)

    var body: some View {
        VStack(spacing: 20) {
            Text("🍉 Fruit Info")
                .font(.title)

            // Fruit info based on selected enum
            Text(getFruitDetails(fruit: selectedFruit))
                .font(.headline)

            // Buttons to select fruit
            Button("🍎 Apple ₹30") {
                selectedFruit = .apple(30)
            }
            Button("🍊 Orange (Sweet)") {
                selectedFruit = .orange("Sweet")
            }
            Button("🥭 Mango ₹50.5") {
                selectedFruit = .mango(50.5)
            }
            Button("🥝 Kiwi ₹40.0") {
                selectedFruit = .kiwi(40.0)
            }
        }
        .padding()
    }

    func getFruitDetails(fruit: Fruit) -> String {
        switch fruit {
        case .apple(var price):
            return "🍎 Apple price: ₹\(price)"
        case .orange(let taste):
            return "🍊 Orange is \(taste)"
        case .mango(let price):
            return "🥭 Mango price: ₹\(price)"
        case .kiwi(let price):
            return "🥝 Kiwi price: ₹\(price)"
        }
    }
}


#Preview {
    EnumAssociatedValue()
}
