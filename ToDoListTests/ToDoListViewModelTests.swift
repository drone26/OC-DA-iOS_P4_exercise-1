import XCTest
import Combine
@testable import ToDoList

final class ToDoListViewModelTests: XCTestCase {
    // Properties
    private var viewModel: ToDoListViewModel!
    private var repository: MockToDoListRepository!
    
    // Setup test environnement
    override func setUp() {
        super.setUp()
        repository = MockToDoListRepository()
        viewModel = ToDoListViewModel(repository: repository)
    }
    
    // Tear Down test environnement
    override func tearDown() {
        viewModel = nil
        repository = nil
        super.tearDown()
    }
    
    /// Test to add a Todo item
    func testAddTodoItem() {
        // Given
        let item = ToDoItem(title: "Test Task")
        
        // When
        viewModel.add(item: item)
        
        // Then
        XCTAssertEqual(viewModel.toDoItems.count, 1)
        XCTAssertTrue(viewModel.toDoItems[0].title == "Test Task")
    }
    
    /// Test to toogle an item completion status
    func testToggleTodoItemCompletion() {
        // Given
        let item = ToDoItem(title: "Test Task")
        viewModel.add(item: item)
        
        // When
        viewModel.toggleTodoItemCompletion(item)
        
        // Then
        XCTAssertTrue(viewModel.toDoItems[0].isDone)
    }
    
    /// Test to remove a todo item
    func testRemoveTodoItem() {
        // Given
        let item = ToDoItem(title: "Test Task")
        viewModel.toDoItems.append(item)
        
        // When
        viewModel.removeTodoItem(item)
        
        // Then
        XCTAssertTrue(viewModel.toDoItems.isEmpty)
    }
    
    /// Test to filter todo items - 3 cases (All, Done, Not done)
    func testFilteredToDoItems() {
        // Given
        let item1 = ToDoItem(title: "Task 1", isDone: true)
        let item2 = ToDoItem(title: "Task 2", isDone: false)
        viewModel.add(item: item1)
        viewModel.add(item: item2)
        
        // When
        viewModel.applyFilter(at: ItemFilter.all)
        // Then
        XCTAssertEqual(viewModel.itemsFilteredCount(), 2)
        
        // When
        viewModel.applyFilter(at: ItemFilter.done)
        // Then
        XCTAssertEqual(viewModel.itemsFilteredCount(), 1)
        
        // When
        viewModel.applyFilter(at: ItemFilter.notDone)
        // Then
        XCTAssertEqual(viewModel.itemsFilteredCount(), 1)
    }
}
