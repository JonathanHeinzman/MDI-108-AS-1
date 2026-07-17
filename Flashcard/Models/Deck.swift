//
//  Deck.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/8/26.
//

import Foundation

struct Deck: Identifiable, Codable, Equatable{
    
    var id: UUID
    var name: String
    var cards: [Card]
    
    init(id: UUID = UUID(), name: String, cards: [Card]) {
        self.id = id
        self.name = name
        self.cards = cards
    }
}
