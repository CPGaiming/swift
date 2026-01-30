import Foundation
import SwiftUI

// ViewModel to manage notes
class NotesViewModel: ObservableObject {
    @Published var notes: [Note] = []
    
    private let notesKey = "SavedNotes"
    
    init() {
        loadNotes()
    }
    
    // Add a new note
    func addNote(title: String, content: String, color: String) {
        let newNote = Note(title: title, content: content, color: color)
        notes.insert(newNote, at: 0) // Add to beginning
        saveNotes()
    }
    
    // Update existing note
    func updateNote(note: Note, title: String, content: String, color: String) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].title = title
            notes[index].content = content
            notes[index].color = color
            saveNotes()
        }
    }
    
    // Delete note
    func deleteNote(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
        saveNotes()
    }
    
    // Get color from string
    func getColor(from colorName: String) -> Color {
        switch colorName {
        case "blue":
            return .blue
        case "green":
            return .green
        case "orange":
            return .orange
        case "purple":
            return .purple
        case "pink":
            return .pink
        case "red":
            return .red
        default:
            return .blue
        }
    }
    
    // Save notes to UserDefaults
    private func saveNotes() {
        if let encoded = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(encoded, forKey: notesKey)
        }
    }
    
    // Load notes from UserDefaults
    private func loadNotes() {
        if let savedNotes = UserDefaults.standard.data(forKey: notesKey),
           let decoded = try? JSONDecoder().decode([Note].self, from: savedNotes) {
            notes = decoded
        }
    }
}