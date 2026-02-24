import SwiftUI

struct CalendarPage: View {
    @EnvironmentObject private var taskStore: TaskStore
    @State private var selectedDate: Date = Date()
    @State private var showingTaskSheet: Bool = false
    @State private var selectedTask: TaskModel?
    @State private var currentMonth: Date = Date()
    
    private let calendar = Calendar.current
    private let columns = Array(repeating: GridItem(.flexible()), count: 7)
    private let weekdays = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                calendarHeader
                
                monthNavigation
                
                weekdayHeader
                
                calendarGrid
                
                Divider()
                
                tasksSection
            }
            .navigationTitle("Calendar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingTaskSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.mint)
                    }
                }
            }
            .sheet(isPresented: $showingTaskSheet) {
                TaskSheet(selectedDate: selectedDate)
            }
            .sheet(item: $selectedTask) { task in
                TaskDetailSheet(task: task)
            }
        }
    }
    
    private var calendarHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(selectedDate, formatter: dayNameFormatter)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)
                
                Text(selectedDate, formatter: fullDateFormatter)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            let taskCount = taskStore.tasks(for: selectedDate).count
            if taskCount > 0 {
                Text("\(taskCount) task\(taskCount == 1 ? "" : "s")")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.mint)
                    .clipShape(Capsule())
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
    }
    
    private var monthNavigation: some View {
        HStack {
            Button {
                currentMonth = calendar.date(byAdding: .month, value: -1, to: currentMonth) ?? currentMonth
            } label: {
                Image(systemName: "chevron.left")
                    .font(.title3)
                    .foregroundStyle(.mint)
            }
            
            Spacer()
            
            Text(currentMonth, formatter: monthFormatter)
                .font(.headline)
            
            Spacer()
            
            Button {
                currentMonth = calendar.date(byAdding: .month, value: 1, to: currentMonth) ?? currentMonth
            } label: {
                Image(systemName: "chevron.right")
                    .font(.title3)
                    .foregroundStyle(.mint)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
    }
    
    private var weekdayHeader: some View {
        HStack(spacing: 5) {
            ForEach(weekdays, id: \.self) { day in
                Text(day)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.gray)
                    .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 10)
    }
    
    private var calendarGrid: some View {
        let days = daysInMonth()
        let rowIndices = Array(stride(from: 0, to: days.count, by: 7))
        
        return VStack(spacing: 5) {
            ForEach(rowIndices, id: \.self) { weekStart in
                HStack(spacing: 5) {
                    ForEach(0..<7, id: \.self) { day in
                        let dayIndex = weekStart + day
                        if dayIndex < days.count, let date = days[dayIndex] {
                            DayCell(
                                date: date,
                                isSelected: calendar.isDate(date, inSameDayAs: selectedDate),
                                isToday: calendar.isDateInToday(date),
                                hasTasks: taskStore.taskCount(for: date) > 0
                            )
                            .onTapGesture {
                                selectedDate = date
                            }
                        } else {
                            Color.clear
                                .frame(width: 36, height: 50)
                        }
                    }
                }
            }
        }
        .padding(.horizontal, 10)
    }
    
    private func daysInMonth() -> [Date?] {
        guard let monthInterval = calendar.dateInterval(of: .month, for: currentMonth) else {
            return []
        }
        
        var days: [Date?] = []
        
        let firstDayOfMonth = monthInterval.start
        let firstWeekday = calendar.component(.weekday, from: firstDayOfMonth)
        
        for _ in 1..<firstWeekday {
            days.append(nil)
        }
        
        var currentDate = firstDayOfMonth
        while currentDate < monthInterval.end {
            days.append(currentDate)
            currentDate = calendar.date(byAdding: .day, value: 1, to: currentDate) ?? currentDate
        }
        
        return days
    }
    
    private var tasksSection: some View {
        Group {
            let tasks = taskStore.tasks(for: selectedDate)
            
            if tasks.isEmpty {
                emptyTasksView
            } else {
                List {
                    ForEach(tasks.sorted(by: { $0.date < $1.date })) { task in
                        TaskRowView(task: task)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selectedTask = task
                            }
                    }
                    .onDelete { indexSet in
                        let sortedTasks = tasks.sorted(by: { $0.date < $1.date })
                        for index in indexSet {
                            let taskToDelete = sortedTasks[index]
                            taskStore.deleteTask(taskToDelete)
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
    }
    
    private var emptyTasksView: some View {
        VStack(spacing: 15) {
            Spacer()
            
            Image(systemName: "calendar.badge.plus")
                .font(.system(size: 50))
                .foregroundStyle(.gray.opacity(0.4))
            
            Text("No tasks for this day")
                .font(.headline)
                .foregroundStyle(.gray.opacity(0.6))
            
            Button {
                showingTaskSheet = true
            } label: {
                Text("Add Task")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.mint)
            }
            
            Spacer()
        }
    }
    
    private var dayNameFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter
    }
    
    private var fullDateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d, yyyy"
        return formatter
    }
    
    private var monthFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter
    }
}

struct DayCell: View {
    let date: Date
    let isSelected: Bool
    let isToday: Bool
    let hasTasks: Bool
    
    private let calendar = Calendar.current
    
    var body: some View {
        VStack(spacing: 4) {
            Text("\(calendar.component(.day, from: date))")
                .font(.system(size: 16, weight: isSelected ? .bold : .regular))
                .foregroundColor(isSelected ? .white : (isToday ? .mint : .primary))
                .frame(width: 36, height: 36)
                .background(
                    Circle()
                        .fill(isSelected ? Color.mint : (isToday ? Color.mint.opacity(0.2) : Color.clear))
                )
            
            if hasTasks {
                Circle()
                    .fill(isSelected ? Color.white : Color.mint)
                    .frame(width: 6, height: 6)
            } else {
                Circle()
                    .fill(Color.clear)
                    .frame(width: 6, height: 6)
            }
        }
        .frame(height: 50)
    }
}

struct TaskRowView: View {
    let task: TaskModel
    @EnvironmentObject private var taskStore: TaskStore
    
    var body: some View {
        HStack(spacing: 12) {
            Button {
                taskStore.toggleTaskCompletion(task)
            } label: {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(task.isCompleted ? .green : .gray.opacity(0.4))
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.headline)
                    .foregroundStyle(task.isCompleted ? .gray : .primary)
                    .strikethrough(task.isCompleted)
                
                HStack(spacing: 8) {
                    Label(task.category, systemImage: task.categoryIcon)
                        .font(.caption)
                        .foregroundStyle(task.categoryColor)
                    
                    Text("•")
                        .foregroundStyle(.gray)
                    
                    Text(task.priorityText)
                        .font(.caption)
                        .foregroundStyle(task.priorityColor)
                }
            }
            
            Spacer()
            
            if !task.taskDescription.isEmpty {
                Image(systemName: "text.alignleft")
                    .font(.caption)
                    .foregroundStyle(.gray.opacity(0.5))
            }
        }
        .padding(.vertical, 8)
    }
}

