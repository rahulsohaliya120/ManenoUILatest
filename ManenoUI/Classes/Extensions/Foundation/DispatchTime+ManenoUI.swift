//
//  DispatchTime+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 12.09.2020.
//

import Foundation

extension DispatchTime {
    public static func time(for delay: Double) -> DispatchTime {
        let time: DispatchTime
        if delay < 1 {
            time = DispatchTime.now() + .milliseconds(Int(delay * 1000))
        } else {
            time = DispatchTime.now() + .seconds(Int(delay.rounded()))
        }
        return time
    }
}
