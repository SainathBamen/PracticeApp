//
//  GridWithMultipleSections.swift
//  PracticeApp
//
//  Created by Sainath bamen on 08/08/25.
//

import SwiftUI



//struct GridWithMultipleSections: View {
//
//    // Sample Data
//    let sections: [String: [String]] = [
//        "Fruits": ["applelogo", "leaf", "flame.fill", "sun.max.fill"],
//        "Animals": ["tortoise.fill", "hare.fill", "ant.fill", "ladybug.fill"],
//        "Weather": ["cloud.fill", "wind", "snowflake", "sun.haze.fill"],
//        "Vehicles": ["car.fill", "bicycle", "airplane", "bus.fill"]
//    ]
//    
//    // 2 columns grid layout
//    let columns = [
//        GridItem(.flexible()),
//        GridItem(.flexible())
//    ]
//    
//    var body: some View {
//        ScrollView {
//            LazyVGrid(columns: columns, spacing: 20) {
//                ForEach(sections.keys.sorted(), id: \.self) { sectionName in
//                    Section(header: Text(sectionName)
//                        .font(.title2)
//                        .bold()
//                        .frame(maxWidth: .infinity, alignment: .leading)
//                        .padding(.vertical, 5)
//                    ) {
//                        ForEach(sections[sectionName]!, id: \.self) { imageName in
//                            ZStack {
//                                RoundedRectangle(cornerRadius: 15)
//                                    .fill(Color.blue.opacity(0.2))
//                                    .frame(height: 120)
//                                
//                                Image(systemName: imageName)
//                                    .resizable()
//                                    .scaledToFit()
//                                    .frame(width: 50, height: 50)
//                                    .foregroundColor(.blue)
//                            }
//                        }
//                    }
//                }
//            }
//            .padding()
//        }
//    }
//}
//
//
//
//
//
//
//
//
//#Preview {
//    GridWithMultipleSections()
//}

import SwiftUI


struct ContentView3: View {
    
    // Sample data
    let fruits = ["applelogo", "leaf", "flame.fill", "sun.max.fill"]
    let animals = ["tortoise.fill", "hare.fill", "ant.fill", "ladybug.fill"]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // First Section - Vertical List
                sectionHeader("Fruits")
                
                LazyVStack(spacing: 15) {
                    ForEach(fruits, id: \.self) { imageName in
                        HStack {
                            Image(systemName: imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40, height: 40)
                                .foregroundColor(.orange)
                            
                            Text(imageName)
                                .font(.headline)
                            
                            Spacer()
                        }
                        .padding()
                        .background(Color.orange.opacity(0.2))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    }
                }
                
                // Second Section - Horizontal Scroll
                sectionHeader("Animals")
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(animals, id: \.self) { imageName in
                            VStack {
                                Image(systemName: imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                                    .foregroundColor(.blue)
                                
                                Text(imageName)
                                    .font(.caption)
                            }
                            .padding()
                            .background(Color.blue.opacity(0.2))
                            .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
    }
    
    // Reusable section header
    func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.title2)
            .bold()
            .padding(.horizontal)
    }
}

#Preview {
    ContentView3()
}
