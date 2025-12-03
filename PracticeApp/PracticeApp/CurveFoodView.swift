//
//  CurveFoodView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 02/09/25.
//



import SwiftUI

struct CurveFoodView: View {
    var body: some View {
        VStack {
            // Top Curved Shape
            ZStack {
                CurvedShape()
                    .fill(Color.teal) // Background curve color
                    .frame(height: 200)
                    .overlay(
                        VStack {
                            Text("Delivery")
                                .foregroundColor(.white.opacity(0.8))
                                .font(.system(size: 14))
                            
                            HStack(spacing: 5) {
                                Text("Egypt, Cairo")
                                    .foregroundColor(.white)
                                    .font(.headline)
                                Image(systemName: "location.fill")
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.top, 40)
                    )
            }
            
            // Categories Row (Horizontal Scroll)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 30) {
                    CategoryView(image: "🥦", title: "Veggies", color: .black)
                    CategoryView(image: "🥩", title: "Meats", color: .yellow)
                    CategoryView(image: "🧀", title: "Cheese", color: .black)
                    CategoryView(image: "🥜", title: "Nuts", color: .black)
                    CategoryView(image: "🍞", title: "Bread", color: .brown)
                    CategoryView(image: "🍎", title: "Fruits", color: .red)
                }
                .padding(.horizontal)
            }
            .padding(.top, -60) // Bring row inside curve
        }
    }
}

// MARK: - Category View
struct CategoryView: View {
    let image: String
    let title: String
    let color: Color
    
    var body: some View {
        VStack {
            ZStack {
                Circle()
                    .fill(Color.yellow.opacity(0.3))
                    .frame(width: 70, height: 70)
                Text(image)
                    .font(.largeTitle)
            }
            
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(color)
        }
    }
}

// MARK: - Curved Shape
struct CurvedShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        path.move(to: CGPoint(x: 0, y: rect.height))
        path.addQuadCurve(
            to: CGPoint(x: rect.width, y: rect.height),
            control: CGPoint(x: rect.width / 2, y: rect.height - 120)
        )
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        path.addLine(to: CGPoint(x: 0, y: 0))
        path.closeSubpath()
        
        return path
    }
}

#Preview {
    CurveFoodView()
}
