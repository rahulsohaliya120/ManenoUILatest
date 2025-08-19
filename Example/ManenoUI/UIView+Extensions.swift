//
//  UIView+Extensions.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 26.06.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import UIKit

extension UIView {
    func pinToSuperview(with leadingInset: CGFloat, topInset: CGFloat) {
        guard let superview = self.superview else { return }
        
        translatesAutoresizingMaskIntoConstraints = false
        leadingAnchor.constraint(equalTo: superview.leadingAnchor, constant: leadingInset).isActive = true
        topAnchor.constraint(equalTo: superview.topAnchor, constant: topInset).isActive = true
        centerYAnchor.constraint(equalTo: superview.centerYAnchor).isActive = true
        centerXAnchor.constraint(equalTo: superview.centerXAnchor).isActive = true
    }
    
    func pinToCenter(needsLayoutSize: Bool = true) {
        guard let superview = self.superview else { return }
        
        translatesAutoresizingMaskIntoConstraints = false
        if needsLayoutSize {
            heightAnchor.constraint(equalToConstant: frame.height).isActive = true
            widthAnchor.constraint(equalToConstant: frame.width).isActive = true
        }        
        centerYAnchor.constraint(equalTo: superview.centerYAnchor).isActive = true
        centerXAnchor.constraint(equalTo: superview.centerXAnchor).isActive = true
    }
}
