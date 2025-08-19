//
//  NSAttributedString+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.07.2020.
//

import UIKit

extension NSAttributedString {
    func width(with height: CGFloat) -> CGFloat {
        let constraintRect = CGSize(width: .greatestFiniteMagnitude, height: height)
        let boundingBox = boundingRect(with: constraintRect, options: .usesFontLeading, context: nil)
        
        return ceil(boundingBox.width)
    }
    
    static func attributedString(string: String?, style: ManenoTextStyle) -> Self? {
        return self.attributedString(string: string, font: style.font, color: style.color)
    }
    
    static func attributedString(string: String?, font: UIFont?, color: UIColor?) -> Self? {
        guard let string = string else { return nil }
        let attributes = [NSAttributedString.Key.foregroundColor : color ?? .black,
                          NSAttributedString.Key.font            : font ?? .systemFont(ofSize: 16.0)]
        let attributedString = Self(string: string, attributes: attributes)
        return attributedString
    }
}
