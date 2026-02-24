import SwiftUI

protocol TaskCategoryProviding {
    func fetchCategories() -> [TaskCategoryT]
}

struct TaskCategoryService: TaskCategoryProviding {
    func fetchCategories() -> [TaskCategoryT] {
        return [
            TaskCategoryT(title: "Study & Education", counter: "0/0", iconName: "book.fill", iconColor: .blue),
            TaskCategoryT(title: "Work & Daily Tasks", counter: "0/0", iconName: "briefcase.fill", iconColor: .brown),
            TaskCategoryT(title: "Training & Gym", counter: "0/0", iconName: "dumbbell.fill", iconColor: .orange),
            TaskCategoryT(title: "Family & Duties", counter: "0/0", iconName: "heart.fill", iconColor: .pink),
            TaskCategoryT(title: "Quran & Religious", counter: "0/0", iconName: "moon.fill", iconColor: .indigo),
            TaskCategoryT(title: "Others", counter: "0/0", iconName: "ellipsis.circle.fill", iconColor: .black)
        ]
    }
}
