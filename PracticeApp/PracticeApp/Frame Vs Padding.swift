//
//  Frame Vs Padding.swift
//  PracticeApp
//
//  Created by Sainath bamen on 28/08/25.
//

import SwiftUI

struct Frame_Vs_Padding: View {
    var body: some View {
        //Frame:- Width, Height, Alignment Set karun deto.
        Text("Hello")
            .frame(width: 200, height: 100, alignment: .leading)
            .background(Color.yellow)
        
        //Padding:- Space create karto
        Text("Sainath")
            .padding(20)
            .background(Color.red)
        
        
    }
}

#Preview {
    Frame_Vs_Padding()
}
