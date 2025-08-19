//
//  UIFont+Accesibilities.swift
//  Maneno
//
//  Created by Evgeniya on 01.10.2020.
//  Copyright © 2020 Knowlge Aps. All rights reserved.
//

import UIKit

public final class ObjectAssociation<T: AnyObject> {

    private let policy: objc_AssociationPolicy

    /// - Parameter policy: An association policy that will be used when linking objects.
    public init(policy: objc_AssociationPolicy = .OBJC_ASSOCIATION_RETAIN_NONATOMIC) {

        self.policy = policy
    }

    /// Accesses associated object.
    /// - Parameter index: An object whose associated object is to be accessed.
    public subscript(index: AnyObject) -> T? {

        get { return objc_getAssociatedObject(index, Unmanaged.passUnretained(self).toOpaque()) as! T? }
        set { objc_setAssociatedObject(index, Unmanaged.passUnretained(self).toOpaque(), newValue, policy) }
    }
}

public extension UIFont {
    private static let aleoBold = "Aleo-Bold"
    private static let association = ObjectAssociation<NSObject>()
    
    @objc var accessibilityDefaultFont: UIFont? {
        get { return UIFont.association[self] as? UIFont }
        set { UIFont.association[self] = newValue }
    }
    
    @objc class func dynamicAleoBold(of size: CGFloat) -> UIFont {
        let aleoBoldFont = UIFont(name: aleoBold, size: size) ?? UIFont.systemFont(ofSize: size)
        return aleoBoldFont.scaled()
    }
    
    @objc func scaled() -> UIFont {
        return FontMetrics.scaledFont(for: self)
    }
    
    @objc func scaled(_ max: CGFloat) -> UIFont {
        let font = FontMetrics.scaledFont(for: self)
        if font.pointSize > max, let maxFont = UIFont(name: font.fontName, size: max) {
            return maxFont
        } else {
            return font
        }
    }
}

public extension UIColor {
    private static let association = ObjectAssociation<NSObject>()

    @objc var accessibilityDefaultColor: UIColor? {
        get { return UIColor.association[self] as? UIColor }
        set { UIColor.association[self] = newValue }
    }
    
    @objc func dynamicTransparentColor() -> UIColor {
        guard self != UIColor.clear else { return self }
        return Self.reduceTransparentColor(for: self)
    }
    
    @objc static func reduceTransparentColor(for color: UIColor) -> UIColor {
        let inititalColor: UIColor
        if let accessibilityDefaultColor = color.accessibilityDefaultColor {
            inititalColor = accessibilityDefaultColor
        } else {
            inititalColor = color
        }

        if AccessibilityHandler().isTransparencyEnabled {
            let newColor = color.withAlphaComponent(1.0)
            newColor.accessibilityDefaultColor = inititalColor
            return newColor
        } else {
            let newColor = UIColor(cgColor: inititalColor.cgColor)
            newColor.accessibilityDefaultColor = inititalColor
            return newColor
        }
    }
}


public extension UIButton {
    @objc func increaseContrast(color: UIColor) {
        for state in [UIControl.State.normal, UIControl.State.selected, UIControl.State.disabled, UIControl.State.highlighted] {
            makeTitleContrastAccessible(for: state, color: color)
        }
    }
    
    @objc func makeTitleContrastAccessible(for state: UIControl.State, color: UIColor) {
        if let title = self.title(for: state) {
            setAccessibleTitle(title, with: titleLabel?.font, with: color, for: state)
        }
    }
}
