//
//  ProgressBar.swift
//  TriviaGame
//
//  Created by Alexandru Olaru on 09.11.2025.
//

import SwiftUI

struct ProgressBar: View {
    var progress: CGFloat
    var body: some View {
        ZStack(alignment: .leading) {
            Rectangle()
                .frame(maxWidth: 350, maxHeight: 4)
                .foregroundStyle(Color(hue: 1.0, saturation: 0.0, brightness: 0.5, opacity: 0.3))
                .cornerRadius(10)
            
            Rectangle()
                .frame(width: progress, height: 4)
                .foregroundStyle(Color("AccentColor"))
                .cornerRadius(10)
        }
    }
}

#Preview {
    ProgressBar(progress: 50)
}
