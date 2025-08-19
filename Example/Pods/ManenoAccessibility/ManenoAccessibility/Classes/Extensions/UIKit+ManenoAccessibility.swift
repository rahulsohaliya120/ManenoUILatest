//
//  UIKit+Accesibilities.swift
//  Maneno
//
//  Created by Evgeniya on 01.10.2020.
//  Copyright © 2020 Knowlge Aps. All rights reserved.
//

import UIKit

@objc public protocol AccessibleHandlerProtocol {
    var accessibilityHandler: AccessibilityHandler { get }
}

public protocol AccessibleProtocol {
    func makeAccessible()
}

public extension AccessibleHandlerProtocol where Self: UIViewController {
    func setupDefaultTransparencyAccessible() {
        self.accessibilityHandler.reduceTransparencyDidChange = { [weak self] in
            self?.view.makeTransparentAccessible()
        }
        view.makeTransparentAccessible()
    }
}


public extension UILabel {
    @objc override func makeAccessible() {
        guard adjustsFontForContentSizeCategory == false, let font = self.font else { return }
        
        self.font = font.scaled()
        
        guard let attString = self.attributedText else { return }
        let additionalAttributes: [NSAttributedString.Key : Any] = [.foregroundColor : self.textColor ?? UIColor.white,
                                                                    .font : self.font ?? UIFont.systemFont(ofSize: 12.0)]
        
        self.attributedText = attString.accessibleAttributedString(additionalAttributes)
    }
    
    @objc func calculateSizeToFit(_ requiredWidth: CGFloat) -> CGSize {
        return calculateSize(requiredWidth)
    }
    
    @objc func calculateSizeToFit() -> CGSize {
        return calculateSize()
    }
    
    func calculateSize(_ requiredWidth: CGFloat? = nil) -> CGSize {
        guard let text = self.text, let font = self.font else { return self.intrinsicContentSize }
        let additionalAttributes: [NSAttributedString.Key : Any] = [.foregroundColor : self.textColor ?? UIColor.white,
                                                                    .font : self.font ?? UIFont.systemFont(ofSize: 12.0)]
        if let attString = self.attributedText, let newStr = attString.accessibleAttributedString(additionalAttributes) {
            return newStr.calculateSize(with: UIScreen.main.bounds.height, requiredWidth: requiredWidth)
        } else {
            let width = text.width(withConstrainedHeight: UIScreen.main.bounds.height, font: font)
            let height = text.height(with: width, font: font)
            return CGSize(width: width, height: height)
        }
    }
    
    func calculateSizeNotAttributed(_ requiredWidth: CGFloat? = nil) -> CGSize {
        guard let text = self.text, let font = self.font else { return self.intrinsicContentSize }
        let width = text.width(withConstrainedHeight: UIScreen.main.bounds.height, font: font)
        let height = text.height(with: width, font: font)
        return CGSize(width: width, height: height)
    }
    
    @objc func updateDefaultHeight() {
        let newHeight = max(calculateSize().height, UIButton.defaultHeight)
        updateHeightContstraint(to: newHeight)
    }
    
    @objc func setAccessibleTitle() {
        guard let text = self.text, text.isEmpty == false else { return }
        self.attributedText = NSAttributedString.accessibleTitle(text, with: self.font, with: self.textColor)
    }
}

public extension NSAttributedString {
    @objc func calculateSizeToFit(with height: CGFloat) -> CGSize {
        return calculateSize(with: height)
    }

    func calculateSize(with height: CGFloat, requiredWidth: CGFloat? = nil) -> CGSize {
        guard string.isEmpty == false  else { return .zero }
        let att = attributes(at: 0, effectiveRange: nil)
        guard let attFont = att[.font] as? UIFont else { return .zero }
        let width: CGFloat
        if let aRequiredWidth = requiredWidth {
            width = aRequiredWidth
        } else {
            width = string.width(withConstrainedHeight: height, font: attFont)
        }
        let height = string.height(with: width, font: attFont)
        return CGSize(width: width, height: height)
    }
    
    @objc public func accessibleAttributedString(_ additionalAttributes: [NSAttributedString.Key : Any]? = nil) -> NSAttributedString? {
        guard string.isEmpty == false  else { return self }
        var att = attributes(at: 0, effectiveRange: nil)
        guard let attFont = att[.font] as? UIFont else { return nil }
        att[.font] = attFont.scaled()
        _ = additionalAttributes?.map({ (arg0) -> Void in
            let (key, value) = arg0
            att[key] = value
        })
        return NSAttributedString(string: string, attributes: att)
    }
    
