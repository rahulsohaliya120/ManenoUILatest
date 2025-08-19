//
//  UILabel+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.07.2020.
//

import UIKit

extension UILabel {
    public func setupAttributedTitle(_ title: String, style: ManenoTextStyle, attributes: [NSAttributedString.Key : Any]? = nil) {
        var styleAtt = style.attributes()
        
        if let att = attributes {
            for (key, value) in att {
                styleAtt[key] = value
            }
        }
        self.attributedText = NSAttributedString(string: title, attributes: styleAtt)
    }
    
    public func setupStyle(_ style: ManenoTextStyle) {
        textColor = style.color
        font      = style.font
    }
}

