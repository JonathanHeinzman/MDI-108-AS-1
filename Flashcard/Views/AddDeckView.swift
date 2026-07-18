//
//  AddDeckView.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/8/26.
//

import SwiftUI

struct AddDeckView: View {
    @EnvironmentObject var store: DeckStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
            }
            .navigationTitle("New Deck")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        let trimmed = name.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        )
                        
                        guard !trimmed.isEmpty else { return }
                        
                        store.addDeck(name: trimmed)
                        dismiss()
                    }
                    .disabled(
                        name.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        ).isEmpty
                    )
                }
            }
        }
    }
}

#Preview {
    AddDeckView()
        .environmentObject(DeckStore())
}
