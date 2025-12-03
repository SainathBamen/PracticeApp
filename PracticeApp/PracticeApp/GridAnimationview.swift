//
//  GridAnimationview.swift
//  PracticeApp
//
//  Created by Sainath bamen on 06/08/25.
//


import SwiftUI

struct GridAnimationView: View {
    @State private var isAnimated = false

    let colors: [Color] = [.red, .green, .blue, .orange]

    var body: some View {
        VStack {
            LazyVGrid(columns: [GridItem(), GridItem()], spacing: 20) {
                ForEach(0..<4) { index in
                    RoundedRectangle(cornerRadius: 20)
                        .fill(colors[index])
                        .frame(width: isAnimated ? 150 : 100, height: isAnimated ? 150 : 100)
                        .scaleEffect(isAnimated ? 1.2 : 1.0)
                        .animation(.bouncy(duration: 0.5), value: isAnimated)
                }
            }

            Button("Animate") {
                isAnimated.toggle()
            }
            .padding(.top, 40)
        }
        .padding()
    }
}

#Preview {
    GridAnimationView()
}
