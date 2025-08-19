//
//  CountDownTimer.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 19.02.2022.
//  Copyright © 2022 CocoaPods. All rights reserved.
//

import UIKit

//don't copy CountdownTimer - needs only for easier moving to main project
internal class CountdownTimer {
    private var timer: Timer?
    private var startDate: Date?
    private let interval = 1.0
    var deadline: CGFloat?
    
    private var forwardProgress: Double {
        guard let deadline = deadline else { return 0 }
        var interval = 0.0
        if let start = self.startDate {
            interval += Date().timeIntervalSince(start)
        }
        return Double(interval) / Double(deadline)
    }
    
    var updateTime: ((String?, Double) -> ())?
    var didStop: (() -> ())?
    
    func run() {
        self.stop()
        self.startDate = Date()
        let timeStr: String = self.timeString(time: 0)
        self.updateTime?(timeStr, forwardProgress)
        timer = Timer.scheduledTimer(timeInterval: self.interval,
                                     target: self,
                                     selector: #selector(updateTimer),
                                     userInfo: nil,
                                     repeats: true)
    }
    
    func stop() {
        if let timer = self.timer {
            timer.invalidate()
            self.timer = nil
            self.startDate = nil
            self.updateTime?(nil, 0)
            self.didStop?()
        }
    }
    
    @objc private func updateTimer() {
        guard let startDate = self.startDate else { return }
        let formatter = DateFormatter()
        formatter.dateFormat = "ss"
        let timeInterval: Double = Date().timeIntervalSince(startDate)
        let timeStr: String = self.timeString(time: timeInterval)
        self.updateTime?(timeStr, forwardProgress)
        if let deadline = self.deadline {
            if timeInterval >= Double(deadline) {
                self.stop()
            }
        }
    }
    
    private func progress(with initialInterval: Double) -> Double {
        guard let deadline = deadline else { return 0 }
        var interval = initialInterval
        if let start = self.startDate {
            interval += Date().timeIntervalSince(start)
        }
        return Double(interval) / Double(deadline)

    }
    
    private func timeString(time:TimeInterval) -> String {
        let hours = Int(time) / 3600
        let minutes = Int(time) / 60 % 60
        let seconds = Int(time) % 60
        if let deadline = self.deadline {
         return "\(abs(Int(deadline) - seconds))"
        } else {
            return NSString.localizedStringWithFormat("%0.2i:%0.2i:%0.2i", hours, minutes, seconds) as String
        }
    }
    
    deinit {
        self.stop()
    }
}
