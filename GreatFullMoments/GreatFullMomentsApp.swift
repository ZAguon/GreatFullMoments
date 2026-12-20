//
//  GreatFullMomentsApp.swift
//  GreatFullMoments
//
//  Created by Zachary Aguon on 12/19/26.
//

import SwiftUI
import SwiftData

@main
struct GreatFullMomentsApp: App {
    
    let dataContainer = DataContainer()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(dataContainer)
        }
        
        .modelContainer(dataContainer.modelContainer)
    }
}
