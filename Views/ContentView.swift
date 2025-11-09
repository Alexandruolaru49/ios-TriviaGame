//
//  ContentView.swift
//  TriviaGame
//
//  Created by Alexandru Olaru on 09.11.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject var triviaManager = TriviaManager()
    
    
    var body: some View {
        NavigationView {
            VStack(spacing: 40) {
                VStack(spacing: 10) {
                    Text("Trivia Game").cyanTitle()
                    
                    Text("Are you ready to test your knowledge?")
                        .foregroundColor(Color("AccentColor"))
                }
                
                NavigationLink {
                    TriviaView()
                        .environmentObject(triviaManager)
                } label: {
                    PrimaryButton(text: "Start")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .edgesIgnoringSafeArea(.all)
            .background(Color(red: 1, green: 1, blue: 1))
        }
    }
}

#Preview {
    ContentView()
}
