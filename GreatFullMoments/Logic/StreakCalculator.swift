//
//  StreakCalculator.swift
//  GreatFullMoments
//
//  Created by Zachary Aguon on 12/23/26.
//

import Foundation

struct StreakCalculator {
    
    let calendar = Calendar.current
    
    /// Counts the number of days in a row moment has been saved
    ///
    /// Days are measured from the end of day, rather than whatevertime of day it is currently
    func calculateStreak(for moments: [Moment]) -> Int {
        
        let startOfToday = calendar.startOfDay(for: .now)
        let endOfToday = calendar.date(byAdding: DateComponents(day: 1, second: -1), to: startOfToday)!
        
        let daysAgoArray = moments
            .reversed()
            .map(\.timestamp)
            .map { calendar.dateComponents([.day], from: $0, to: endOfToday)}
            .compactMap { $0.day}
        
        var streak = 0
        for daysAgo in daysAgoArray {
            
            if daysAgo == streak {
                streak += 1
            }
            
        }
        return streak
    }
}
