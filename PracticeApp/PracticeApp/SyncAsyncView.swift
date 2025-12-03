//
//  SyncAsyncView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 01/09/25.
//

import SwiftUI


import SwiftUI

struct SyncAsyncView: View {
    var body: some View {
        Text("Check console output")
            .onAppear {
                queueTesting()
            }
    }

    func queueTesting() {
        let myQueue = DispatchQueue(label: "Sainath.serial.queue", attributes: .concurrent)

        myQueue.async {
            print("Task 1 Started")
            for index in 1...5 {
                print("\(index) [Task-1] times 5 is \(index * 5)")
            }
            print("Task 1 Finished")
        }
        //Second queue
        myQueue.async{
            print("Task 2 Started")
            for index in 1...3 {
                print("\(index) [Task-2] times 3 is \(index * 3)")
            }
            print("Task 2 Finished")
            
        }
    }
}

#Preview {
    SyncAsyncView()
}
