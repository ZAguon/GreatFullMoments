//
//  ContentView.swift
//  GreatFullMoments
//
//  Created by Zachary Aguon on 12/19/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Tab("Moments", image: "MomentsTab") {
                MomentsView()
            }
            Tab("Acheivements", systemImage: "medal.fill") {
                AcheivementsView()
            }
        }
    }
}

#Preview {
    ContentView()
        .sampleDataContainer()
}
