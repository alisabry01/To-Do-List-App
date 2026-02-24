//
//  To_Do_ListApp.swift
//  To Do List
//
//  Created by Ali Sabry on 28/01/2026.
//

import SwiftUI

@available(iOS 17.0, *)
@main
struct ToDoList: App {
    @StateObject private var taskStore = TaskStore()
    
    var body: some Scene {
        WindowGroup {
            HomePage()
                .environmentObject(taskStore)
        }
    }
}
