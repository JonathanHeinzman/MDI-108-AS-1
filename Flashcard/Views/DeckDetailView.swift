//
//  DeckDetailView.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/8/26.
//

import SwiftUI

struct DeckDetailView: View {
    @EnvironmentObject var store: DeckStore
    
    let deckID: UUID
    
    @State private var showingAddCard = false
    
    var body: some View {
        let deck = store.deck(for: deckID)
        
        List {
            if let deck {
                Section("Cards") {
                    if deck.cards.isEmpty {
                        Text("No cards in this deck")
                    } else {
                        ForEach(deck.cards) { card in
                            VStack(alignment: .leading) {
                                Text(card.front)
                                    .font(.headline)
                                
                                Text(card.back)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .onDelete { offsets in
                            store.deleteCard(in: deckID, at: offsets)
                        }
                    }
                }
            }
        }
        .navigationTitle(deck?.name ?? "Deck")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingAddCard = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            
            if let deck, !deck.cards.isEmpty {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        StudyView(deck: deck)
                    } label: {
                        Image(systemName: "play.fill")
                    }
                }
            }
        }
        .sheet(isPresented: $showingAddCard) {
            AddCardView(deckID: deckID)
                .environmentObject(store)
        }
    }
}

#Preview {
    NavigationStack {
        DeckDetailView(deckID: UUID())
            .environmentObject(DeckStore())
    }
}
