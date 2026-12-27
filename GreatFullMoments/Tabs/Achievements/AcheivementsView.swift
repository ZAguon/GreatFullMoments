//
//  AcheivementsView.swift
//  GreatFullMoments
//
//  Created by Zachary Aguon on 12/20/26.
//

import SwiftUI
import SwiftData

struct AcheivementsView: View {
    
    @Query(filter: #Predicate<Badge> { $0.timestamp != nil})
    private var unlockedBadges: [Badge]
    
    @Query(filter: #Predicate<Badge> { $0.timestamp == nil})
    private var lockedBadeges: [Badge]
    
    @Query(sort: \Moment.timestamp)
    private var moments: [Moment]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                contentStack
                  //  .toolbar(.hidden, for: .navigationBar)
            }
            
            .navigationTitle("Achievements")
            .navigationBarTitleDisplayMode(.inline)
        }
        .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
    }
    
    private var contentStack: some View {
        VStack(alignment: .leading) {
            StreakView(numberOfDays: StreakCalculator().calculateStreak(for: moments))
            if !unlockedBadges.isEmpty {
                header("Your Badges")
                ScrollView(.horizontal) {
                    HStack {
                        ForEach(sortedUnlockedBadges) { badge in
                            UnlockedBadgeView(badge: badge)
                        }
                    }
                }
                .scrollClipDisabled()
                .scrollIndicators(.hidden)
            }
            if !lockedBadeges.isEmpty {
                header("Locked Badges")
                ForEach(sortedLockedBadges) {badge in
                    LockedBadgesView(badge: badge)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
    }
    
    func header(_ text:String) -> some View {
        Text(text)
            .font(.subheadline.bold())
            .padding()
    }
    
    /// -precondidtion: 'unlockedBadges' must have a timestamp
    private var sortedUnlockedBadges: [Badge] {
        unlockedBadges.sorted {
            ($0.timestamp!, $0.details.title) < ($1.timestamp!, $1.details.title)
        }
    }
    
    private var sortedLockedBadges: [Badge] {
        lockedBadeges.sorted {
            $0.details.rawValue < $1.details.rawValue
        }
    }
}

#Preview {
    AcheivementsView()
        .sampleDataContainer()
}
