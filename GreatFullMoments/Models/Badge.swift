//
//  Badge.swift
//  GreatFullMoments
//
//  Created by Zachary Aguon on 12/20/26.
//

import Foundation
import SwiftData

@Model
class Badge {
    
    var details: BadgeDetails
    
    init(details: BadgeDetails) {
        self.details = details
    }
}

extension Badge {
    static var sample: Badge {
        let badge = Badge(details: .firstEntry)
        return badge 
    }

}
