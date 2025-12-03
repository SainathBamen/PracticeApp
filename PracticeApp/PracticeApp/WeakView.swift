//
//  WeakView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 03/08/25.
//

import SwiftUI

class Teacher {
    var name: String
    var student: Student?

    init(name: String) {
        self.name = name
        print("👩‍🏫 Teacher \(name) created")
    }

    deinit {
        print("👩‍🏫 Teacher \(name) deallocated")
    }
}

class Student {
    weak var teacher: Teacher?

    init(teacher: Teacher?) {
        self.teacher = teacher
        print("👦 Student created")
    }

    func showTeacherName() {
        if let teacher = teacher {
            print("👦 My teacher is \(teacher.name)")
        } else {
            print("👦 I don't have a teacher")
        }
    }

    deinit {
        print("👦 Student deallocated")
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Tap to create Teacher & Student")
                .padding()
            Button("Create and Show Relationship") {
                makeRelation()
            }
        }
    }

    func makeRelation() {
        let teacher = Teacher(name: "Sainath Sir")
        let student = Student(teacher: teacher)
        teacher.student = student

        student.showTeacherName()
        print("✅ Relationship created successfully")
    }
}

#Preview {
    ContentView()
}
