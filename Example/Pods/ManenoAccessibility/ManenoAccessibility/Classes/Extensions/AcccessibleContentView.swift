//
//  AcccessibleContentView.swift
//  Maneno
//
//  Created by Evgeniya on 26.11.2020.
//  Copyright © 2020 Knowlge Aps. All rights reserved.
//

import UIKit

public class AcccessibleContentView: UIView {
    @objc public override func resizeHeight() {
        resizeHeight(defaultHeight: 0)
    }
    
    @objc public override func resizeHeight(defaultHeight: CGFloat) {
        guard let tempSuperview = self.superview else { return }
        removeFromSuperview()
        
        tempSuperview.addSubview(self)
        pinToSuperview()
        widthAnchor.constraint(equalTo: tempSuperview.superview!.widthAnchor).isActive = true
        
        setNeedsLayout()
        layoutIfNeeded()
        sizeToFit()
        if self.frame.height == 0 {
            createOrUpdateHeightContstraint(to: defaultHeight)
        } else {
            createOrUpdateHeightContstraint(to: self.frame.height)
        }
    }
}

public extension UIView {
    static let contentViewTag = 109876
    
    @objc func resizeHeight() {
        resizeHeight(defaultHeight: 0)
    }
    
    @objc func resizeHeight(to: CGFloat) {
        let contentView = subviews.filter({ (scrollSubview) -> Bool in
            return scrollSubview.tag == Self.contentViewTag
        }).first
        contentView?.createOrUpdateHeightContstraint(to: to)
    }
    
    @objc func resizeHeight(defaultHeight: CGFloat) {
        let contentView = subviews.filter({ (scrollSubview) -> Bool in
            return scrollSubview.tag == Self.contentViewTag
        }).first
        contentView?.resizeHeight(defaultHeight: defaultHeight)
    }
    
    @objc func moveFromScrollView(_ contentSize: CGSize) -> [Any] {
        var contentView: UIView?
        var tempScrollView: UIScrollView?
        _ = subviews.map { (subview) in
            guard let scrollView = subview as? UIScrollView else { return }
            contentView = scrollView.subviews.filter({ (scrollSubview) -> Bool in
                return scrollSubview.tag == Self.contentViewTag
            }).first
            tempScrollView = scrollView
        }
        guard let confirmContentView = contentView else { return [] }
        
        let layouts = confirmContentView.moveConstraint(to: self)
        tempScrollView?.removeFromSuperview()
        return [self, layouts]
    }
    
    @objc func addToScrollView() -> [Any] {
        let scrollView = UIScrollView(frame: self.bounds)
        addSubview(scrollView)
        
        let contentView = AcccessibleContentView(frame: CGRect(origin: .zero, size: CGSize(width: self.bounds.width, height: 2000)))
        contentView.tag = Self.contentViewTag
        scrollView.addSubview(contentView)
        
        
        let layouts = self.moveConstraint(to: contentView)
        scrollView.pinToSuperview()
        contentView.pinToSuperview()
        
        contentView.widthAnchor.constraint(equalTo: self.widthAnchor).isActive = true
        contentView.sizeToFit()
        let newHeight = contentView.bounds.height
        updateHeightContstraint(to: newHeight)

        return [scrollView, layouts]
    }
    
    private func moveConstraint(to toView: UIView) -> [NSLayoutConstraint : NSLayoutConstraint] {
        var tempConstraints = self.constraints
        
        let tempAllSubviews = self.subviews.map { (subview) -> UIView? in
            guard subview != toView.superview else { return nil }
            tempConstraints.append(contentsOf: subview.constraints)
            subview.removeFromSuperview()
            toView.addSubview(subview)
            
            return subview
        }
        
        var temp = [NSLayoutConstraint : NSLayoutConstraint]()//for future if needs any of created constraints
        
        _ = tempConstraints.map { (constraint) -> Void in
            guard constraint.description.hasPrefix("<NSContentSizeLayoutConstraint") == false,
                  var firstItem = constraint.firstItem else { return }
            var secondItem = constraint.secondItem
            var canAdd1 = false
            var canAdd2 = false
            if let view1 = firstItem as? UIView {
                if tempAllSubviews.contains(view1) {
                    canAdd1 = true
                }
                if view1 == self {
                    firstItem = toView
                    canAdd1 = true
                }
            }
            if let view2 = secondItem as? UIView {
                if tempAllSubviews.contains(view2) {
                    canAdd2 = true
                }
                if view2 == self {
                    secondItem = toView
                    canAdd2 = true
                }
            }
            guard canAdd1 && canAdd2 else { return }
            let newConstraint = NSLayoutConstraint(item: firstItem, attribute: constraint.firstAttribute, relatedBy: constraint.relation, toItem: secondItem, attribute: constraint.secondAttribute, multiplier: constraint.multiplier, constant: constraint.constant)
            newConstraint.isActive =  true
            newConstraint.priority = constraint.priority
            constraint.isActive = false
            
            temp[constraint] = newConstraint
        }
        return temp
    }
}


typealias PinConstraints = (top: NSLayoutConstraint, leading: NSLayoutConstraint, bottom: NSLayoutConstraint, trailing: NSLayoutConstraint)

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
}
