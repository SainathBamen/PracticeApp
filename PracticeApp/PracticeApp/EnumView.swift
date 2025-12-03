//
//  EnumView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 29/07/25.
//

import SwiftUI


enum Size {
    case small
    case medium
    case large
    case XLarge
}

struct EnumView: View {
    @State private var selectedSize: Size? = nil
    @State private var message: String = "Please select a size"
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Select a Size")
                .font(.title)
                .bold()
            
            HStack {
                Button("Small") {
                    chooseSize(.small)
                }
                .padding()
                .background(.blue.opacity(0.2))
                .cornerRadius(10)
                
                Button("Medium") {
                    chooseSize(.medium)
                }
                .padding()
                .background(.green.opacity(0.2))
                .cornerRadius(10)
            }
            
            HStack {
                Button("Large") {
                    chooseSize(.large)
                }
                .padding()
                .background(.orange.opacity(0.2))
                .cornerRadius(10)
                
                Button("XLarge") {
                    chooseSize(.XLarge)
                }
                .padding()
                .background(.red.opacity(0.2))
                .cornerRadius(10)
            }
            
            Text(message)
                .font(.headline)
                .padding(.top, 30)
        }
        .padding()
    }
    
    func chooseSize(_ size: Size) {
        selectedSize = size
        differentSize(size: size)
    }
    
    func differentSize(size: Size) {
        switch size {
        case .small:
            message = "Small size selected."
        case .medium:
            message = "Medium size selected."
        case .large:
            message = "Large size selected."
        case .XLarge:
            message = "XLarge size selected."
        }
    }
}




#Preview {
    EnumView()
}