    @objc func attFont() -> UIFont? {
        guard string.isEmpty == false  else { return nil }
        let att = attributes(at: 0, effectiveRange: nil)
        return att[.font] as? UIFont
    }
    
    @objc class func accessibleTitle(_ title: String, with font: UIFont?, with color: UIColor?) -> NSAttributedString {
        Self.swiftAccessibleTitle(title, with: font, with: color)
    }
    
    @objc class func accessibleTitle(_ title: String, with font: UIFont?, with color: UIColor?, lineBreakMode: NSLineBreakMode) -> NSAttributedString {
        Self.swiftAccessibleTitle(title, with: font, with: color, lineBreakMode: lineBreakMode)
    }
    
    class func swiftAccessibleTitle(_ title: String, with font: UIFont?, with color: UIColor?, lineBreakMode: NSLineBreakMode = .byCharWrapping) -> NSAttributedString {
        guard let titleFont = font else {
            return NSAttributedString(string: title)
        }
        let accessibilityFont: UIFont
        if let initialFont = font?.accessibilityDefaultFont {
            accessibilityFont = initialFont.scaled()
        } else {
            let newFont = titleFont.scaled()
            newFont.accessibilityDefaultFont = font
            accessibilityFont = newFont
        }
        let paragraph =  NSMutableParagraphStyle()
        paragraph.alignment = .center
        paragraph.lineBreakMode = lineBreakMode
        
        let attributes: [NSAttributedString.Key : Any] = [NSAttributedString.Key.foregroundColor : color ?? UIColor.white,
                                                         NSAttributedString.Key.font            : accessibilityFont,
                                                         NSAttributedString.Key.paragraphStyle  : paragraph ]
        return NSAttributedString(string: title, attributes: attributes)
    }
}

public extension UITextField {
    @objc func setDefaultAccessibility(_ accessibilityName: String, hint: String?) {
        self.accessibilityLabel      = accessibilityName
        self.accessibilityIdentifier = accessibilityName
        self.accessibilityHint       = hint
    }
    
    @objc override func makeAccessible() {
        guard adjustsFontForContentSizeCategory == false, let font = self.font else { return }
        
        self.font = font.scaled()
        adjustsFontForContentSizeCategory = true
    }
    
    @objc func calculateHeight() -> CGFloat {
        guard let lineHeight = self.font?.lineHeight else { return 40.0 }
        return lineHeight + 10.0 * 2
    }
    
    @objc override func accessibleDefaultTitle() -> String {
        return (self.accessibilityLabel ?? self.text ?? "") + "."
    }
}

public extension UIButton {
    @objc static let defaultHeight: CGFloat = 44.0
    @objc static let defaultWidth: CGFloat = 100.0
    
    @objc func calculateHeight(with btnWidth: CGFloat) -> CGFloat {
        guard let attTitle = self.attributedTitle(for: state),
              let font = attTitle.attributes(at: 0, effectiveRange: nil)[.font] as? UIFont else {
            guard let lineHeight = titleLabel?.font?.lineHeight else { return UIButton.defaultHeight }
            return lineHeight + titleEdgeInsets.top + titleEdgeInsets.bottom + 10.0 * 2
        }
        if btnWidth == 0 {
            return max(Self.defaultHeight, font.lineHeight + titleEdgeInsets.top + titleEdgeInsets.bottom + 10.0 * 2)
        } else {
            let contentWidth = btnWidth - contentEdgeInsets.left - contentEdgeInsets.right
            return max(Self.defaultHeight, attTitle.height(with: contentWidth))
        }
    }
    
    
    @objc func calculateWidth(with btnHeight: CGFloat) -> CGFloat {
        guard let attTitle = self.attributedTitle(for: state) else {
            guard let lineWidth = titleLabel?.intrinsicContentSize.width else { return 200.0 }
            return lineWidth + titleEdgeInsets.left + titleEdgeInsets.right + 15.0 * 2
        }
        
        if btnHeight == 0 {
            return max(Self.defaultWidth, titleEdgeInsets.left + titleEdgeInsets.right + 10.0 * 2)
        } else {
            let contentHeight = btnHeight - contentEdgeInsets.top - contentEdgeInsets.bottom
            return max(Self.defaultHeight, attTitle.width(withConstrainedHeight: contentHeight) + 10.0 * 2)
        }
    }
    
    @objc func updateDefaultHeight() {
        let newHeight = max(calculateHeight(with: 0), UIButton.defaultHeight)
        updateHeightContstraint(to: newHeight)
    }
    
    @objc func setAccessibleDefaultTitle() {
        self.isAccessibilityElement = true
        self.accessibilityLabel = self.titleLabel?.text
    }
    
