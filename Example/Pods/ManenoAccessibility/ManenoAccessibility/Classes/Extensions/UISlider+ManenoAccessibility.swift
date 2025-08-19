//
//  UISlider+Accessibilities.swift
//  Maneno
//
//  Created by Evgeniya on 06.03.2021.
//  Copyright © 2021 Knowlge Aps. All rights reserved.
//

import UIKit

@objc public protocol ProgressSliderProtocol: AnyObject {
    func progressSliderAccessibilityValue(_ slider: ProgressSlider) -> String
}


@objc public class ProgressSlider: UISlider {
    @objc public var accessibilitySliderDelegate: ProgressSliderProtocol?
    
    override public var accessibilityValue: String? {
        set { super.accessibilityValue = newValue }
        get {
            return self.accessibilitySliderDelegate?.progressSliderAccessibilityValue(self) ?? super.accessibilityValue
        }
    }
    
    override public func accessibilityIncrement() {
        guard value + 2 <= maximumValue  else {
            return
        }
        setValue(value + 1, animated: true)
        sendActions(for: .valueChanged)
    }
    
    override public func accessibilityDecrement() {
        guard value - 1 >= 0  else {
            return
        }
        setValue(value - 1, animated: true)
        sendActions(for: .valueChanged)
    }
}
