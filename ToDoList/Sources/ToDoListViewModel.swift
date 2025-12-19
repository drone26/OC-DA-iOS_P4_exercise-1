import SwiftUI

/// ToDoList ViewModel
final class ToDoListViewModel: ObservableObject {
    // MARK: - Private properties
    
    private let repository: ToDoListRepositoryType
    
    // MARK: - Init
    
    init(repository: ToDoListRepositoryType) {
        self.repository = repository
        self.toDoItems = repository.loadToDoItems()
    }
    
    // MARK: - Outputs
    
    /// Publisher for the list of to-do items.
    @Published var toDoItems: [ToDoItem] = [] {
        didSet {
            repository.saveToDoItems(toDoItems)
        }
    }
    
    /// persisten item filter (All, Done, Not Done)
    @AppStorage("itemFilter") var itemFilter: ItemFilter = ItemFilter.all
    
    // MARK: - Inputs
    
    /// Add a new to-do item with priority and category
    /// - Parameter item: ToDoItem
    func add(item: ToDoItem) {
        toDoItems.append(item)
    }
    
    /// Toggles the completion status of a to-do item.
    /// - Parameter item: ToDoItem
    func toggleTodoItemCompletion(_ item: ToDoItem) {
        if let index = toDoItems.firstIndex(where: { $0.id == item.id }) {
            toDoItems[index].isDone.toggle()
        }
    }
    
    /// Removes a to-do item from the list.
    /// - Parameter item: ToDoItem
    func removeTodoItem(_ item: ToDoItem) {
        toDoItems.removeAll { $0.id == item.id }
    }
    
    /// Apply the filter to update the list.
    /// - Parameter index: ItemFilter
    func applyFilter(at index: ItemFilter) {
        itemFilter = index
    }
    
    /// Contain filtered todo items. Filter is applied to full ToDoItem array
    var filteredToDoItems: [ToDoItem] {
        switch self.itemFilter {
        case .all:
            return toDoItems
        case .done:
            return toDoItems.filter { $0.isDone}
        case .notDone:
            return toDoItems.filter { !$0.isDone }
        }
    }
    
    /// Get filtered items count
    /// - Returns: count of filtered items
    func itemsFilteredCount() -> Int {
        return filteredToDoItems.count
    }
}
