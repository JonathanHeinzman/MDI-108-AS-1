//
//  SettingsView.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/6/26.
//

import SwiftUI

struct SettingsView: View {
    // add user defaults here
    // AppStorage = another way of using userdefaults
    @AppStorage("shuffleCards") private var shuffleCards: Bool = true
    // key = "the name of the thing that we want to persist"
    // value = "the content of that thing"
    @AppStorage("showBackFirst") private var showBackFirst: Bool = true
    @AppStorage("cardsPerSession") private var cardsPerSession: Int = 10
    // FOR ASSIGNMENT 1
    @AppStorage("darkMode") private var darkMode: Bool = false
    @AppStorage("fontSize") private var fontSize: Double = 18
    
    var body: some View {
        Form{
            Section("Study") {
                Toggle("Shuffle Cards", isOn: $shuffleCards)
                Toggle("Show Back First", isOn: $showBackFirst)
                // HOMEWORK: ADD DARKMODE TOGGLE
                Toggle("Dark Mode", isOn: $darkMode)
                Stepper("Cards per session: \(cardsPerSession)",
                        value: $cardsPerSession,
                        in: 1...50
                )
                VStack(alignment: .leading) {
                    Text("Font Size: \(Int(fontSize))")

                    Slider(
                        value: $fontSize,
                        in: 14...30,
                        step: 1
                    )
                }
            }
        }
        .navigationTitle("Settings")
        
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
