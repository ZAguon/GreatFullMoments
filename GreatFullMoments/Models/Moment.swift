//
//  Moment.swift
//  GreatFullMoments
//
//  Created by Zachary Aguon on 12/19/26.
//

import Foundation
import SwiftData
import UIKit

@Model
class Moment {
    
    var title: String
    var note: String
    var imageData: Data?
    var timestamp: Date
    
    var badges: [Badge]
    
    init(title:String, note:String, imageData:Data? = nil, timestamp: Date = .now) {
        self.title = title
        self.note = note
        self.imageData = imageData
        self.timestamp = timestamp
        self.badges = []
    }
    
    var image:UIImage? {
        imageData.flatMap{
            UIImage(data: $0)
        }
    }
}

extension Moment {
    static let sample = sampleData[0]
    static let longTextSample = sampleData[1]
    static let imageSample = sampleData[4]
    
    static let sampleData = [
        Moment(title: "🍅🥳", note: "Picked my 1st home grown tomato"),
        Moment(title: "Passed the test ", note: "The chem exam was tough, but i think i did well. I'm so glad i reached oput to Guillermo and Lee for the study session. It really Helped!", imageData: UIImage(named: "Study")?.pngData()),
        Moment(title: "Down Time", note: "So grateful for a relaxing evening after a busy week", imageData: UIImage(named: "Relax")?.pngData()),
        Moment(title: "Family", note: ""),
        Moment(title: "Rock On!", note: "Went to a great conceert with Blair", imageData: UIImage(named: "Concert")?.pngData())
    ]
}
