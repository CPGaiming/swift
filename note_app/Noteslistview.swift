import SwiftUI

struct NotesListView: View {
    @StateObject private var viewModel = NotesViewModel()
    @State private var showingAddNote = false
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                if viewModel.notes.isEmpty {
                    // Empty state
                    VStack(spacing: 20) {
                        Image(systemName: "note.text")
                            .font(.system(size: 80))
                            .foregroundColor(.gray)
                        Text("No notes yet")
                            .font(.title2)
                            .foregroundColor(.gray)
                        Text("Tap + to create your first note")
                            .foregroundColor(.gray)
                    }
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 15) {
                            ForEach(viewModel.notes) { note in
                                NavigationLink(destination: NoteDetailView(note: note, viewModel: viewModel)) {
                                    NoteCardView(note: note, viewModel: viewModel)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("My Notes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddNote = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddNote) {
                AddNoteView(viewModel: viewModel, isPresented: $showingAddNote)
            }
        }
    }
}

// Note card for grid view
struct NoteCardView: View {
    let note: Note
    let viewModel: NotesViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(note.title)
                .font(.headline)
                .foregroundColor(.primary)
                .lineLimit(1)
            
            Text(note.content)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(4)
            
            Spacer()
            
            Text(note.createdAt, style: .date)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(height: 150)
        .padding()
        .background(viewModel.getColor(from: note.color).opacity(0.2))
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(viewModel.getColor(from: note.color), lineWidth: 2)
        )
    }
}

struct NotesListView_Previews: PreviewProvider {
    static var previews: some View {
        NotesListView()
    }
}