//
//  Extensions.swift
//  TriviaGame
//
//  Created by Alexandru Olaru on 09.11.2025.
//

import Foundation
import SwiftUI

extension Text {
    func cyanTitle() -> some View {
        self.font(.title)
            .fontWeight(.heavy)
            .foregroundColor(Color("AccentColor"))
    }
    
}
