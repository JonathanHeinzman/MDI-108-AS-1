//
//  DeckListView.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/6/26.
//

import SwiftUI

struct DeckListView: View {
    
    
    @EnvironmentObject var store: DeckStore
    
    // Apply text font size to deck
    @AppStorage("fontSize") private var fontSize: Double = 18
    
    var body: some View {
        
        List{
            Section("Decks"){
                ForEach(store.decks) {
                    deck in
                    
                    NavigationLink{
                        // This is a new view
                        StudyView(deck: deck)
                        
                    } label: {
                        VStack{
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
                NavigationLink{
                    // Another View
                    SettingsView()
                } label:{
                    Image(systemName: "gear")
                }
            }
        }
    }
}


#Preview {
    NavigationStack {
        DeckListView()
        
    }.environmentObject(DeckStore())
}
