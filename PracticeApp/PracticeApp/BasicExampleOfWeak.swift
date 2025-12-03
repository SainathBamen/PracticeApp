//
//  BasicExampleOfWeak.swift
//  PracticeApp
//
//  Created by Sainath bamen on 06/08/25.
//

import SwiftUI


class Boy {
    var girl: Girl?
    deinit {
        print("👦 Boy deallocated")
    }
}

class Girl {
    weak var boy: Boy? // 👈 weak reference
    deinit {
        print("👧 Girl deallocated")
    }
}

struct BasicExampleOfWeak: View {
    @State private var boy: Boy? = nil
    @State private var girl: Girl? = nil

    var body: some View {
        VStack(spacing: 20) {
            Button("Create Boy & Girl") {
                
                    boy = Boy()
                    girl = Girl()
                    boy?.girl = girl
                    girl?.boy = boy
                    print("✅ Created Boy and Girl")
                }

            }

            Button("Release Both") {
                boy = nil
                girl = nil
                print("🧹 Released Boy and Girl")
            }
            .padding()
        }
        
    }



#Preview {
    BasicExampleOfWeak()
}