    @objc func setAccessibleTitle(_ title: String, with font: UIFont?, with color: UIColor?, for state: UIControl.State, lineBreakMode: NSLineBreakMode) {
        let attributedString = NSAttributedString.accessibleTitle(title, with: font, with: color, lineBreakMode: lineBreakMode)
        self.setAttributedTitle(attributedString, for: state)
    }
    
    @objc func setAccessibleTitle(_ title: String, with font: UIFont?, with color: UIColor?, for state: UIControl.State) {
        let attributedString = NSAttributedString.accessibleTitle(title, with: font, with: color)
        self.setAttributedTitle(attributedString, for: state)
    }
    
    @objc func makeAttributedAndAccessible() {
        for state in [UIControl.State.normal, UIControl.State.selected, UIControl.State.disabled, UIControl.State.highlighted] {
            makeTitleAccessible(for: state)
        }
    }
    
    @objc func makeAttributedAndAccessible(_ lineBreakMode: NSLineBreakMode) {
        for state in [UIControl.State.normal, UIControl.State.selected, UIControl.State.disabled, UIControl.State.highlighted] {
            makeTitleAccessible(for: state, lineBreakMode: lineBreakMode)
        }
    }
    
    @objc func makeTitleAccessible(for state: UIControl.State) {
        if let title = self.title(for: state) {
            let color = titleColor(for: state)
            setAccessibleTitle(title, with: titleLabel?.font, with: color, for: state)
        }
    }
    
    @objc func makeTitleAccessible(for state: UIControl.State, lineBreakMode: NSLineBreakMode) {
        if let title = self.title(for: state) {
            let color = titleColor(for: state)
            setAccessibleTitle(title, with: titleLabel?.font, with: color, for: state, lineBreakMode: lineBreakMode)
        }
    }
    
    @objc override func makeAccessible() {
        for state in [UIControl.State.normal, UIControl.State.selected, UIControl.State.disabled, UIControl.State.highlighted] {
            updateTitle(for: state)
        }
    }
    
    private func updateTitle(for state: UIControl.State) {
        if let attTitle = self.attributedTitle(for: state) {
            setAttributedTitle(attTitle.accessibleAttributedString(), for: state)
        }
    }
}

extension UIView: AccessibleProtocol {
    @objc public func disableAccessible() {
        self.isAccessibilityElement = false
        _ = subviews.map { (subview) -> Void in
            subview.disableAccessible()
        }
    }
    
    @objc open func makeAccessible() {
        _ = subviews.map { (subview) -> Void in
            subview.makeAccessible()
        }
    }
    
    @objc public func deactivateContstraint(_ layoutAttribute: NSLayoutConstraint.Attribute) {
        let layuotsConstraints = findConstraints(layoutAttribute: layoutAttribute)
        guard layuotsConstraints.count > 0 else { return }
        _ = layuotsConstraints.map({ (constraint) -> Void in
            constraint?.isActive = false
        })
    }
    
    
    @objc public func updateContstraint(_ layoutAttribute: NSLayoutConstraint.Attribute, defaultValue newDefault: CGFloat, scaled newScaled: CGFloat) {
        let layuotsConstraints = findConstraints(layoutAttribute: layoutAttribute)
        guard layuotsConstraints.count > 0 else { return }
        _ = layuotsConstraints.map({ $0?.constant = FontMetrics.scaler > 1 ? newScaled : newDefault })
    }
    
    @objc public func updateContstraint(_ layoutAttribute: NSLayoutConstraint.Attribute, defaultValue: CGFloat) {
        let layuotsConstraints = findConstraints(layoutAttribute: layoutAttribute)
        guard layuotsConstraints.count > 0 else { return }
        _ = layuotsConstraints.map({ $0?.constant = defaultValue })
    }
    
    @objc public func createOrUpdateHeightContstraint(to newHeight: CGFloat) {
        let heightConstraints = findConstraints(layoutAttribute: .height)
        if heightConstraints.count > 0 {
            _ = heightConstraints.map({ constraint in
                constraint?.constant  = newHeight
                constraint?.isActive = true
                constraint?.priority = .required
            })
        } else {
            self.heightAnchor.constraint(equalToConstant: newHeight).isActive = true
        }
    }
    
    @objc public func updateHeightContstraint(to newHeight: CGFloat) {
        let heightConstraints = findConstraints(layoutAttribute: .height)
        guard heightConstraints.count > 0 else { return }
        _ = heightConstraints.map({ $0?.constant  = newHeight })
    }
    
