//
//  StickyView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 01/09/25.
//

import SwiftUI


// PreferenceKey to track scroll offset
struct ScrollOffsetKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

struct StickyParallaxView: View {
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        ZStack(alignment: .top) {
            ScrollView {
                VStack(spacing: 20) {
                    // GeometryReader to track scroll offset
                    GeometryReader { geo in
                        Color.clear
                            .preference(key: ScrollOffsetKey.self, value: geo.frame(in: .global).minY)
                    }
                    .frame(height: 0)
                    
                    // Parallax Images
                    ForEach(0..<5) { i in
                        GeometryReader { geo in
                            Image("example\(i)") // Replace with your image names
                                .resizable()
                                .scaledToFill()
                                .frame(height: 200)
                                .clipped()
                                .offset(y: -geo.frame(in: .global).minY / 2) // Parallax effect
                        }
                        .frame(height: 200)
                    }
                    
                    // Content
                    ForEach(0..<20) { i in
                        Text("Item \(i)")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.3))
                            .cornerRadius(10)
                    }
                }
            }
            .onPreferenceChange(ScrollOffsetKey.self) { value in
                scrollOffset = value
            }
            
            // Sticky Header with scroll-based animation
            Text("Sticky Header")
                .font(.title2).bold()
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red.opacity(scrollOffset < 0 ? 0.8 : 0.3))
                .shadow(radius: scrollOffset < 0 ? 10 : 0)
        }
        .edgesIgnoringSafeArea(.top)
    }
}


#Preview {
    StickyParallaxView()
}
