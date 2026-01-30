import Foundation

// ViewModel to manage the todo list state and business logic
class TodoViewModel: ObservableObject {
    @Published var todos: [TodoItem] = []
    
    private let todosKey = "SavedTodos"
    
    init() {
        loadTodos()
    }
    
    // Add a new todo
    func addTodo(title: String) {
        let newTodo = TodoItem(title: title)
        todos.append(newTodo)
        saveTodos()
    }
    
    // Toggle todo completion status
    func toggleComplete(todo: TodoItem) {
        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
            todos[index].isCompleted.toggle()
            saveTodos()
        }
    }
    
    // Delete a todo
    func deleteTodo(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
        saveTodos()
    }
    
    // Get count of completed todos
    func completedCount() -> Int {
        return todos.filter { $0.isCompleted }.count
    }
    
    // Get count of pending todos
    func pendingCount() -> Int {
        return todos.filter { !$0.isCompleted }.count
    }
    
    // Save todos to UserDefaults
    private func saveTodos() {
        if let encoded = try? JSONEncoder().encode(todos) {
            UserDefaults.standard.set(encoded, forKey: todosKey)
        }
    }
    
    // Load todos from UserDefaults
    private func loadTodos() {
        if let savedTodos = UserDefaults.standard.data(forKey: todosKey),
           let decoded = try? JSONDecoder().decode([TodoItem].self, from: savedTodos) {
            todos = decoded
        }
    }
}