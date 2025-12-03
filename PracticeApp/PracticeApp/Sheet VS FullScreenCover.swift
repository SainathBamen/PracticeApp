//
//  Sheet VS FullScreenCover.swift
//  PracticeApp
//
//  Created by Sainath bamen on 28/08/25.
//

import SwiftUI

struct Sheet_VS_FullScreenCover: View {
    @State private var showSheet = false
    
    var body: some View {
        VStack {
            Button("Open Sheet") {
                showSheet = true
            }
            .sheet(isPresented: $showSheet) {
                VStack {
                    Text("This is a Sheet")
                        .font(.largeTitle)
                        .padding()
                    
                    Button("Close") {
                        showSheet = false
                    }
                    .padding()
                }
            }
        }
        .font(.title)
        .padding()
    }
    
}

#Preview {
    Sheet_VS_FullScreenCover()
}


import SwiftUI

struct FullScreenExampleView: View {
    @State private var showFullScreen = false

    var body: some View {
        VStack {
            Button("Open Full Screen") {
                showFullScreen = true
            }
            .padding()
            .background(Color.white)
            .foregroundColor(.blue)
            .cornerRadius(10)
            .fullScreenCover(isPresented: $showFullScreen) {
                VStack {
                    Text("This is Full Screen Cover")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .padding()
                    
                    Button("Close") {
                        showFullScreen = false
                    }
                    .padding()
                    .background(Color.white)
                    .foregroundColor(.blue)
                    .cornerRadius(10)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.purple) // Full screen ka background color
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.orange) // Main view ka background color
        .font(.title)
        .padding()
    }
}


#Preview {
    FullScreenExampleView()
}
