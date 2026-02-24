//
//  TasksPage.swift
//  toDoList
//
//  Created by Ali Sabry on 10/02/2026.
//

import SwiftUI

struct TasksPage: View {
    let categories = TaskCategoryService().fetchCategories()
    @State private var sheetIsPresented: Bool = false

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .top){
                
                Color.white.ignoresSafeArea()
                
                VStack{
                    LinearGradient(colors: [.green,.mint], startPoint: .top, endPoint: .bottom)
                }
                .frame(height: geometry .size .height * 0.4)
                .clipShape(RoundedRectangle(cornerRadius: 60))
                Spacer()
                
            }.ignoresSafeArea()
            ScrollView{
                VStack{
                    
                    HStack{
                        VStack(alignment: .leading){
                            Text("Let's start !")
                                .font(.headline)
                                .bold()
                                .foregroundStyle(.gray)
                            Text("My Tasks")
                                .font(.title)
                                .bold()
                                .foregroundStyle(.white)
                        }
                        Spacer()
                        
                        Button {
                            sheetIsPresented = true
                        } label: {
                            Image("plus")
                                .renderingMode(.template)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40, height: 50)
                                .foregroundStyle(.white)
                        }
                        .tint(.green)
                        .buttonStyle(.borderedProminent)
                        .shadow(color: .red, radius: 10)
                    }
                    .padding(.vertical, 20)
                    .padding(.horizontal, 30)
                    
                    
                    SimpleDateSwitcher()
                        .opacity(0.5)
                        .padding([.horizontal,.bottom], 30)
                    
                    LazyVGrid(columns: [
                                        GridItem(.flexible()),
                                        GridItem(.flexible())
                                    ], spacing: 15) {
                                        ForEach(categories) { category in
                                            TasksCategory(taskCategory: category)
                                        }
                                    }
                                    .padding(.horizontal, 20)
                    
                                    VStack( spacing: 100) {
                                        HStack{
                                            Image(systemName: "calendar.badge.clock")
                                                .font(.title2)
                                                .foregroundColor(.green)
                                                .frame(width: 40, height: 40)
                                                .background(.mint.opacity(0.15))
                                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                            
                                            Text("Your Day Plan")
                                                .font(.system(size: 20, weight: .bold))
                                                .foregroundColor(.black)
                                            Spacer()
                                        }
                                        VStack(alignment: .center){
                                            Text("No tasks planned")
                                                .font(.system(size: 16, weight: .medium))
                                                .foregroundColor(.gray.opacity(0.5))
                                                .multilineTextAlignment(.center)
                                            
                                            Button{
                                                sheetIsPresented = true
                                            }label:{
                                                Text("Add Task!")
                                                    .foregroundStyle(.green)
                                                    .font(.title3)
                                            }
                                        }
                                        HStack {
                                            Text("0/0 done")
                                                .font(.system(size: 16, weight: .medium))
                                                .foregroundColor(.gray)
                                            
                                            Spacer()
                                            
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(Color.green.opacity(0.2))
                                                .frame(width: 100, height: 8)
                                        }
                                    }
                                    .padding()
                                    .background(
                                        RoundedRectangle(cornerRadius: 20)
                                            .fill(Color.white)
                                            .shadow(color: .gray.opacity(0.2), radius: 10, x: 0, y: 5))
                                    .padding(.horizontal, 20)
                                    .padding(.top, 10)
                    }
                    .sheet(isPresented: $sheetIsPresented) {
                        TaskSheet()
                    }
                    .presentationDetents([.fraction(0.5)])
                    .presentationDragIndicator(.visible)
                }
            }
        }
        
    }

struct TasksCategory: View {
    let taskCategory : TaskCategoryT
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Image(systemName: taskCategory.iconName)
                    .font(.title2)
                    .foregroundColor(taskCategory.iconColor)
                    .frame(width: 40, height: 40)
                    .background(taskCategory.iconColor.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                Text(taskCategory.counter)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.gray)
                    .padding(.leading, 40)
                
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(taskCategory.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.black.opacity(0.8))
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                
            }
            
            Spacer()
        }
        .padding(16)
        .frame(width: 160, height: 140)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white)
                .shadow(
                    color: taskCategory.iconColor.opacity(0.2),
                    radius: 10,
                    x: 0,
                    y: 5
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(taskCategory.iconColor.opacity(0.1), lineWidth: 1)
        )
    }
}


#Preview {
    TasksPage()
}

