//
//  UIView+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 16.09.2020.
//

import UIKit

typealias PinConstraints = (top: NSLayoutConstraint, leading: NSLayoutConstraint, bottom: NSLayoutConstraint, trailing: NSLayoutConstraint)

// MARK: - Internal
extension UIView {
    
    @discardableResult func pinToSuperview(with insets: UIEdgeInsets = .zero) -> PinConstraints? {
        translatesAutoresizingMaskIntoConstraints = false
        guard let superview = self.superview else {
            print("needs superview")
            return nil
        }
        let bottom = bottomAnchor.constraint(equalTo: superview.bottomAnchor, constant:insets.bottom)
        bottom.isActive = true
        let top = topAnchor.constraint(equalTo: superview.topAnchor, constant:insets.top)
        top.isActive = true
        let leading = leadingAnchor.constraint(equalTo: superview.leadingAnchor, constant:insets.left)
        leading.isActive = true
        let trailing = trailingAnchor.constraint(equalTo: superview.trailingAnchor, constant:insets.right)
        trailing.isActive = true
        return (top: top, leading: leading, bottom: bottom, trailing: trailing)
    }
    
    func addShadow() {
        layer.shadowOpacity = 0.3
        layer.shadowRadius  = 5.0
        layer.shadowOffset  = CGSize(width: 0, height: 0)
        layer.shadowColor   = UIColor.color(from: "#345B6F").cgColor
    }
    
    func addRoundedShadow(radius: CGFloat) {
        let path = UIBezierPath(roundedRect:bounds,
                                byRoundingCorners:[.bottomLeft, .bottomRight, .topRight, .topLeft],
                                cornerRadii: CGSize(width: radius, height:  radius))

        layer.shadowOpacity = 0.4
        layer.shadowRadius  = 3.0
        layer.shadowOffset  = CGSize(width: 2, height: 5)
        layer.shadowColor   = UIColor.color(from: "#345B6F").cgColor
        layer.shadowPath    = path.cgPath
    }
        
    @discardableResult
    func addLineDashedStroke(pattern: [NSNumber]?, radius: CGFloat, color: CGColor, width: CGFloat) -> CALayer {
        let borderLayer = CAShapeLayer()
        
        borderLayer.strokeColor = color
        borderLayer.lineDashPattern = pattern
        borderLayer.frame = bounds
        borderLayer.fillColor = UIColor.white.cgColor
        borderLayer.lineWidth = width
        borderLayer.path = UIBezierPath.roundedPath(rect: bounds, radius: radius).cgPath
        
        layer.insertSublayer(borderLayer, at: 0)
        return borderLayer
    }
}

// MARK: - Public
public extension UIView {
    func cornerRadius(byRoundingCorners corners: UIRectCorner, radius: CGFloat) {
        let path = UIBezierPath(roundedRect:bounds,
                                byRoundingCorners:corners,
                                cornerRadii: CGSize(width: radius, height:  radius))
        let maskLayer = CAShapeLayer()
        maskLayer.path = path.cgPath
        layer.mask = maskLayer
    }
}
