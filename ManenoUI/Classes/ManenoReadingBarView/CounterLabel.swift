//
//  CounterLabel.swift
//  ManenoUI
//
//  Created by Evgeniya on 14.07.2021.
//

import UIKit

public class CounterLabel: UILabel {
    public var leftFont  = ManenoTextStyle.subheading1.font
    public var rigthFont = ManenoTextStyle.subheading3.font

    public var leftText: String? { didSet { setupTexts() } }
    public var rightText: String? { didSet { setupTexts() } }
    
    private func setupTexts() {
        let attString1 = NSMutableAttributedString.attributedString(string: leftText, font: leftFont, color: .v2_manenoWhite)
        if let attString2 = NSAttributedString.attributedString(string: rightText, font: rigthFont, color: .v2_manenoWhite) {
            attString1?.append(attString2)
        }
        attributedText = attString1
    }
}
