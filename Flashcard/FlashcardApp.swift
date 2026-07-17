//
//  FlashcardApp.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/6/26.
//

import SwiftUI

@main
struct FlashcardApp: App {
    
    // VIEWMODEL RIGHT NOW STORES THE DUMMY DATA
    @StateObject private var dummyData = DeckStore()
    @AppStorage("darkMode") private var darkMode: Bool = false
    
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                DeckListView()
            }
            .environmentObject(dummyData)
            .preferredColorScheme(darkMode ? .dark : .light)

        }
    }
}
