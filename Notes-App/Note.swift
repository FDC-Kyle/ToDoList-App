//
//  Note.swift
//  Notes-App
//
//  Created by FDC.Kyle-NC-IOS on 08/12/25.
//

import Foundation

struct Note: Identifiable, Codable {
    var id: UUID
    var title: String
    var content: String
    var createdAt: Date
    var updatedAt: Date
    var color: NoteColor
    
    init(id: UUID = UUID(), title: String, content: String, createdAt: Date = Date(), updatedAt: Date = Date(), color: NoteColor = .blue) {
        self.id = id
        self.title = title
        self.content = content
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.color = color
    }
}

enum NoteColor: String, Codable, CaseIterable {
    case blue = "blue"
    case purple = "purple"
    case pink = "pink"
    case orange = "orange"
    case green = "green"
    case teal = "teal"
    
    var gradientColors: [String] {
        switch self {
        case .blue:
            return ["#667eea", "#764ba2"]
        case .purple:
            return ["#f093fb", "#f5576c"]
        case .pink:
            return ["#4facfe", "#00f2fe"]
        case .orange:
            return ["#fa709a", "#fee140"]
        case .green:
            return ["#30cfd0", "#330867"]
        case .teal:
            return ["#a8edea", "#fed6e3"]
        }
    }
}
