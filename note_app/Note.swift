import Foundation

// Model for a single note
struct Note: Identifiable, Codable {
    var id = UUID()
    var title: String
    var content: String
    var createdAt: Date
    var color: String // Store color as string
    
    init(title: String, content: String, color: String = "blue") {
        self.title = title
        self.content = content
        self.createdAt = Date()
        self.color = color
    }
}