//
//  ASTextNode+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.07.2020.
//

import UIKit
import AsyncDisplayKit


extension ASTextNode2 {
    func makeLine(with text: String?, font: UIFont, textColor: UIColor, numberOfLines: UInt = 1) {
           self.attributedText = NSAttributedString.attributedString(string: text, font: font, color: textColor)
           self.maximumNumberOfLines = numberOfLines
           self.truncationMode = .byTruncatingTail
       }
}

extension ASTextNode {
    func makeLine(with text: String?, font: UIFont, textColor: UIColor, numberOfLines: UInt = 1) {
        self.attributedText = NSAttributedString.attributedString(string: text, font: font, color: textColor)
        self.maximumNumberOfLines = numberOfLines
        self.truncationMode = .byTruncatingTail
    }
}
