import SwiftUI
import Combine

class TaskStore: ObservableObject {
    @Published var tasks: [TaskModel] = []
    
    private let userDefaultsKey = "savedTasks"
    
    init() {
        loadTasks()
    }
    
    func addTask(_ task: TaskModel) {
        tasks.append(task)
        saveTasks()
    }
    
    func deleteTask(_ task: TaskModel) {
        tasks.removeAll { $0.id == task.id }
        saveTasks()
    }
    
    func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
        saveTasks()
    }
    
    func toggleTaskCompletion(_ task: TaskModel) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].isCompleted.toggle()
            saveTasks()
        }
    }
    
    func tasks(for date: Date) -> [TaskModel] {
        let calendar = Calendar.current
        return tasks.filter { calendar.isDate($0.date, inSameDayAs: date) }
    }
    
    func datesWithTasks() -> Set<Date> {
        let calendar = Calendar.current
        var dates = Set<Date>()
        for task in tasks {
            let startOfDay = calendar.startOfDay(for: task.date)
            dates.insert(startOfDay)
        }
        return dates
    }
    
    func taskCount(for date: Date) -> Int {
        tasks(for: date).count
    }
    
    private func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
    
    private func loadTasks() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let decoded = try? JSONDecoder().decode([TaskModel].self, from: data) {
            tasks = decoded
        }
    }
}

extension TaskStore {
    static var preview: TaskStore {
        let store = TaskStore()
        store.tasks = [
            TaskModel(title: "Study Swift", category: "Study", date: Date(), priority: 2, taskDescription: "Learn SwiftUI"),
            TaskModel(title: "Gym Workout", category: "Traning", date: Date(), priority: 1, taskDescription: "Leg day"),
            TaskModel(title: "Read Quran", category: "Quran", date: Calendar.current.date(byAdding: .day, value: 1, to: Date())!, priority: 0)
        ]
        return store
    }
}