struct TaskDetailSheet: View {
    let theTask: TaskModel
    @Environment(\.dismiss) private var dismiss
    @State private var isCompleted: Bool
    @EnvironmentObject private var taskStore: TaskStore
    
    init(task: TaskModel) {
        self.theTask = task
        _isCompleted = State(initialValue: task.isCompleted)
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        Image(systemName: theTask.categoryIcon)
                            .font(.title)
                            .foregroundStyle(theTask.categoryColor)
                            .frame(width: 50, height: 50)
                            .background(theTask.categoryColor.opacity(0.15))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(theTask.title)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            HStack {
                                Text(theTask.category)
                                    .font(.subheadline)
                                    .foregroundStyle(theTask.categoryColor)
                                Text("•")
                                Text(theTask.priorityText)
                                    .font(.subheadline)
                                    .foregroundStyle(theTask.priorityColor)
                            }
                        }
                        
                        Spacer()
                    }
                    
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Date & Time", systemImage: "calendar")
                            .font(.headline)
                            .foregroundStyle(.mint)
                        
                        Text(theTask.date, formatter: fullDateFormatter)
                            .font(.body)
                    }
                    
                    if !theTask.taskDescription.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Description", systemImage: "text.alignleft")
                                .font(.headline)
                                .foregroundStyle(.mint)
                            
                            Text(theTask.taskDescription)
                                .font(.body)
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    Toggle(isOn: $isCompleted) {
                        Label("Completed", systemImage: isCompleted ? "checkmark.circle.fill" : "circle")
                            .font(.headline)
                    }
                    .tint(.green)
                    .onChange(of: isCompleted) { newValue in
                        taskStore.toggleTaskCompletion(theTask)
                    }
                }
                .padding(20)
            }
            .navigationTitle("Task Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(role: .destructive) {
                        taskStore.deleteTask(theTask)
                        dismiss()
                    } label: {
                        Image(systemName: "trash")
                    }
                }
            }
        }
    }
    
    private var fullDateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d, yyyy 'at' h:mm a"
        return formatter
    }
}

#Preview {
    CalendarPage()
        .environmentObject(TaskStore.preview)
}
