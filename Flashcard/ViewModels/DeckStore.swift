//
//  DeckStore.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/6/26.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class DeckStore: ObservableObject {
    
    @Published var decks: [Deck] = [] {
        didSet {
            save()
        }
    }
    
    // call our service
    private let store = FileStore(fileName: "decks.json")
    
    init(){
        load()
        
        if decks.isEmpty {
            decks = sampleDecks
        }
    }
    
    private func load(){
        // Try and Catch
        
        do {
            decks = try store.load([Deck].self)
        }catch {
            decks = []
        }
    }
    
    private func save(){
        do {
            try store.save(decks)
        }catch {
            print("Could not save", error.localizedDescription)
        }
    }
    
    // MARK: DECK CRUD OPERATIONS
    
    // Search for a specific deck
    func deck(for deckID:UUID) -> Deck?{
        decks.first(where: { $0.id == deckID })
    }
    
    // Add a new deck the user provides the name
    func addDeck(name:String){
        let newDeck = Deck(name: name, cards: [])
        decks.append(newDeck)
    }
    
    // Delete a deck, it uses the offset(indexSet) from the List(SwiftUI)
    func deleteDeck(at offsets:IndexSet){
        decks.remove(atOffsets: offsets)
    }
    
    // MARK: CARDS CRUD OPERATION
    
    func addCard(to deckID:UUID, front: String, back: String){
        
        guard let i = decks.firstIndex(where: { $0.id == deckID}) else {
            return
        }
        decks[i].cards.append(Card(front: front, back: back))
        
    }
    
    // When you use names = Labels Argument
    // When you use _ = Position Argument
    func deleteCard(in deckID:UUID, at offset:IndexSet){
        guard let i = decks.firstIndex(where: { $0.id == deckID }) else {
            return
        }
        decks[i].cards.remove(atOffsets: offset)
    }
    
    let sampleDecks:[Deck] = [
        Deck(
            name: "Math",
            cards: [
                Card(front: "What is 2+2?", back: "4"),
                Card(front: "What is 2x2?", back: "4"),
                Card(front: "What is 2/2?", back: "1")
            ]
        ),
        Deck(
            name: "Swift",
            cards: [
                Card(front: "var vs. let", back: "one is a constant"),
                Card(front: "What's an API", back: "Application Programming Interface / A service"),
                Card(front: "What's an Array", back: "A collection of data")
            ]
        )
    ]
    
}
