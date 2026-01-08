//
//  NoteDetailView.swift
//  Notes-App
//
//  Created by FDC.Kyle-NC-IOS on 08/12/25.
//

import SwiftUI

struct NoteDetailView: View {
    @State private var title: String
    @State private var content: String
    @State private var selectedColor: NoteColor
    
    let note: Note?
    let notesManager: NotesManager
    @Binding var isPresented: Bool
    
    init(note: Note?, notesManager: NotesManager, isPresented: Binding<Bool>) {
        self.note = note
        self.notesManager = notesManager
        self._isPresented = isPresented
        _title = State(initialValue: note?.title ?? "")
        _content = State(initialValue: note?.content ?? "")
        _selectedColor = State(initialValue: note?.color ?? .blue)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Gradient background matching note color
                LinearGradient(
                    colors: selectedColor.gradientColors.map { Color(hex: $0) }.map { $0.opacity(0.1) },
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Color picker
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Note Color")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.secondary)
                            
                            HStack(spacing: 16) {
                                ForEach(NoteColor.allCases, id: \.self) { color in
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                colors: color.gradientColors.map { Color(hex: $0) },
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 40, height: 40)
                                        .overlay(
                                            Circle()
                                                .stroke(selectedColor == color ? Color.primary : Color.clear, lineWidth: 3)
                                        )
                                        .scaleEffect(selectedColor == color ? 1.1 : 1.0)
                                        .onTapGesture {
                                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                                selectedColor = color
                                            }
                                        }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        
                        // Title field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Title")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.secondary)
                            
                            TextField("Enter note title...", text: $title)
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .padding(16)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color(.systemBackground))
                                        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                                )
                        }
                        .padding(.horizontal, 20)
                        
                        // Content field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Content")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.secondary)
                            
                            ZStack(alignment: .topLeading) {
                                if content.isEmpty {
                                    Text("Start writing your note...")
                                        .font(.system(size: 18, design: .rounded))
                                        .foregroundColor(.secondary.opacity(0.5))
                                        .padding(.horizontal, 20)
                                        .padding(.vertical, 16)
                                }
                                
                                TextEditor(text: $content)
                                    .font(.system(size: 18, design: .rounded))
                                    .padding(12)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color(.systemBackground))
                                            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                                    )
                                    .frame(minHeight: 300)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
            .navigationTitle(note != nil ? "Edit Note" : "New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                    .foregroundColor(.secondary)
                }
                
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    if note != nil {
                        Button(role: .destructive) {
                            if let noteToDelete = note {
                                notesManager.deleteNote(noteToDelete)
                                isPresented = false
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                    
                    Button("Save") {
                        saveNote()
                    }
                    .fontWeight(.semibold)
                    .disabled(title.isEmpty && content.isEmpty)
                }
            }
        }
    }
    
    private func saveNote() {
        if let existingNote = note {
            let updatedNote = Note(
                id: existingNote.id,
                title: title.isEmpty ? "Untitled" : title,
                content: content,
                createdAt: existingNote.createdAt,
                updatedAt: Date(),
                color: selectedColor
            )
            notesManager.updateNote(updatedNote)
        } else {
            let newNote = Note(
                title: title.isEmpty ? "Untitled" : title,
                content: content,
                color: selectedColor
            )
            notesManager.addNote(newNote)
        }
        isPresented = false
    }
}

#Preview {
    NoteDetailView(
        note: nil,
        notesManager: NotesManager(),
        isPresented: .constant(true)
    )
}
