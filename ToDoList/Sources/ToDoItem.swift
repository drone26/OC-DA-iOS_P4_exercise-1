import Foundation

// Struct of a ToDo item
struct ToDoItem: Equatable, Codable, Identifiable {
    var id = UUID()
    var title: String
    var isDone: Bool = false
}

// Enumerate item filter
enum ItemFilter: Int, CaseIterable {
    case all = 0
    case done = 1
    case notDone = 2
    
    // title for all cases
    var title: String {
        switch self {
        case .all: return "All"
        case .done: return "Done"
        case .notDone: return "Not Done"
        }
    }
}
