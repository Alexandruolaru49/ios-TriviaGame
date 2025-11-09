//
//  AnswerRow.swift
//  TriviaGame
//
//  Created by Alexandru Olaru on 09.11.2025.
//

import SwiftUI

struct AnswerRow: View {
    @EnvironmentObject var triviaManager: TriviaManager
    
    var answer: Answer
    @State private var isSelected: Bool = false
    
    var red = Color(.red)
    var green = Color(.green)
    
    var body: some View {
        HStack(spacing: 30) {
            Image(systemName: "circle.fill")
            Text(answer.text).bold()
            
            if (isSelected) {
                Spacer()
                Image(systemName: answer.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundStyle(answer.isCorrect ? green : red)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .foregroundStyle(triviaManager.answerSelected ? (isSelected ? Color("AccentColor") : .gray) : Color("AccentColor"))
        .background(.white)
        .cornerRadius(10)
        .shadow(color: isSelected ? (answer.isCorrect ? green : red) : .gray, radius: 5, x: 0.5, y: 0.5)
        .onTapGesture {
            if (!triviaManager.answerSelected) {
                isSelected = true
                triviaManager.selectAnswer(answer: answer)
            }
        }
    }
}

#Preview {
    AnswerRow(answer: Answer(text: "This is an answer option", isCorrect: true))
        .environmentObject(TriviaManager())
}
