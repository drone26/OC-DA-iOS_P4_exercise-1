@testable import ToDoList
import Foundation

/// Class to mock ToDoListRepository. In-memory storage (array) used
final class MockToDoListRepository: ToDoListRepositoryType {
    var mockToDoItems: [ToDoItem]

    init(initialItems: [ToDoItem] = []) {
        self.mockToDoItems = initialItems
    }

    func loadToDoItems() -> [ToDoItem] {
        return mockToDoItems
    }

    func saveToDoItems(_ items: [ToDoItem]) {
        mockToDoItems = items
    }
}
