import SwiftUI

struct TaskModel: Identifiable, Codable, Hashable {
    let id: UUID
    var title: String
    var category: String
    var date: Date
    var priority: Int
    var taskDescription: String
    var isCompleted: Bool

    init(
        id: UUID = UUID(),
        title: String,
        category: String,
        date: Date,
        priority: Int = 0,
        taskDescription: String = "",
        isCompleted: Bool = false
    ) {
        self.id = id
        self.title = title
        self.category = category
        self.date = date
        self.priority = priority
        self.taskDescription = taskDescription
        self.isCompleted = isCompleted
    }

    var priorityText: String {
        switch priority {
        case 0: return "Low"
        case 1: return "Medium"
        case 2: return "High"
        default: return "Low"
        }
    }

    var priorityColor: Color {
        switch priority {
        case 0: return .green
        case 1: return .orange
        case 2: return .red
        default: return .green
        }
    }

    var categoryColor: Color {
        switch category.lowercased() {
        case "study": return .blue
        case "work": return .brown
        case "traning": return .orange
        case "family": return .pink
        case "quran": return .indigo
        default: return .black
        }
    }

    var categoryIcon: String {
        switch category.lowercased() {
        case "study": return "book.fill"
        case "work": return "briefcase.fill"
        case "traning": return "dumbbell.fill"
        case "family": return "heart.fill"
        case "quran": return "moon.fill"
        default: return "ellipsis.circle.fill"
        }
    }
}
