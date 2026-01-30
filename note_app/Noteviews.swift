import SwiftUI

// Add new note view
struct AddNoteView: View {
    @ObservedObject var viewModel: NotesViewModel
    @Binding var isPresented: Bool
    
    @State private var title = ""
    @State private var content = ""
    @State private var selectedColor = "blue"
    
    let colors = ["blue", "green", "orange", "purple", "pink", "red"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Note Details")) {
                    TextField("Title", text: $title)
                    
                    TextEditor(text: $content)
                        .frame(height: 200)
                }
                
                Section(header: Text("Choose Color")) {
                    HStack(spacing: 20) {
                        ForEach(colors, id: \.self) { color in
                            Circle()
                                .fill(viewModel.getColor(from: color))
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Circle()
                                        .stroke(Color.primary, lineWidth: selectedColor == color ? 3 : 0)
                                )
                                .onTapGesture {
                                    selectedColor = color
                                }
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        if !title.isEmpty {
                            viewModel.addNote(title: title, content: content, color: selectedColor)
                            isPresented = false
                        }
                    }
                    .disabled(title.isEmpty)
                    .fontWeight(.bold)
                }
            }
        }
    }
}

// Note detail/edit view
struct NoteDetailView: View {
    let note: Note
    @ObservedObject var viewModel: NotesViewModel
    @Environment(\.dismiss) var dismiss
    
    @State private var isEditing = false
    @State private var editTitle: String
    @State private var editContent: String
    @State private var editColor: String
    @State private var showingDeleteAlert = false
    
    let colors = ["blue", "green", "orange", "purple", "pink", "red"]
    
    init(note: Note, viewModel: NotesViewModel) {
        self.note = note
        self.viewModel = viewModel
        _editTitle = State(initialValue: note.title)
        _editContent = State(initialValue: note.content)
        _editColor = State(initialValue: note.color)
    }
    
    var body: some View {
        ZStack {
            viewModel.getColor(from: editColor).opacity(0.1)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    if isEditing {
                        // Edit mode
                        VStack(alignment: .leading, spacing: 15) {
                            TextField("Title", text: $editTitle)
                                .font(.title)
                                .fontWeight(.bold)
                            
                            TextEditor(text: $editContent)
                                .frame(minHeight: 300)
                                .padding(8)
                                .background(Color(.systemBackground))
                                .cornerRadius(10)
                            
                            // Color picker
                            HStack(spacing: 15) {
                                Text("Color:")
                                    .fontWeight(.medium)
                                
                                ForEach(colors, id: \.self) { color in
                                    Circle()
                                        .fill(viewModel.getColor(from: color))
                                        .frame(width: 35, height: 35)
                                        .overlay(
                                            Circle()
                                                .stroke(Color.primary, lineWidth: editColor == color ? 3 : 0)
                                        )
                                        .onTapGesture {
                                            editColor = color
                                        }
                                }
                            }
                        }
                    } else {
                        // View mode
                        VStack(alignment: .leading, spacing: 15) {
                            Text(note.title)
                                .font(.title)
                                .fontWeight(.bold)
                            
                            Text(note.createdAt, style: .date)
                                .font(.caption)
                                .foregroundColor(.secondary)
                            
                            Divider()
                            
                            Text(note.content)
                                .font(.body)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                if isEditing {
                    Button("Save") {
                        viewModel.updateNote(note: note, title: editTitle, content: editContent, color: editColor)
                        isEditing = false
                    }
                    .fontWeight(.bold)
                } else {
                    Button("Edit") {
                        isEditing = true
                    }
                }
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    showingDeleteAlert = true
                }) {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }
        }
        .alert("Delete Note", isPresented: $showingDeleteAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                if let index = viewModel.notes.firstIndex(where: { $0.id == note.id }) {
                    viewModel.deleteNote(at: IndexSet(integer: index))
                    dismiss()
                }
            }
        } message: {
            Text("Are you sure you want to delete this note?")
        }
    }
}