//
//  TaskSheet.swift
//  toDoList
//
//  Created by Ali Sabry on 15/02/2026.
//

import SwiftUI

struct TaskSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var taskStore: TaskStore
    @State private var taskTitle: String = ""
    @State private var selectedCategory: String? = nil
    @State private var taskPriority: Int = 0
    @State private var selectionDate: Date
    @State private var taskDescription: String = "Add details..."
    
    var selectedDate: Date
    
    init(selectedDate: Date = Date()) {
        _selectionDate = State(initialValue: selectedDate)
        self.selectedDate = selectedDate
    }
    
    var body: some View {
        VStack{
            HStack{
                Text("New Task")
                    .font(.title)
                    .fontDesign(.rounded)
                    .bold()
                    .foregroundStyle(.green)
                Spacer()
                Button{
                    dismiss()
                }label: {
                    Image(systemName: "x.square.fill")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(.red)
                }
            }.padding()
            
            VStack(alignment: .leading){
                Text("Title")
                    .font(.headline)
                    .foregroundStyle(.mint)
                TextField("What needs to be done?", text: $taskTitle)
                    .keyboardType(.alphabet)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.sentences)
            }
            .padding(.horizontal)
            .padding(.bottom)
            
            Grid{
                GridRow{
                    TaskCategory(itemColor: .blue, itemTitle: "Study", itemIcon: "book.fill", selectedCategory: $selectedCategory)
                    TaskCategory(itemColor: .brown, itemTitle: "Work", itemIcon: "briefcase.fill", selectedCategory: $selectedCategory)
                    TaskCategory(itemColor: .orange, itemTitle: "Traning", itemIcon: "dumbbell.fill", selectedCategory: $selectedCategory)
                }
                GridRow{
                    TaskCategory(itemColor: .pink, itemTitle: "Family", itemIcon: "heart.fill", selectedCategory: $selectedCategory)
                    TaskCategory(itemColor: .indigo, itemTitle: "Quran", itemIcon: "moon.fill", selectedCategory: $selectedCategory)
                    TaskCategory(itemColor: .black, itemTitle: "Other", itemIcon: "ellipsis.circle.fill", selectedCategory: $selectedCategory)
                }
            }
            
            VStack{
                DatePicker("Time", selection: $selectionDate, in: Date()...)
                    .datePickerStyle(.compact)
                    .tint(.mint)
                    .padding()
                    .foregroundStyle(.mint)
                    .bold()

                LabeledContent("Priority") {
                    Picker("Priority", selection: $taskPriority) {
                        Text("Low").tag(0)
                            .foregroundStyle(.green)
                        Text("Medium").tag(1)
                            .foregroundStyle(.orange)
                        Text("High").tag(2)
                            .foregroundStyle(.red)
                    }
                    .pickerStyle(.automatic)
                }
                .foregroundStyle(.mint)
                .bold()
                .tint(.black)
                .padding()
            }
            VStack(alignment: .leading){
                Text("Description")
                    .font(.headline)
                    .foregroundStyle(.mint)
                TextEditor(text: $taskDescription)
                    .keyboardType(.alphabet)
                    .frame(height: 100)
                    .scrollContentBackground(.hidden)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.sentences)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                    )
            }.padding()
            
            Spacer()
            
            Button {
                saveTask()
            } label: {
                Text("Save Task")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(taskTitle.isEmpty ? Color.gray : Color.mint)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
            }
            .disabled(taskTitle.isEmpty)
            .padding()
        }
    }
    
    private func saveTask() {
        guard !taskTitle.isEmpty else { return }
        
        let newTask = TaskModel(
            title: taskTitle,
            category: selectedCategory ?? "Other",
            date: selectionDate,
            priority: taskPriority,
            taskDescription: taskDescription
        )
        
        taskStore.addTask(newTask)
        dismiss()
    }
}

struct TaskCategory: View {
    var itemColor: Color
    var itemTitle: String
    var itemIcon: String
    @Binding var selectedCategory: String?
    private var isSelected: Bool { selectedCategory == itemTitle }

    var body: some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                if isSelected {
                    selectedCategory = nil
                } else {
                    selectedCategory = itemTitle
                }
            }
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(isSelected ? itemColor : .gray.opacity(0.3))
                    .frame(width: 100, height: 80)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(isSelected ? itemColor.opacity(0.9) : Color.gray.opacity(0.6), lineWidth: isSelected ? 2 : 1)
                    )
                    .shadow(color: (isSelected ? itemColor : .black).opacity(isSelected ? 0.25 : 0.1), radius: isSelected ? 6 : 2, x: 0, y: isSelected ? 4 : 1)
                VStack(alignment: .center, spacing: 6) {
                    Image(systemName: itemIcon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                        .foregroundStyle(.white)
                        .conditionalSymbolBounce(isSelected)
                    Text(itemTitle.capitalized)
                        .font(.footnote)
                        .foregroundStyle(.white)
                        .fontWeight(isSelected ? .semibold : .regular)
                }
                .padding(8)
            }
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

private extension View {
    @ViewBuilder
    func conditionalSymbolBounce(_ isSelected: Bool) -> some View {
        if #available(iOS 17.0, *) {
            self.symbolEffect(.bounce, value: isSelected)
        } else {
            self
        }
    }
}

#Preview {
    TaskSheet()
}
