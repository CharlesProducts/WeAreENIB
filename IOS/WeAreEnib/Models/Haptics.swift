//
//  Haptics.swift
//  WeLoveS4P
//
//  Created by Charles on 08/05/2024.
//

import UIKit

final class Haptics {
    static let shared = Haptics()
    
    private init() { }

    public func play(_ feedbackStyle: UIImpactFeedbackGenerator.FeedbackStyle) {
        UIImpactFeedbackGenerator(style: feedbackStyle).impactOccurred()
    }
    
    public func notify(_ feedbackType: UINotificationFeedbackGenerator.FeedbackType) {
        UINotificationFeedbackGenerator().notificationOccurred(feedbackType)
    }
}
