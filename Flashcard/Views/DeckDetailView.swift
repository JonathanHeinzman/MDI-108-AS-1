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
        List{
            if let deck {
                Section("Cards"){
                    if deck.cards.isEmpty {
                        Text("No cards in this deck")
                    } else {
                        ForEach(deck.cards) { card in
                            VStack{
                                Text(card.front)
                                Text(card.back)
                            }
                        }.onDelete { offsets in
                                store.deleteCard(in: deckID, at: offsets)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        DeckDetailView(deckID: UUID()).environmentObject(DeckStore())
    }
}
