import SwiftUI

struct TaskCategoryT: Identifiable, Hashable {
    let id: UUID
    var title: String
    var counter: String
    var iconName: String
    var iconColor: Color

    init(id: UUID = UUID(), title: String, counter: String, iconName: String, iconColor: Color) {
        self.id = id
        self.title = title
        self.counter = counter
        self.iconName = iconName
        self.iconColor = iconColor
    }
}