    @objc public func updateWidthContstraint(to newWidth: CGFloat) {
        let widthConstraints = findConstraints(layoutAttribute: .width)
        guard widthConstraints.count > 0 else { return }
        _ = widthConstraints.map({ $0?.constant  = newWidth })
    }
    
    @objc public func updateChildLabelsHeightContstraint() {
        _ = subviews.map { (subview) -> Void in
            guard let lbl = subview as? UILabel else { return }
            lbl.updateDefaultHeight()
        }
    }
    
    @objc public func updateChildButtonsHeightContstraint() {
        _ = subviews.map { (subview) -> Void in
            guard let btn = subview as? UIButton else { return }
            btn.updateDefaultHeight()
        }
    }
    
    @objc public func updateChildButtonsWidthContstraint(with minWidth: CGFloat) {
        _ = subviews.map { (subview) -> Void in
            if let btn = subview as? UIButton {
                btn.updateWidthContstraint(to: max(minWidth, btn.calculateWidth(with: 0)))
            } else {
                subview.updateChildButtonsWidthContstraint(with: minWidth)
            }
        }
    }
}

public extension UIView {
    
    @objc func makeTransparentAccessible() {
        backgroundColor = backgroundColor?.dynamicTransparentColor()
        _ = subviews.compactMap({ (subview) -> Void in
            subview.makeTransparentAccessible()
        })
    }
    
    @objc func findConstraints(_ layoutAttribute: NSLayoutConstraint.Attribute) -> [NSLayoutConstraint] {
        var temp = [NSLayoutConstraint]()
        _ = findConstraints(layoutAttribute: layoutAttribute).compactMap { (constraint) -> Void in
            guard let constraint = constraint else { return }
            temp.append(constraint)
        }
        return temp
    }
    
    func findConstraints(layoutAttribute: NSLayoutConstraint.Attribute) -> [NSLayoutConstraint?] {
        var temp = [NSLayoutConstraint]()
        if [NSLayoutConstraint.Attribute.height, NSLayoutConstraint.Attribute.width].contains(layoutAttribute) {
            for constraint in constraints where itemMatch(constraint: constraint, layoutAttribute: layoutAttribute) {
                temp.append(constraint)
            }
        } else if let constraints = superview?.constraints {
            for constraint in constraints where itemMatch(constraint: constraint, layoutAttribute: layoutAttribute) {
                temp.append(constraint)
            }
        }
        return temp
    }
    
    @objc func itemMatch(constraint: NSLayoutConstraint, layoutAttribute: NSLayoutConstraint.Attribute) -> Bool {
        let firstItemMatch = constraint.firstItem as? UIView == self && constraint.firstAttribute == layoutAttribute
        let secondItemMatch = constraint.secondItem as? UIView == self && constraint.secondAttribute == layoutAttribute
        return firstItemMatch || secondItemMatch
    }
    
    @objc func accessibleDefaultTitle() -> String {
        if subviews.count > 0 {
            var temp = ""
            _ = subviews.map({ (subview) -> Void in
                guard subview.isHidden == false else { return }
                if let accessibilityText = subview.accessibilityLabel {
                    if subview.self is UIButton {
                        temp += ""
                    } else {
                        temp += accessibilityText + " "
                    }
                } else {
                    temp += " " + subview.accessibleDefaultTitle() + " "
                }
            })
            return temp
        } else {
            return self.accessibilityLabel ?? ""
        }
        
    }
}


public extension NSString {
    @objc func height(with width: CGFloat, font: UIFont) -> CGFloat {
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = self.boundingRect(with: constraintRect, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)
        
        return ceil(boundingBox.height)
    }
    
    @objc func width(withConstrainedHeight height: CGFloat, font: UIFont) -> CGFloat {
        let constraintRect = CGSize(width: min(UIScreen.main.bounds.width, UIScreen.main.bounds.height), height: height)
        let boundingBox = self.boundingRect(with: constraintRect, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)
        
        return ceil(boundingBox.width)
    }
}

public extension NSAttributedString {
    @objc func height(with width: CGFloat) -> CGFloat {
        let constraintSize = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = self.boundingRect(with: constraintSize, options: .usesLineFragmentOrigin, context: nil)
        
        return ceil(boundingBox.height)
    }
    
    @objc func width(withConstrainedHeight height: CGFloat) -> CGFloat {
        let constraintSize = CGSize(width: .greatestFiniteMagnitude, height: height)
        let boundingBox = self.boundingRect(with: constraintSize, options: .usesLineFragmentOrigin, context: nil)
        
        return ceil(boundingBox.width)
    }
}
