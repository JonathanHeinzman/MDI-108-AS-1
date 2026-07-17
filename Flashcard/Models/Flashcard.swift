//
//  FlashcardModel.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/6/26.
//

import Foundation

// CHALLENGE 1 : Create a model that uses an id and has the following values: name and cards ( cards is a collection of strings - for now )
// CHALLENGE 2 : Create a model for cards all the cards need the following values: id, front(Question), and back(Answer)

// Protocol is a set of rules (Identifiable, Codeable, Equatable, etc.)

// Codable:
//  -> Decodable -> JSON(DATA) = Swift
//  -> Encodable -> Swift(Object) = JSON(DATA)

// Equatable = Compare

struct Card: Identifiable, Codable, Equatable{
    
    var id: UUID
    var front: String
    var back: String
    
    
    init(id: UUID = UUID(), front: String, back: String){
        self.id = id
        self.front = front
        self.back = back
    }
    
}



