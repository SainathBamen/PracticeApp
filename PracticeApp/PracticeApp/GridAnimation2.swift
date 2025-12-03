//
//  GridAnimation2.swift
//  PracticeApp
//
//  Created by Sainath bamen on 06/08/25.
//

import SwiftUI

struct GridAnimationWithImages: View {
    @State private var appear = Array(repeating: false, count: 4)

    let imageNames = ["charmendor", "gangar", "gangar", "pikachu"]

    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.blue.opacity(0.3), .purple.opacity(0.2)]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Pokémon Gallery")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.black)
                    .padding(.top)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                    ForEach(0..<imageNames.count, id: \.self) { index in
                        VStack {
                            Image(imageNames[index])
                                .resizable()
                                .scaledToFit()
                                .frame(width: 150, height: 200)
                                .cornerRadius(20)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.black.opacity(0.3), lineWidth: 2)
                                )
                                .shadow(color: .gray.opacity(0.5), radius: 5, x: 0, y: 5)
                                .scaleEffect(appear[index] ? 0.9 : 0.9)
                                .opacity(appear[index] ? 3 : 0)
                                .animation(.easeInOut(duration: 0.9).delay(0.1 * Double(index)), value: appear[index])
                        }
                    }
                }
                .padding()
            }
        }
        .onAppear {
            for i in 0..<imageNames.count {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2 * Double(i)) {
                    appear[i] = true
                }
            }
        }
    }
}

#Preview {
    GridAnimationWithImages()
}
