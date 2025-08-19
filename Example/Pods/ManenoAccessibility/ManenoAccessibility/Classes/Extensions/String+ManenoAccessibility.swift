//
//  String+Extension.swift
//  Maneno
//
//  Created by Evgeniya on 11.10.2020.
//  Copyright © 2020 Knowlge Aps. All rights reserved.
//

import Foundation
import UIKit

public extension NSString {
    @objc var localized: NSString {
        return NSLocalizedString(self as String, comment: "") as NSString
    }
}

public extension String {
    var localized: String {
        return NSLocalizedString(self, comment: "")
    }
    
    func localized(arguments: CVarArg...) -> String {
        return withVaList(arguments) {
            NSString(format: NSLocalizedString(self, comment: self), arguments: $0)
        } as String
    }
}

func notNil(_ string: String?) -> String {
    return string ?? ""
}

private func correctValue<T>(_ initialValue: T, _ minValue: T? = nil, _ maxValue: T? = nil) -> T where T : Comparable {
    var newValue = initialValue
    
    if let minValue = minValue {
        newValue = max(minValue, newValue)
    }
    
    if let maxValue = maxValue {
        newValue = min(maxValue, newValue)
    }
    
    return newValue
}

extension CGFloat {    
    func scaled(_ min: CGFloat? = nil, max: CGFloat? = nil) -> CGFloat {
        let newValue = FontMetrics.scaler * self
        return correctValue(newValue, min, max)
    }
}

extension Double {
    func scaled(_ min: Double? = nil, max: Double? = nil) -> Double {
        let newValue = Double(FontMetrics.scaler) * self
        return correctValue(newValue, min, max)
    }
}

extension Int {
    func scaled(_ min: Int? = nil, max: Int? = nil) -> Int {
        let newValue = Int(FontMetrics.scaler) * self
        return correctValue(newValue, min, max)
    }
}



