import SwiftUI

/// Main view of ToDoList app
struct ToDoListView: View {
    // Source of truth of the ToDoList app
    @ObservedObject var viewModel: ToDoListViewModel
    // Title of a new ToDo item
    @State private var newTodoTitle = ""
    // Status if new todo title item is empty
    @State private var isShowingAlert = false
    // Status to show adding button
    @State private var isAddingTodo = false
    
    // New state for filter index
    @State private var itemFilterSelector: ItemFilter = .all
        
    var body: some View {
        NavigationView {
            VStack {
                // Filter selector
                Picker("To-Do List Selector", selection: $itemFilterSelector) {
                    ForEach(ItemFilter.allCases, id: \.self) { selector in
                        Text(selector.title)
                            .tag(selector)
                    }
                }
                // Apply filter to display filtered items in case of the filter selection
                .onChange(of: itemFilterSelector) {
                    viewModel.applyFilter(at: itemFilterSelector)
                }
                // Change picker focus in case of the filter selection
                .onAppear { itemFilterSelector = viewModel.itemFilter }
                .pickerStyle(.segmented)

                
                // List of tasks
                List {
                    ForEach(viewModel.filteredToDoItems) { item in
                        HStack {
                            Button(action: {
                                viewModel.toggleTodoItemCompletion(item)
                            }) {
                                Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                                    .resizable()
                                    .frame(width: 25, height: 25)
                                    .foregroundColor(item.isDone ? .green : .primary)
                            }
                            Text(item.title)
                                .font(item.isDone ? .subheadline : .body)
                                .strikethrough(item.isDone)
                                .foregroundColor(item.isDone ? .gray : .primary)
                        }
                    }
                    .onDelete { indices in
                        indices.forEach { index in
                            let item = viewModel.toDoItems[index]
                            viewModel.removeTodoItem(item)
                        }
                    }
                }
                
                // Sticky bottom view for adding todos
                if isAddingTodo {
                    HStack {
                        TextField("Enter Task Title", text: $newTodoTitle)
                            .padding(.leading)

                        Spacer()
                        
                        Button(action: {
                            if newTodoTitle.isEmpty {
                                isShowingAlert = true
                            } else {
                                viewModel.add(
                                    item: .init(
                                        title: newTodoTitle
                                    )
                                )
                                newTodoTitle = "" // Reset newTodoTitle to empty.
                                isAddingTodo = false // Close the bottom view after adding
                            }
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .resizable()
                                .frame(width: 30, height: 30)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                }
                
                // Button to toggle the bottom add view
                Button(action: {
                    isAddingTodo.toggle()
                }) {
                    Text(isAddingTodo ? "Close" : "Add Task")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                        .shadow(radius: 5)
                }
                .padding()
            }
            .navigationBarTitle("To-Do List")
            .navigationBarItems(trailing: EditButton())
        }
    }
}

struct ToDoListView_Previews: PreviewProvider {
    static var previews: some View {
        ToDoListView(
            viewModel: ToDoListViewModel(
                repository: ToDoListRepository()
            )
        )
    }
}
