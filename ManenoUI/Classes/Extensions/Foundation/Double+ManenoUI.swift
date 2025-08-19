//
//  Double+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 17.08.2021.
//

import Foundation

extension Double {
    func timeString() -> String {
        let hours = Int(self) / 3600
        let minutes = Int(self) / 60 % 60
        let seconds = Int(self) % 60
        
        if hours > 0 {
            return NSString.localizedStringWithFormat("%0.2i:%0.2i:%0.2i", hours, minutes, seconds) as String
        } else {
            return NSString.localizedStringWithFormat("%0.2i:%0.2i", minutes, seconds) as String
        }
    }
    
    func timerString() -> String {
        let hours = Int(self) / 3600
        let minutes = Int(self) / 60 % 60
        
        if hours > 0 {
            return NSString.localizedStringWithFormat("%0.1i h", hours, minutes) as String
        } else {
            return NSString.localizedStringWithFormat("%0.2i min", minutes) as String
        }
    }
}
