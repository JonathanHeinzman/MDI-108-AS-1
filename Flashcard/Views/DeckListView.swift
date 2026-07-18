//
//  DeckListView.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/6/26.
//

import SwiftUI

struct DeckListView: View {
    
    @EnvironmentObject var store: DeckStore
    
    @AppStorage("fontSize") private var fontSize: Double = 18
    
    @State private var showingAddDeck = false
    
    var body: some View {
        
        List {
            Section("Decks") {
                ForEach(store.decks) { deck in
                    
                    NavigationLink {
                        DeckDetailView(deckID: deck.id)
                        
                    } label: {
                        VStack {
                            Text(deck.name)
                                .font(.system(size: fontSize))
                            
                            Text("\(deck.cards.count) cards")
                        }
                    }
                }
                .onDelete(perform: store.deleteDeck)
            }
        }
        .navigationTitle("My Decks")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    SettingsView()
                } label: {
                    Image(systemName: "gear")
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingAddDeck = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddDeck) {
            AddDeckView()
                .environmentObject(store)
        }
    }
}


#Preview {
    NavigationStack {
        DeckListView()
        
    }.environmentObject(DeckStore())
}
