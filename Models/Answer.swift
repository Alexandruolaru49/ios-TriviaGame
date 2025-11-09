//
//  Answer.swift
//  TriviaGame
//
//  Created by Alexandru Olaru on 09.11.2025.
//

import Foundation

struct Answer: Identifiable {
    var id = UUID()
    var text: AttributedString
    var isCorrect: Bool
}
