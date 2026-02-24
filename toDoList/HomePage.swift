//
//  homePage.swift
//  toDoList
//
//  Created by Ali Sabry on 10/02/2026.
//

import SwiftUI

struct HomePage: View {
    
    @State private var selectionTap = 0
    
    var body: some View {
        TabView(selection: $selectionTap){
            TasksPage()
                .tabItem{
                    Image(systemName: "house")
                    Text("Tasks")
                }.tag(0)
            Text ("Achievements")
                .tabItem{
                    Image(systemName: "chart.bar.xaxis.ascending.badge.clock")
                    Text("Achievement")
                }
            CalendarPage()
                .tabItem{
                    Image(systemName: "calendar")
                    Text("Calendar")
                }.tag(2)
            Text("Me")
                .tabItem{
                    Image(systemName: "person")
                    Text("Me")
            }
        }.tint(.mint)
        
    }
}
