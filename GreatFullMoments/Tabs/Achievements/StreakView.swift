//
//  StreakView.swift
//  GreatFullMoments
//
//  Created by Zachary Aguon on 12/23/26.
//

import SwiftUI

struct StreakView: View {
    
    var numberOfDays: Int
    
    var body: some View {
        Hexagon(borderColor: .secondary) {
            VStack(spacing: 0) {
                Text("Streak \(Image(systemName: "flame.fill"))")
                    .foregroundStyle(.ember)
                Text("\(numberOfDays)")
                    .font(.system(size: 70))
                Text("Days")
            }
            .font(.callout)
            
        }
    }
}

#Preview {
    StreakView(numberOfDays: 23)
}
