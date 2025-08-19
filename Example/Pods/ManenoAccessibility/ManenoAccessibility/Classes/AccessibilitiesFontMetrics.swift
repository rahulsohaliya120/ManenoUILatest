//
//  AccessibilitiesFontMetrics.swift
//  ManenoUI
//
//  Created by Evgeniya on 18.05.2021.
//

import Foundation
import UIKit

@objc public class FontMetrics: NSObject {

    /// A scale value based on the current device text size setting. With the device using the
    /// default Large setting, `scaler` will be `1.0`. Only used when `UIFontMetrics` is not
    /// available.
    ///
    private static var defaultScale: CGFloat {
        return UIDevice.current.userInterfaceIdiom == .pad ? 23.0 : 20.0
    }
    
    @objc public  static var scaler: CGFloat {
        return UIFont.preferredFont(forTextStyle: .body).pointSize / defaultScale
    }
    
    @objc public static func scale(_ originalValue: CGFloat, maxScaleFactor: CGFloat) -> CGFloat {
        return originalValue.scaled(originalValue, max: originalValue * maxScaleFactor)
    }

    /// Returns a version of the specified font that adopts the current font metrics.
    ///
    /// - Parameter font: A font at its default point size.
    /// - Returns: The font at its scaled point size.
    ///
    @objc public static func scaledFont(for font: UIFont) -> UIFont {
        let initialFont: UIFont
        if let accessibilityDefaultFont = font.accessibilityDefaultFont {
            initialFont = accessibilityDefaultFont
        } else {
            initialFont = font
        }
        if #available(iOS 11.0, *) {
            let scaledFont = UIFontMetrics.default.scaledFont(for: initialFont)
            scaledFont.accessibilityDefaultFont = initialFont
            return scaledFont
        } else {
            return font.withSize(scaler * initialFont.pointSize)
        }
    }

    /// Returns a version of the specified font that adopts the current font metrics and is
    /// constrained to the specified maximum size.
    ///
    /// - Parameters:
    ///   - font: A font at its default point size.
    ///   - maximumPointSize: The maximum point size to scale up to.
    /// - Returns: The font at its constrained scaled point size.
    ///
    static public func scaledFont(for font: UIFont, maximumPointSize: CGFloat) -> UIFont {
        if #available(iOS 11.0, *) {
            return UIFontMetrics.default.scaledFont(for: font,
                                                    maximumPointSize: maximumPointSize,
                                                    compatibleWith: nil)
        } else {
            return font.withSize(min(scaler * font.pointSize, maximumPointSize))
        }
    }

    /// Scales an arbitrary layout value based on the current Dynamic Type settings.
    ///
    /// - Parameter value: A default size value.
    /// - Returns: The value scaled based on current Dynamic Type settings.
    ///
    static public func scaledValue(for value: CGFloat) -> CGFloat {
        if #available(iOS 11.0, *) {
            return UIFontMetrics.default.scaledValue(for: value)
        } else {
            return scaler * value
        }
    }
}
