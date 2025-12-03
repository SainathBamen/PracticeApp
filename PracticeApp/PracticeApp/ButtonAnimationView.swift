//
//  ButtonAnimationView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 11/08/25.
//

import SwiftUI

struct ButtonAnimationView: View {
    @State private var scaleEffect1: CGFloat = 1.0
    @State private var rotationAngle: Double = 0.0
    @State private var fadeOpacity: Double = 1.0
    @State private var slideOffset: CGFloat = 0.0
    @State private var bounceScale: CGFloat = 1.0
    @State private var buttonColor: Color = .pink
    
    var body: some View {
        VStack(spacing: 40) {
            
            // Button 1 - Zoom Animation
            Button("Zoom Button") {
                withAnimation(.easeInOut(duration: 0.3)) {
                    scaleEffect1 = scaleEffect1 == 1.0 ? 1.5 : 1.0
//                    if scaleEffect1 == 1.0{
//                        scaleEffect1 = 0.2
//                    }else{
//                        scaleEffect1 = 1.0
//                    }
                }
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .scaleEffect(scaleEffect1)
            
            // Button 2 - Rotate Animation
            Button("Rotate Button") {
                withAnimation(.spring()) {
                    rotationAngle += 360
                }
            }
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)
            .rotationEffect(.degrees(rotationAngle))
            
            // Button 3 - Fade Animation
            Button("Fade Button") {
                withAnimation(.easeInOut(duration: 0.5)) {
                    //Ternary operator.
                    fadeOpacity = fadeOpacity == 1.0 ? 0.2 : 1.0
                    //if fadeOpacity == 1.0 {
//                    fadeOpacity = 0.2
//                } else {
//                    fadeOpacity = 1.0
//                }

                }
            }
            .padding()
            .background(Color.purple)
            .foregroundColor(.white)
            .cornerRadius(10)
            .opacity(fadeOpacity)
            
            // Button 4 - Slide Animation
            Button("Slide Button") {
                withAnimation(.easeInOut(duration: 0.4)) {
                    //Ternary operator.
                    slideOffset = slideOffset == 0 ? 50 : 0
//                    if slideOffset == 0{
//                        slideOffset = 50
//                    }else{
//                        slideOffset = 0
//                    }
                }
            }
            .padding()
            .background(Color.orange)
            .foregroundColor(.white)
            .cornerRadius(10)
            .offset(x: slideOffset)
            
            // Button 5 - Bounce Animation
            Button("Bounce Button") {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.3)) {
                    bounceScale = bounceScale == 1.0 ? 1.4 : 1.0
                    //Ternary operator.
//                    if bounceScale == 1.0{
//                        bounceScale = 1.4
//                    }else{
//                        bounceScale = 1.0
//                    }
                }
            }
            .padding()
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(10)
            .scaleEffect(bounceScale)
            
            // Button 6 - Color Change Animation
            Button("Color Change Button") {
                withAnimation(.easeInOut(duration: 0.4)) {
                    //Ternary operator.
                    buttonColor = buttonColor == .pink ? .yellow : .pink
                    if buttonColor == .pink{
                        buttonColor = .pink
                    }else{
                        buttonColor = .yellow
                    }
                }
            }
            .padding()
            .background(buttonColor)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
    }
}

#Preview {
    ButtonAnimationView()
}
