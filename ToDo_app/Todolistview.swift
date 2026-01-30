import SwiftUI

struct TodoListView: View {
    @StateObject private var viewModel = TodoViewModel()
    @State private var newTodoTitle = ""
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationView {
            VStack {
                // Statistics section
                HStack(spacing: 20) {
                    StatCard(title: "Total", count: viewModel.todos.count, color: .blue)
                    StatCard(title: "Pending", count: viewModel.pendingCount(), color: .orange)
                    StatCard(title: "Done", count: viewModel.completedCount(), color: .green)
                }
                .padding()
                
                // Todo list
                if viewModel.todos.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "checklist")
                            .font(.system(size: 80))
                            .foregroundColor(.gray)
                        Text("No todos yet!")
                            .font(.title2)
                            .foregroundColor(.gray)
                        Text("Tap the + button to add your first task")
                            .foregroundColor(.gray)
                    }
                    .frame(maxHeight: .infinity)
                } else {
                    List {
                        ForEach(viewModel.todos) { todo in
                            TodoRowView(todo: todo, viewModel: viewModel)
                        }
                        .onDelete(perform: viewModel.deleteTodo)
                    }
                    .listStyle(InsetGroupedListStyle())
                }
            }
            .navigationTitle("My Todos")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddSheet = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddTodoView(viewModel: viewModel, isPresented: $showingAddSheet)
            }
        }
    }
}

// Row view for each todo item
struct TodoRowView: View {
    let todo: TodoItem
    let viewModel: TodoViewModel
    
    var body: some View {
        HStack {
            Button(action: {
                viewModel.toggleComplete(todo: todo)
            }) {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(todo.isCompleted ? .green : .gray)
                    .font(.title2)
            }
            .buttonStyle(PlainButtonStyle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(todo.title)
                    .strikethrough(todo.isCompleted)
                    .foregroundColor(todo.isCompleted ? .gray : .primary)
                
                Text(todo.createdAt, style: .date)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

// Statistics card view
struct StatCard: View {
    let title: String
    let count: Int
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Text("\(count)")
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(color)
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(color.opacity(0.1))
        .cornerRadius(12)
    }
}

// Add todo sheet view
struct AddTodoView: View {
    let viewModel: TodoViewModel
    @Binding var isPresented: Bool
    @State private var todoTitle = ""
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                TextField("Enter todo title", text: $todoTitle)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                    .focused($isTextFieldFocused)
                    .onAppear {
                        isTextFieldFocused = true
                    }
                
                Spacer()
            }
            .navigationTitle("New Todo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add") {
                        if !todoTitle.trimmingCharacters(in: .whitespaces).isEmpty {
                            viewModel.addTodo(title: todoTitle)
                            isPresented = false
                        }
                    }
                    .disabled(todoTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                    .fontWeight(.bold)
                }
            }
        }
    }
}

// Preview
struct TodoListView_Previews: PreviewProvider {
    static var previews: some View {
        TodoListView()
    }
}