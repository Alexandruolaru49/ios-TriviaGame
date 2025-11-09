//
//  TriviaView.swift
//  TriviaGame
//
//  Created by Alexandru Olaru on 09.11.2025.
//

import SwiftUI

struct TriviaView: View {
    @EnvironmentObject var triviaManager: TriviaManager
    
    var body: some View {
        if (triviaManager.reachedEnd) {
            VStack(spacing: 20) {
                Text("Congratulations! You completed the game 🥳")
                    .cyanTitle()
                
                Text("You scored \(triviaManager.score) out of \(triviaManager.length)")
                    .cyanTitle()
                
                Button {
                    Task.init {
                        await triviaManager.fetchTrivia()
                    }
                } label: {
                    PrimaryButton(text: "Play again!")
                }
            }
            .foregroundStyle(Color("AccentColor"))
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.orange)
        } else {
            QuestionView()
                .environmentObject(triviaManager)
        }
    }
}

#Preview {
    TriviaView()
        .environmentObject(TriviaManager())
}
