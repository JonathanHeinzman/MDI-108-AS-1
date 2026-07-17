//
//  StudyView.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/6/26.
//

import SwiftUI

struct StudyView: View {
    
    let deck: Deck
    
    @AppStorage("shuffleCards") private var shuffleCards = true
    @AppStorage("showBackFirst") private var showBackFirst: Bool = true
    @AppStorage("cardsPerSession") private var cardsPerSession: Int = 10
    
    @State var index: Int = 0
    @State var isFlipped: Bool = true
    @State var sessionCards: [Card] = []
    
    var body: some View {
        VStack{
            if sessionCards.isEmpty {
                Text("No cards in this deck")
            } else {
                Text("\(index+1) / \(sessionCards.count)")
                ZStack{
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.thinMaterial)
                        .frame(height:220)
                        
                    Text("\(currentText)")
                        
                }.onTapGesture {apGesture in
                        isFlipped.toggle()
                }
                HStack{
                    Button("Previous"){
                        prev()
                    }
                    .disabled(index == 0)
                    .buttonStyle(.borderedProminent)
                    
                    
                    Button(isFlipped ? "Show Front" : "Show Back"){
                        isFlipped.toggle()
                    }
                    .buttonStyle(.borderedProminent)
                    
                    Button("Next"){
                        next()
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(index == sessionCards.count - 1)
                }
            }
            
        }
        .navigationTitle(deck.name)
        .onAppear{
            startSession()
        }
        .onChange(of: cardsPerSession){_ in startSession()}
        .onChange(of: shuffleCards){_ in startSession()}
        .onChange(of: showBackFirst){_ in isFlipped = false}
    }
    
    var currentText: String {
        guard !sessionCards.isEmpty else { return "" }
        
        let card = sessionCards[index]
        let showingFront = showBackFirst ? isFlipped : !isFlipped
        
        return showingFront ? card.front : card.back
    }
    
    func startSession() {
        var cards = deck.cards
        
        if shuffleCards {cards.shuffle()}
        
        let limit = min(cardsPerSession, cards.count)
        
        sessionCards = Array(cards.prefix(limit))
                             
        index = 0
        isFlipped = false
    }
    
    func next(){
        if index < sessionCards.count - 1{
            index += 1
            isFlipped = false
        }
    }
    
    func prev(){
        if index > 0 {
            index -= 1
            isFlipped = false
        }
    }
}

#Preview {
    NavigationStack {
        StudyView(deck: Deck(
            name: "Math",
            cards: [
                Card(front: "What is 2+2?", back: "4"),
                Card(front: "What is 2x2?", back: "4"),
                Card(front: "What is 2/2?", back: "1")
            ]
        ))
    }
}
